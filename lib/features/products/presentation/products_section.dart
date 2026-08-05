import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:cherish_flutter_riverpod_template/features/products/application/products_notifier.dart';

class ProductsSection extends ConsumerWidget {
  const ProductsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productsNotifierProvider);
    return products.when(
      loading: () => const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: CircularProgressIndicator(),
        ),
      ),
      error: (error, _) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _message(error),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () =>
                    ref.read(productsNotifierProvider.notifier).refresh(),
                icon: const Icon(Icons.refresh),
                label: const Text('Retry products'),
              ),
            ],
          ),
        ),
      ),
      data: (items) => Column(
        children: [
          for (final product in items)
            Card(
              child: ListTile(
                leading: CircleAvatar(child: Text(product.id.toString())),
                title: Text(product.name),
                trailing: Text(
                  '¥${product.price}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          if (items.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('No products available.'),
            ),
        ],
      ),
    );
  }

  String _message(Object error) {
    return userFacingErrorMessage(
      error,
      fallback: 'Unable to load products. Please try again.',
    );
  }
}
