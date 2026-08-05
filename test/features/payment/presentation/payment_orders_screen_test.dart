import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/application/payment_orders_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/data/payment_orders_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/domain/payment_order.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/presentation/payment_orders_screen.dart';

class MockPaymentOrdersRepository extends Mock
    implements PaymentOrdersRepositoryContract {}

void main() {
  testWidgets('shows payment order details and status', (tester) async {
    final repository = MockPaymentOrdersRepository();
    when(() => repository.getOrders(page: 1, pageSize: 20)).thenAnswer(
      (_) async => const PaymentOrderPage(
        items: [
          PaymentOrder(
            id: 42,
            outTradeNo: 'order-42',
            userId: 7,
            serviceType: 'WECHAT_NATIVE',
            productId: '1',
            transactionId: 'tx-42',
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
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          paymentOrdersRepositoryProvider.overrideWithValue(repository),
        ],
        child: const MaterialApp(home: PaymentOrdersScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Product 1 | CNY 998.00'), findsOneWidget);
    expect(find.text('SUCCESS'), findsOneWidget);
    expect(find.textContaining('order-42'), findsOneWidget);
  });
}
