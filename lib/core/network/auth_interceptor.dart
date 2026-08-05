import 'package:dio/dio.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:cherish_flutter_riverpod_template/core/network/api_response.dart';
import 'package:cherish_flutter_riverpod_template/core/utils/app_logger.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/token_storage.dart';

class AuthInterceptor extends Interceptor {
  static const skipAuth = 'skipAuth';
  static const skipRefresh = 'skipRefresh';

  final TokenStore _tokenStorage;
  final Dio _refreshClient;
  final Future<void> Function()? onUnauthorized;
  Future<String?>? _refreshFuture;

  AuthInterceptor({
    required TokenStore tokenStorage,
    required Dio refreshClient,
    this.onUnauthorized,
  }) : _tokenStorage = tokenStorage,
       _refreshClient = refreshClient;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra[skipAuth] == true) {
      return handler.next(options);
    }

    final token = await _tokenStorage.getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    return handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401 ||
        err.requestOptions.extra[skipRefresh] == true ||
        err.requestOptions.extra[skipAuth] == true) {
      return handler.next(err);
    }

    final accessToken = await _refreshAccessToken();
    if (accessToken == null) {
      return handler.next(err);
    }

    try {
      final requestOptions = err.requestOptions;
      final headers = Map<String, dynamic>.from(requestOptions.headers)
        ..['Authorization'] = 'Bearer $accessToken';
      final extra = Map<String, dynamic>.from(requestOptions.extra)
        ..[skipRefresh] = true
        ..[skipAuth] = true;
      final retryResponse = await _refreshClient.request<dynamic>(
        requestOptions.path,
        data: requestOptions.data,
        queryParameters: requestOptions.queryParameters,
        cancelToken: requestOptions.cancelToken,
        onReceiveProgress: requestOptions.onReceiveProgress,
        onSendProgress: requestOptions.onSendProgress,
        options: Options(
          method: requestOptions.method,
          headers: headers,
          extra: extra,
          responseType: requestOptions.responseType,
          contentType: requestOptions.contentType,
          validateStatus: requestOptions.validateStatus,
          receiveTimeout: requestOptions.receiveTimeout,
          sendTimeout: requestOptions.sendTimeout,
        ),
      );
      return handler.resolve(retryResponse);
    } on DioException catch (retryError) {
      return handler.next(retryError);
    }
  }

  Future<String?> _refreshAccessToken() {
    final existingRefresh = _refreshFuture;
    if (existingRefresh != null) return existingRefresh;

    final refresh = _performRefresh();
    _refreshFuture = refresh;
    refresh.whenComplete(() {
      if (identical(_refreshFuture, refresh)) {
        _refreshFuture = null;
      }
    });
    return refresh;
  }

  Future<String?> _performRefresh() async {
    final refreshToken = await _tokenStorage.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      await _expireSession();
      return null;
    }

    try {
      final response = await _refreshClient.post<Map<String, dynamic>>(
        '/auth/refresh',
        data: {'refresh_token': refreshToken},
        options: Options(extra: const {skipAuth: true, skipRefresh: true}),
      );
      final data = ApiResponseParser.unwrapData<Map<String, dynamic>>(
        response.data,
      );
      final accessToken = data['access_token'];
      final nextRefreshToken = data['refresh_token'];
      if (accessToken is! String ||
          accessToken.isEmpty ||
          nextRefreshToken is! String ||
          nextRefreshToken.isEmpty) {
        throw ApiException.protocol(
          message: 'Refresh response did not contain both tokens.',
          details: response.data,
        );
      }

      await _tokenStorage.saveTokens(
        accessToken: accessToken,
        refreshToken: nextRefreshToken,
      );
      return accessToken;
    } catch (error, stackTrace) {
      AppLogger.e('Token refresh failed', error: error, stackTrace: stackTrace);
      await _expireSession();
      return null;
    }
  }

  Future<void> _expireSession() async {
    await _tokenStorage.clearTokens();
    await onUnauthorized?.call();
  }
}
