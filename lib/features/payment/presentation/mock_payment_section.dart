import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:cherish_flutter_riverpod_template/core/utils/toast_utils.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/application/mock_payment_notifier.dart';

class MockPaymentSection extends ConsumerWidget {
  const MockPaymentSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(mockPaymentNotifierProvider);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: state.when(
          loading: () => const LinearProgressIndicator(),
          error: (error, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(userFacingErrorMessage(error, fallback: 'Mock payment failed.')),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => ref.read(mockPaymentNotifierProvider.notifier).start('flutter-demo-monthly'),
                child: const Text('Retry mock order'),
              ),
            ],
          ),
          data: (order) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Mock payment flow', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(order == null ? 'Create a development-only payment order.' : 'Order: ${order.outTradeNo}\nStatus: ${order.status}'),
              const SizedBox(height: 8),
              if (order == null)
                FilledButton(
                  onPressed: () => ref.read(mockPaymentNotifierProvider.notifier).start('flutter-demo-monthly'),
                  child: const Text('Create mock order'),
                )
              else ...[
                FilledButton(
                  onPressed: () async {
                    await ref.read(mockPaymentNotifierProvider.notifier).paySuccess();
                    final current = ref.read(mockPaymentNotifierProvider).valueOrNull;
                    if (current?.status == 'SUCCESS') ToastUtils.showSuccess('Mock payment succeeded');
                  },
                  child: const Text('Simulate success'),
                ),
                OutlinedButton(
                  onPressed: () => ref.read(mockPaymentNotifierProvider.notifier).payFailure(),
                  child: const Text('Simulate failure'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
