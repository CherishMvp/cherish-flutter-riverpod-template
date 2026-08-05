import 'package:flutter_test/flutter_test.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';

void main() {
  test('uses ApiException.message instead of the full exception object', () {
    const error = ApiException(
      message: '邮箱或密码错误',
      kind: ApiExceptionKind.unauthorized,
    );

    expect(userFacingErrorMessage(error), '邮箱或密码错误');
  });

  test('uses a safe fallback for internal errors', () {
    expect(
      userFacingErrorMessage(StateError('internal details')),
      '请求失败，请稍后重试',
    );
  });
}
