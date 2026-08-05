import 'package:dio/dio.dart';

enum ApiExceptionKind {
  network,
  timeout,
  unauthorized,
  validation,
  business,
  server,
  protocol,
  cancelled,
  unknown,
}

String userFacingErrorMessage(Object? error, {String fallback = '请求失败，请稍后重试'}) {
  if (error is ApiException && error.message.trim().isNotEmpty) {
    return error.message;
  }
  if (error is String && error.trim().isNotEmpty) {
    return error;
  }
  return fallback;
}

class ApiException implements Exception {
  final int? statusCode;
  final int? businessCode;
  final String message;
  final dynamic details;
  final ApiExceptionKind kind;

  const ApiException({
    this.statusCode,
    this.businessCode,
    required this.message,
    this.details,
    this.kind = ApiExceptionKind.unknown,
  });

  int? get code => businessCode ?? statusCode;

  const ApiException.protocol({required String message, dynamic details})
    : this(message: message, details: details, kind: ApiExceptionKind.protocol);

  @override
  String toString() =>
      'ApiException(statusCode: $statusCode, businessCode: $businessCode, '
      'kind: $kind, message: $message)';

  factory ApiException.fromDioException(DioException dioException) {
    final statusCode = dioException.response?.statusCode;
    final responseData = _mapResponseData(dioException.response?.data);
    final message =
        _messageFrom(responseData) ?? _fallbackMessage(dioException);
    final businessCode = _intFrom(
      responseData?['code'] ?? responseData?['errorCode'],
    );

    return ApiException(
      statusCode: statusCode,
      businessCode: businessCode,
      message: message,
      details: responseData ?? dioException.error,
      kind: _kindFor(dioException, statusCode),
    );
  }

  static Map<String, dynamic>? _mapResponseData(dynamic data) {
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    return null;
  }

  static String? _messageFrom(Map<String, dynamic>? data) {
    final value = data?['message'] ?? data?['error'] ?? data?['msg'];
    return value?.toString();
  }

  static int? _intFrom(dynamic value) =>
      value is int ? value : int.tryParse(value?.toString() ?? '');

  static ApiExceptionKind _kindFor(DioException error, int? statusCode) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiExceptionKind.timeout;
      case DioExceptionType.connectionError:
        return ApiExceptionKind.network;
      case DioExceptionType.badCertificate:
        return ApiExceptionKind.network;
      case DioExceptionType.cancel:
        return ApiExceptionKind.cancelled;
      case DioExceptionType.badResponse:
        if (statusCode == 401) return ApiExceptionKind.unauthorized;
        if (statusCode == 400 || statusCode == 422) {
          return ApiExceptionKind.validation;
        }
        if (statusCode != null && statusCode >= 500) {
          return ApiExceptionKind.server;
        }
        return ApiExceptionKind.business;
      case DioExceptionType.unknown:
        return ApiExceptionKind.unknown;
    }
  }

  static String _fallbackMessage(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return '连接超时，请检查服务地址';
      case DioExceptionType.sendTimeout:
        return '请求超时，请稍后重试';
      case DioExceptionType.receiveTimeout:
        return '响应超时，请稍后重试';
      case DioExceptionType.connectionError:
        return '网络连接失败，请检查网络或后端服务';
      case DioExceptionType.badCertificate:
        return '服务器证书校验失败';
      case DioExceptionType.cancel:
        return '请求已取消';
      case DioExceptionType.badResponse:
        return error.response?.statusMessage ?? '服务器返回错误';
      case DioExceptionType.unknown:
        return error.message ?? '未知网络错误';
    }
  }
}
