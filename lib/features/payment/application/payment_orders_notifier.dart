import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cherish_flutter_riverpod_template/core/network/dio_client.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/data/payment_orders_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/domain/payment_order.dart';

part 'payment_orders_notifier.g.dart';

@riverpod
PaymentOrdersRepositoryContract paymentOrdersRepository(
  PaymentOrdersRepositoryRef ref,
) {
  return PaymentOrdersRepository(ref.watch(dioProvider));
}

@riverpod
class PaymentOrdersNotifier extends _$PaymentOrdersNotifier {
  @override
  Future<PaymentOrderPage> build() {
    return ref.read(paymentOrdersRepositoryProvider).getOrders();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}
