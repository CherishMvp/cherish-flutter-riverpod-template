import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:cherish_flutter_riverpod_template/core/config/env_config.dart';
import 'package:cherish_flutter_riverpod_template/core/network/auth_interceptor.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/token_storage.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/application/auth_notifier.dart';
import 'package:flutter/foundation.dart';

part 'dio_client.g.dart';

@riverpod
TokenStorage tokenStorage(TokenStorageRef ref) {
  return TokenStorage();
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
  if (kDebugMode) {
    refreshDio.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseHeader: false,
    ));
  }

  dio.interceptors.add(AuthInterceptor(
    tokenStorage,
    refreshDio,
    onTokenExpired: () {
      ref.read(authNotifierProvider.notifier).logout();
    },
  ));

  if (kDebugMode) {
    dio.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      compact: true,
    ));
  }

  return dio;
}
