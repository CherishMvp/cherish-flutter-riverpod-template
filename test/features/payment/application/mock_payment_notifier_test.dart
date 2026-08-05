import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/application/mock_payment_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/data/mock_payment_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/domain/mock_payment_order.dart';

class MockPaymentRepository extends Mock implements MockPaymentRepositoryContract {}

void main() {
  test('runs mock payment from pending to success', () async {
    final repository = MockPaymentRepository();
    const pending = MockPaymentOrder(
      id: 42,
      outTradeNo: 'mock-order-42',
      productId: 'flutter-demo-monthly',
      amount: 1990,
      currency: 'CNY',
      status: 'PENDING',
    );
    final success = pending.copyWith(status: 'SUCCESS');
    when(() => repository.createOrder(productId: 'flutter-demo-monthly'))
        .thenAnswer((_) async => pending);
    when(() => repository.payOrder('mock-order-42', outcome: 'success'))
        .thenAnswer((_) async => success);

    final container = ProviderContainer(
      overrides: [
        mockPaymentRepositoryProvider.overrideWithValue(repository),
      ],
    );
    addTearDown(container.dispose);

    final notifier = container.read(mockPaymentNotifierProvider.notifier);
    await notifier.start('flutter-demo-monthly');
    await notifier.paySuccess();

    expect(container.read(mockPaymentNotifierProvider).value, success);
    verify(() => repository.createOrder(productId: 'flutter-demo-monthly')).called(1);
    verify(() => repository.payOrder('mock-order-42', outcome: 'success')).called(1);
  });
}
