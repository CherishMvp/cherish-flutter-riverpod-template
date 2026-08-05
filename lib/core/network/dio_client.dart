import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:cherish_flutter_riverpod_template/core/config/env_config.dart';
import 'package:cherish_flutter_riverpod_template/core/network/auth_interceptor.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/token_storage.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/auth_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/application/auth_notifier.dart';
import 'package:flutter/foundation.dart';

part 'dio_client.g.dart';

@riverpod
TokenStore tokenStorage(TokenStorageRef ref) {
  return TokenStorage();
}

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepository(ref.watch(dioProvider));
}

@riverpod
Dio dio(DioRef ref) {
  final tokenStorage = ref.watch(tokenStorageProvider);

  final baseOptions = BaseOptions(
    baseUrl: EnvConfig.baseUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
    sendTimeout: const Duration(seconds: 15),
  );

  final dio = Dio(baseOptions);

  final refreshDio = Dio(baseOptions);

  dio.interceptors.add(
    AuthInterceptor(
      tokenStorage: tokenStorage,
      refreshClient: refreshDio,
      onUnauthorized: () async => ref.invalidate(authNotifierProvider),
    ),
  );

  if (kDebugMode) {
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: false,
        requestBody: false,
        responseBody: false,
        responseHeader: false,
        compact: true,
      ),
    );
  }

  return dio;
}
