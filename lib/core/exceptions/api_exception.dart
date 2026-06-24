import 'package:dio/dio.dart';

class ApiException implements Exception {
  final int? code;
  final String message;
  final dynamic details;

  ApiException({this.code, required this.message, this.details});

  @override
  String toString() => 'ApiException(code: $code, message: $message)';

  factory ApiException.fromDioException(DioException dioException) {
    int? code = dioException.response?.statusCode;
    String message = 'Unknown network error occurred';
    dynamic details;

    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        message = 'Connection timeout';
        break;
      case DioExceptionType.sendTimeout:
        message = 'Request timeout';
        break;
      case DioExceptionType.receiveTimeout:
        message = 'Response timeout';
        break;
      case DioExceptionType.badResponse:
        final responseData = dioException.response?.data;
        if (responseData is Map<String, dynamic>) {
          final backendMsg = responseData['message'] ?? responseData['error'] ?? responseData['msg'];
          final backendCode = responseData['code'] ?? responseData['status'];
          if (backendMsg != null) {
            message = backendMsg.toString();
          }
          if (backendCode != null) {
            code = int.tryParse(backendCode.toString()) ?? code;
          }
          details = responseData;
        } else {
          message = 'Server error: ${dioException.response?.statusMessage ?? 'Bad Response'}';
        }
        break;
      case DioExceptionType.cancel:
        message = 'Request cancelled';
        break;
      case DioExceptionType.connectionError:
        message = 'Connection failed. Please check your internet connection';
        break;
      case DioExceptionType.unknown:
      default:
        if (dioException.error != null) {
          message = dioException.error.toString();
        } else {
          message = dioException.message ?? 'Unknown network error';
        }
        break;
    }

    return ApiException(code: code, message: message, details: details);
  }
}
