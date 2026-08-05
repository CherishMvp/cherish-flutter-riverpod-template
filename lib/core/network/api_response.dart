import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';

class ApiResponseParser {
  const ApiResponseParser._();

  static T unwrapData<T>(dynamic payload) {
    if (payload is! Map) {
      throw ApiException.protocol(message: '服务器响应格式无效', details: payload);
    }

    final body = Map<String, dynamic>.from(payload);
    final rawCode = body['code'];
    final code = rawCode is int ? rawCode : int.tryParse('$rawCode');
    final message = body['message'];

    if (code == null || message is! String || !body.containsKey('data')) {
      throw ApiException.protocol(
        message: '服务器响应缺少 code、message 或 data 字段',
        details: body,
      );
    }

    if (code != 200) {
      throw ApiException(
        businessCode: code,
        message: message,
        details: body,
        kind: ApiExceptionKind.business,
      );
    }

    return body['data'] as T;
  }
}
