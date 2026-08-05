import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cherish_flutter_riverpod_template/core/network/auth_interceptor.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/token_storage.dart';

class MockTokenStore extends Mock implements TokenStore {}

class ScriptedAdapter implements HttpClientAdapter {
  ScriptedAdapter(this.responses, {this.delay = Duration.zero});

  final Map<String, List<ResponseBody>> responses;
  final Duration delay;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    if (delay != Duration.zero) {
      await Future<void>.delayed(delay);
    }
    final queue = responses[options.path];
    if (queue == null || queue.isEmpty) {
      throw StateError('No scripted response for ${options.path}');
    }
    return queue.removeAt(0);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody body(int statusCode, Object data) {
  return ResponseBody.fromString(
    data is String ? data : data.toString(),
    statusCode,
    headers: <String, List<String>>{
      Headers.contentTypeHeader: <String>[Headers.jsonContentType],
    },
  );
}

void main() {
  setUp(() {
    registerFallbackValue(RequestOptions(path: '/fallback'));
  });

  test('refreshes once and retries the original request after a 401', () async {
    final store = MockTokenStore();
    when(store.getAccessToken).thenAnswer((_) async => 'expired-access');
    when(store.getRefreshToken).thenAnswer((_) async => 'valid-refresh');
    when(
      () => store.saveTokens(
        accessToken: any(named: 'accessToken'),
        refreshToken: any(named: 'refreshToken'),
      ),
    ).thenAnswer((_) async {});

    final mainAdapter = ScriptedAdapter({
      '/protected': <ResponseBody>[
        body(401, '{"code":10002,"message":"Token 已失效","data":null}'),
      ],
    });
    final refreshAdapter = ScriptedAdapter({
      '/auth/refresh': <ResponseBody>[
        body(
          201,
          '{"code":200,"message":"success","data":{"access_token":"new-access","refresh_token":"new-refresh"}}',
        ),
      ],
      '/protected': <ResponseBody>[
        body(200, '{"code":200,"message":"success","data":{"ok":true}}'),
      ],
    });

    final client = Dio(BaseOptions(baseUrl: 'http://test'))
      ..httpClientAdapter = mainAdapter;
    final refreshClient = Dio(BaseOptions(baseUrl: 'http://test'))
      ..httpClientAdapter = refreshAdapter;
    client.interceptors.add(
      AuthInterceptor(tokenStorage: store, refreshClient: refreshClient),
    );

    final response = await client.get<Map<String, dynamic>>('/protected');

    expect(response.data, {
      'code': 200,
      'message': 'success',
      'data': {'ok': true},
    });
    verify(
      () => store.saveTokens(
        accessToken: 'new-access',
        refreshToken: 'new-refresh',
      ),
    ).called(1);
    expect(
      refreshAdapter.requests.last.headers['Authorization'],
      'Bearer new-access',
    );
  });

  test('coalesces concurrent 401 responses into one refresh request', () async {
    final store = MockTokenStore();
    when(store.getAccessToken).thenAnswer((_) async => 'expired-access');
    when(store.getRefreshToken).thenAnswer((_) async => 'valid-refresh');
    when(
      () => store.saveTokens(
        accessToken: any(named: 'accessToken'),
        refreshToken: any(named: 'refreshToken'),
      ),
    ).thenAnswer((_) async {});

    final mainAdapter = ScriptedAdapter({
      '/first': <ResponseBody>[
        body(401, '{"code":10002,"message":"Token 已失效","data":null}'),
      ],
      '/second': <ResponseBody>[
        body(401, '{"code":10002,"message":"Token 已失效","data":null}'),
      ],
    });
    final refreshAdapter = ScriptedAdapter({
      '/auth/refresh': <ResponseBody>[
        body(
          201,
          '{"code":200,"message":"success","data":{"access_token":"new-access","refresh_token":"new-refresh"}}',
        ),
      ],
      '/first': <ResponseBody>[
        body(200, '{"code":200,"message":"success","data":{"id":1}}'),
      ],
      '/second': <ResponseBody>[
        body(200, '{"code":200,"message":"success","data":{"id":2}}'),
      ],
    }, delay: const Duration(milliseconds: 30));

    final client = Dio(BaseOptions(baseUrl: 'http://test'))
      ..httpClientAdapter = mainAdapter;
    final refreshClient = Dio(BaseOptions(baseUrl: 'http://test'))
      ..httpClientAdapter = refreshAdapter;
    client.interceptors.add(
      AuthInterceptor(tokenStorage: store, refreshClient: refreshClient),
    );

    final responses = await Future.wait([
      client.get<Map<String, dynamic>>('/first'),
      client.get<Map<String, dynamic>>('/second'),
    ]);

    expect(responses.map((response) => response.data?['data']), [
      {'id': 1},
      {'id': 2},
    ]);
    expect(
      refreshAdapter.requests.where(
        (request) => request.path == '/auth/refresh',
      ),
      hasLength(1),
    );
  });

  test('clears tokens and notifies the session when refresh fails', () async {
    final store = MockTokenStore();
    when(store.getAccessToken).thenAnswer((_) async => 'expired-access');
    when(store.getRefreshToken).thenAnswer((_) async => 'invalid-refresh');
    when(store.clearTokens).thenAnswer((_) async {});

    final client = Dio(BaseOptions(baseUrl: 'http://test'))
      ..httpClientAdapter = ScriptedAdapter({
        '/protected': <ResponseBody>[
          body(401, '{"code":10002,"message":"Token 已失效","data":null}'),
        ],
      });
    final refreshClient = Dio(BaseOptions(baseUrl: 'http://test'))
      ..httpClientAdapter = ScriptedAdapter({
        '/auth/refresh': <ResponseBody>[
          body(401, '{"code":10002,"message":"刷新令牌无效","data":null}'),
        ],
      });
    var unauthorizedCount = 0;
    client.interceptors.add(
      AuthInterceptor(
        tokenStorage: store,
        refreshClient: refreshClient,
        onUnauthorized: () async => unauthorizedCount++,
      ),
    );

    await expectLater(client.get('/protected'), throwsA(isA<DioException>()));

    verify(store.clearTokens).called(1);
    expect(unauthorizedCount, 1);
  });
}
