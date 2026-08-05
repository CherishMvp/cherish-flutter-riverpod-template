import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/application/payment_orders_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/domain/payment_order.dart';

class PaymentOrdersScreen extends ConsumerWidget {
  const PaymentOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(paymentOrdersNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Payment orders')),
      body: orders.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => _ErrorView(
          message: userFacingErrorMessage(
            error,
            fallback: 'Unable to load payment orders.',
          ),
          onRetry: () =>
              ref.read(paymentOrdersNotifierProvider.notifier).refresh(),
        ),
        data: (page) => RefreshIndicator(
          onRefresh: () =>
              ref.read(paymentOrdersNotifierProvider.notifier).refresh(),
          child: page.items.isEmpty
              ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: const [
                    SizedBox(height: 180),
                    Center(child: Text('No payment orders yet.')),
                  ],
                )
              : ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  itemCount: page.items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) =>
                      _PaymentOrderTile(order: page.items[index]),
                ),
        ),
      ),
    );
  }
}

class _PaymentOrderTile extends StatelessWidget {
  const _PaymentOrderTile({required this.order});

  final PaymentOrder order;

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (order.status) {
      'SUCCESS' => Colors.green,
      'FAILED' => Theme.of(context).colorScheme.error,
      _ => Colors.orange,
    };
    return Card(
      child: ListTile(
        title: Text(
          'Product ${order.productId} | ${order.currency} '
          '${(order.amount / 100).toStringAsFixed(2)}',
        ),
        subtitle: Text(
          'Order: ${order.outTradeNo}\n'
          'Channel: ${order.serviceType}\n'
          'Transaction: ${order.transactionId ?? '-'}',
        ),
        isThreeLine: true,
        trailing: Text(
          order.status,
          style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
