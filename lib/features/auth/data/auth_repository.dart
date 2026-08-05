import 'package:dio/dio.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:cherish_flutter_riverpod_template/core/network/api_response.dart';
import 'package:cherish_flutter_riverpod_template/core/network/auth_interceptor.dart';
import 'package:cherish_flutter_riverpod_template/core/utils/app_logger.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/auth_session.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/user_model.dart';

class AuthRepository {
  const AuthRepository(this._dio);

  final Dio _dio;

  Future<AuthSession> login({
    required String email,
    required String password,
  }) async {
    final data = await _request<Map<String, dynamic>>(
      () => _dio.post<dynamic>(
        '/auth/login',
        data: {'email': email, 'password': password},
        options: _publicOptions,
      ),
    );
    return AuthSession.fromJson(data);
  }

  Future<UserModel> profile() async {
    final data = await _request<Map<String, dynamic>>(
      () => _dio.get<dynamic>('/auth/profile'),
    );
    return UserModel.fromJson(data);
  }

  Future<void> logout() async {
    await _request<dynamic>(() => _dio.post<dynamic>('/auth/logout'));
  }

  Future<T> _request<T>(Future<Response<dynamic>> Function() request) async {
    try {
      final response = await request();
      return ApiResponseParser.unwrapData<T>(response.data);
    } on DioException catch (error, stackTrace) {
      final exception = ApiException.fromDioException(error);
      AppLogger.e(
        'API request failed',
        error: exception,
        stackTrace: stackTrace,
      );
      throw exception;
    }
  }

  static Options get _publicOptions =>
      Options(extra: const {AuthInterceptor.skipAuth: true});
}
