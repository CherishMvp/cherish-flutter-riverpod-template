import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:cherish_flutter_riverpod_template/core/utils/toast_utils.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/application/mock_payment_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/products/application/products_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/products/domain/product_model.dart';

class MockPaymentSection extends ConsumerWidget {
  const MockPaymentSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productsNotifierProvider);
    final payment = ref.watch(mockPaymentNotifierProvider);
    return products.when(
      loading: () => const Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: LinearProgressIndicator(),
        ),
      ),
      error: (error, _) => _ErrorCard(
        message: userFacingErrorMessage(error, fallback: 'Unable to load products.'),
        onRetry: () => ref.read(productsNotifierProvider.notifier).refresh(),
      ),
      data: (items) => _PaymentCard(products: items, payment: payment, ref: ref),
    );
  }
}

class _PaymentCard extends StatelessWidget {
  const _PaymentCard({required this.products, required this.payment, required this.ref});

  final List<ProductModel> products;
  final AsyncValue payment;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final order = payment.valueOrNull;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Mock payment flow', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (payment.hasError) ...[
              Text(
                userFacingErrorMessage(payment.error, fallback: 'Mock payment failed.'),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
              const SizedBox(height: 8),
            ],
            if (order == null) ...[
              const Text('Choose a product to create a development-only order.'),
              const SizedBox(height: 8),
              for (final product in products) _ProductChoice(product: product, ref: ref),
            ] else ...[
              Text('Order: ${order.outTradeNo}\nStatus: ${order.status}'),
              const SizedBox(height: 8),
              if (order.status == 'PENDING') ...[
                FilledButton(
                  onPressed: () async {
                    await ref.read(mockPaymentNotifierProvider.notifier).paySuccess();
                    if (ref.read(mockPaymentNotifierProvider).valueOrNull?.status == 'SUCCESS') {
                      ToastUtils.showSuccess('Mock payment succeeded');
                    }
                  },
                  child: const Text('Simulate success'),
                ),
                OutlinedButton(
                  onPressed: () => ref.read(mockPaymentNotifierProvider.notifier).payFailure(),
                  child: const Text('Simulate failure'),
                ),
              ] else
                const Text('This order is final and cannot be paid again.'),
            ],
            if (products.isEmpty) const Text('No products available.'),
          ],
        ),
      ),
    );
  }
}

class _ProductChoice extends StatelessWidget {
  const _ProductChoice({required this.product, required this.ref});

  final ProductModel product;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(product.name),
        subtitle: Text('¥${product.price}'),
        trailing: FilledButton(
          onPressed: () => ref.read(mockPaymentNotifierProvider.notifier).start(product.id.toString()),
          child: const Text('Select and create order'),
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(message, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              const SizedBox(height: 8),
              OutlinedButton(onPressed: onRetry, child: const Text('Retry products')),
            ],
          ),
        ),
      );
}
