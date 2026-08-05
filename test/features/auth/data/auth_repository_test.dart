import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:cherish_flutter_riverpod_template/core/network/auth_interceptor.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/auth_repository.dart';

class MockDio extends Mock implements Dio {}

Response<dynamic> response(dynamic data, {int statusCode = 200}) {
  return Response<dynamic>(
    requestOptions: RequestOptions(path: '/test'),
    statusCode: statusCode,
    data: data,
  );
}

void main() {
  late MockDio dio;
  late AuthRepository repository;

  setUp(() {
    dio = MockDio();
    repository = AuthRepository(dio);
  });

  test('login sends email/password and parses both tokens', () async {
    when(
      () => dio.post<dynamic>(
        '/auth/login',
        data: {'email': 'person@example.com', 'password': 'secret123'},
        options: any(named: 'options'),
      ),
    ).thenAnswer(
      (_) async => response({
        'code': 200,
        'message': 'success',
        'data': {
          'access_token': 'access',
          'refresh_token': 'refresh',
          'user': {
            'id': 7,
            'email': 'person@example.com',
            'name': 'Person',
            'avatar': null,
            'role': null,
            'createdAt': '2026-08-04T00:00:00.000Z',
            'updatedAt': '2026-08-04T00:00:00.000Z',
          },
        },
      }),
    );

    final session = await repository.login(
      email: 'person@example.com',
      password: 'secret123',
    );

    expect(session.accessToken, 'access');
    expect(session.refreshToken, 'refresh');
    expect(session.user?.id, 7);
    final captured = verify(
      () => dio.post<dynamic>(
        '/auth/login',
        data: captureAny(named: 'data'),
        options: captureAny(named: 'options'),
      ),
    ).captured;
    expect(captured.first, {
      'email': 'person@example.com',
      'password': 'secret123',
    });
    expect((captured[1] as Options).extra?[AuthInterceptor.skipAuth], true);
  });

  test('profile parses the real user response', () async {
    when(() => dio.get<dynamic>('/auth/profile')).thenAnswer(
      (_) async => response({
        'code': 200,
        'message': 'success',
        'data': {
          'id': 3,
          'email': 'profile@example.com',
          'name': 'Profile User',
          'avatar': 'https://cdn.example.com/avatar.png',
          'role': {
            'id': 1,
            'name': 'USER',
            'description': null,
            'permissions': [
              {'id': 2, 'code': 'product:read', 'description': null},
            ],
          },
          'createdAt': '2026-08-01T00:00:00.000Z',
          'updatedAt': '2026-08-02T00:00:00.000Z',
        },
      }),
    );

    final user = await repository.profile();

    expect(user.id, 3);
    expect(user.role?.name, 'USER');
    expect(user.role?.permissions.single.code, 'product:read');
    expect(user.createdAt.year, 2026);
  });

  test('maps Dio failures to ApiException', () async {
    when(() => dio.get<dynamic>('/auth/profile')).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/auth/profile'),
        response: response({
          'code': 10002,
          'message': 'invalid token',
          'data': null,
        }, statusCode: 401),
        type: DioExceptionType.badResponse,
      ),
    );

    await expectLater(
      repository.profile(),
      throwsA(
        isA<ApiException>()
            .having((error) => error.statusCode, 'status', 401)
            .having((error) => error.businessCode, 'business code', 10002)
            .having(
              (error) => error.kind,
              'kind',
              ApiExceptionKind.unauthorized,
            ),
      ),
    );
  });
}
