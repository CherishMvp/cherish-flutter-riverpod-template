import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';

void main() {
  test('maps NestJS error envelope into HTTP and business codes', () {
    final requestOptions = RequestOptions(path: '/auth/profile');
    final error = DioException(
      requestOptions: requestOptions,
      type: DioExceptionType.badResponse,
      response: Response<dynamic>(
        requestOptions: requestOptions,
        statusCode: 401,
        data: {
          'code': 10002,
          'message': 'Token 已失效',
          'data': null,
          'timestamp': '2026-08-04T00:00:00.000Z',
          'path': '/api/v1/auth/profile',
        },
      ),
    );

    final exception = ApiException.fromDioException(error);

    expect(exception.statusCode, 401);
    expect(exception.businessCode, 10002);
    expect(exception.message, 'Token 已失效');
    expect(exception.details, isA<Map<String, dynamic>>());
  });

  test('maps connection errors without exposing DioException to callers', () {
    final exception = ApiException.fromDioException(
      DioException(
        requestOptions: RequestOptions(path: '/products'),
        type: DioExceptionType.connectionError,
      ),
    );

    expect(exception.kind, ApiExceptionKind.network);
    expect(exception.message, contains('连接'));
  });
}
