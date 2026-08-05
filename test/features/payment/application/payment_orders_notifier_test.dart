import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/application/payment_orders_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/data/payment_orders_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/domain/payment_order.dart';

class MockPaymentOrdersRepository extends Mock
    implements PaymentOrdersRepositoryContract {}

void main() {
  test('loads the authenticated user payment orders', () async {
    final repository = MockPaymentOrdersRepository();
    const page = PaymentOrderPage(
      items: [
        PaymentOrder(
          id: 42,
          outTradeNo: 'order-42',
          userId: 7,
          serviceType: 'WECHAT_NATIVE',
          productId: '1',
          amount: 99800,
          currency: 'CNY',
          status: 'SUCCESS',
          alreadyProcessed: false,
        ),
      ],
      page: 1,
      pageSize: 20,
      total: 1,
      totalPages: 1,
    );
    when(() => repository.getOrders(page: 1, pageSize: 20))
        .thenAnswer((_) async => page);

    final container = ProviderContainer(
      overrides: [
        paymentOrdersRepositoryProvider.overrideWithValue(repository),
      ],
    );
    addTearDown(container.dispose);

    final result = await container.read(paymentOrdersNotifierProvider.future);

    expect(result.items.single.outTradeNo, 'order-42');
    verify(() => repository.getOrders(page: 1, pageSize: 20)).called(1);
  });
}
