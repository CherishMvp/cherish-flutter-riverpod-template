import 'package:flutter_test/flutter_test.dart';
import 'package:cherish_flutter_riverpod_template/core/network/api_response.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';

void main() {
  group('ApiResponseParser', () {
    test('unwraps successful data from the NestJS response envelope', () {
      final data = ApiResponseParser.unwrapData<Map<String, dynamic>>({
        'code': 200,
        'message': 'success',
        'data': {'id': 1},
      });

      expect(data, {'id': 1});
    });

    test('throws ApiException for a non-success business code', () {
      expect(
        () => ApiResponseParser.unwrapData<dynamic>({
          'code': 10001,
          'message': '邮箱格式不正确',
          'data': null,
        }),
        throwsA(
          isA<ApiException>()
              .having((error) => error.businessCode, 'businessCode', 10001)
              .having((error) => error.message, 'message', '邮箱格式不正确'),
        ),
      );
    });

    test('throws a protocol error when the envelope is malformed', () {
      expect(
        () => ApiResponseParser.unwrapData<dynamic>({'data': {}}),
        throwsA(
          isA<ApiException>().having(
            (error) => error.kind,
            'kind',
            ApiExceptionKind.protocol,
          ),
        ),
      );
    });
  });
}
