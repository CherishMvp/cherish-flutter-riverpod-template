import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cherish_flutter_riverpod_template/core/network/dio_client.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/data/mock_payment_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/domain/mock_payment_order.dart';

part 'mock_payment_notifier.g.dart';

@riverpod
MockPaymentRepositoryContract mockPaymentRepository(MockPaymentRepositoryRef ref) {
  return MockPaymentRepository(ref.watch(dioProvider));
}

@riverpod
class MockPaymentNotifier extends _$MockPaymentNotifier {
  @override
  Future<MockPaymentOrder?> build() async => null;

  Future<void> start(String productId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(mockPaymentRepositoryProvider).createOrder(productId: productId),
    );
  }

  Future<void> paySuccess() => _pay('success');

  Future<void> payFailure() => _pay('failed');

  Future<void> _pay(String outcome) async {
    final order = state.valueOrNull;
    if (order == null) return;
    state = await AsyncValue.guard(
      () => ref.read(mockPaymentRepositoryProvider).payOrder(order.outTradeNo, outcome: outcome),
    );
  }
}
