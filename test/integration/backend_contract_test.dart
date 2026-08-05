import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:cherish_flutter_riverpod_template/core/network/api_response.dart';
import 'package:cherish_flutter_riverpod_template/core/network/auth_interceptor.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/auth_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/token_storage.dart';
import 'package:cherish_flutter_riverpod_template/features/products/data/products_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/data/mock_payment_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/data/payment_orders_repository.dart';

const integrationBaseUrl = String.fromEnvironment('INTEGRATION_BASE_URL');

class MemoryTokenStore implements TokenStore {
  String? accessToken;
  String? refreshToken;

  @override
  Future<void> clearTokens() async {
    accessToken = null;
    refreshToken = null;
  }

  @override
  Future<String?> getAccessToken() async => accessToken;

  @override
  Future<String?> getRefreshToken() async => refreshToken;

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    this.accessToken = accessToken;
    this.refreshToken = refreshToken;
  }
}

void main() {
  test(
    'runs the Flutter client against the real NestJS contract',
    () async {
      final baseDio = Dio(BaseOptions(baseUrl: integrationBaseUrl));
      final registerResponse = await baseDio.post<dynamic>(
        '/auth/register',
        data: {
          'email':
              'flutter.integration.${DateTime.now().microsecondsSinceEpoch}@example.com',
          'password': 'Flutter123!',
        },
      );
      final registered = ApiResponseParser.unwrapData<Map<String, dynamic>>(
        registerResponse.data,
      );
      final email =
          (registered['user'] as Map<String, dynamic>)['email'] as String;
      const password = 'Flutter123!';

      final tokenStore = MemoryTokenStore();
      final client = Dio(BaseOptions(baseUrl: integrationBaseUrl));
      final refreshClient = Dio(BaseOptions(baseUrl: integrationBaseUrl));
      client.interceptors.add(
        AuthInterceptor(tokenStorage: tokenStore, refreshClient: refreshClient),
      );
      final authRepository = AuthRepository(client);
      final productsRepository = ProductsRepository(client);

      final session = await authRepository.login(
        email: email,
        password: password,
      );
      await tokenStore.saveTokens(
        accessToken: session.accessToken,
        refreshToken: session.refreshToken,
      );
      final profile = await authRepository.profile();
      final products = await productsRepository.getProducts();
      expect(profile.email, email);
      expect(products, isNotEmpty);

      final paymentRepository = MockPaymentRepository(client);
      final pendingOrder = await paymentRepository.createOrder(
        productId: '1',
      );
      expect(pendingOrder.status, 'PENDING');
      final paidOrder = await paymentRepository.payOrder(
        pendingOrder.outTradeNo,
        outcome: 'success',
      );
      expect(paidOrder.status, 'SUCCESS');
      final repeatedPayment = await paymentRepository.payOrder(
        pendingOrder.outTradeNo,
        outcome: 'success',
      );
      expect(repeatedPayment.status, 'SUCCESS');
      await expectLater(
        paymentRepository.payOrder(
          pendingOrder.outTradeNo,
          outcome: 'failed',
        ),
        throwsA(
          isA<ApiException>()
              .having((error) => error.statusCode, 'statusCode', 400)
              .having((error) => error.message, 'message', contains('SUCCESS')),
        ),
      );
      await expectLater(
        paymentRepository.payOrder(
          pendingOrder.outTradeNo,
          outcome: 'success',
          amount: 1,
        ),
        throwsA(isA<ApiException>()),
      );

      final failedOrder = await paymentRepository.createOrder(
        productId: '1',
      );
      final failedPayment = await paymentRepository.payOrder(
        failedOrder.outTradeNo,
        outcome: 'failed',
      );
      expect(failedPayment.status, 'FAILED');

      final ordersPage = await PaymentOrdersRepository(client).getOrders();
      expect(ordersPage.total, greaterThanOrEqualTo(2));
      expect(
        ordersPage.items.map((order) => order.outTradeNo),
        contains(pendingOrder.outTradeNo),
      );

      await tokenStore.saveTokens(
        accessToken: 'expired-access-for-integration-test',
        refreshToken: session.refreshToken,
      );
      final replayedProfile = await authRepository.profile();
      expect(replayedProfile.email, email);
      expect(
        tokenStore.accessToken,
        isNot('expired-access-for-integration-test'),
      );

      await authRepository.logout();
      await expectLater(
        authRepository.profile(),
        throwsA(
          isA<ApiException>().having(
            (error) => error.kind,
            'kind',
            ApiExceptionKind.unauthorized,
          ),
        ),
      );
      expect(tokenStore.accessToken, isNull);
    },
    skip: integrationBaseUrl.isEmpty
        ? 'Pass --dart-define=INTEGRATION_BASE_URL=... to run against NestJS.'
        : false,
  );
}
