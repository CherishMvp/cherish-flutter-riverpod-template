import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/presentation/mock_payment_section.dart';
import 'package:cherish_flutter_riverpod_template/features/products/application/products_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/products/data/products_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/products/domain/product_model.dart';

class MockProductsRepository extends Mock implements ProductsRepository {}

void main() {
  testWidgets('shows real products as mock payment choices', (tester) async {
    final repository = MockProductsRepository();
    when(repository.getProducts).thenAnswer(
      (_) async => const [
        ProductModel(id: 1, name: 'Premium Course', price: 998),
        ProductModel(id: 2, name: 'RBAC Pack', price: 1299),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [productsRepositoryProvider.overrideWithValue(repository)],
        child: const MaterialApp(home: Scaffold(body: MockPaymentSection())),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Premium Course'), findsOneWidget);
    expect(find.text('RBAC Pack'), findsOneWidget);
    expect(find.text('Select and create order'), findsNWidgets(2));
  });
}
