import 'dart:ui';
import 'package:dio/dio.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/token_storage.dart';

class AuthInterceptor extends Interceptor {
  final TokenStorage _tokenStorage;
  final Dio _refreshDio;
  final VoidCallback? onTokenExpired;

  AuthInterceptor(this._tokenStorage, this._refreshDio, {this.onTokenExpired});

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (options.headers['requiresAuth'] == false) {
      options.headers.remove('requiresAuth');
      return handler.next(options);
    }

    final token = await _tokenStorage.getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    options.headers.remove('requiresAuth');
    return handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      final refreshToken = await _tokenStorage.getRefreshToken();
      if (refreshToken != null && refreshToken.isNotEmpty) {
        try {
          final response = await _refreshDio.post(
            '/auth/refresh',
            data: {'refresh_token': refreshToken},
          );

          if (response.statusCode == 200 || response.statusCode == 201) {
            final newAccessToken = response.data['data']?['access_token'] ?? response.data['access_token'];
            final newRefreshToken = response.data['data']?['refresh_token'] ?? response.data['refresh_token'];

            if (newAccessToken != null && newRefreshToken != null) {
              await _tokenStorage.saveTokens(
                accessToken: newAccessToken,
                refreshToken: newRefreshToken,
              );

              final requestOptions = err.requestOptions;
              requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';

              final cloneOptions = Options(
                method: requestOptions.method,
                headers: requestOptions.headers,
                extra: requestOptions.extra,
                contentType: requestOptions.contentType,
                responseType: requestOptions.responseType,
              );

              final retryResponse = await _refreshDio.request(
                requestOptions.path,
                data: requestOptions.data,
                queryParameters: requestOptions.queryParameters,
                options: cloneOptions,
              );

              return handler.resolve(retryResponse);
            }
          }
        } catch (e) {
          await _tokenStorage.clearTokens();
          if (onTokenExpired != null) {
            onTokenExpired!();
          }
        }
      } else {
        await _tokenStorage.clearTokens();
        if (onTokenExpired != null) {
          onTokenExpired!();
        }
      }
    }
    return handler.next(err);
  }
}
