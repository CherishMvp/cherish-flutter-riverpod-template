import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:cherish_flutter_riverpod_template/features/products/application/products_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/products/data/products_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/products/domain/product_model.dart';
import 'package:cherish_flutter_riverpod_template/features/products/presentation/products_section.dart';

class MockProductsRepository extends Mock implements ProductsRepository {}

Widget testApp(ProductsRepository repository) {
  return ProviderScope(
    overrides: [productsRepositoryProvider.overrideWithValue(repository)],
    child: const MaterialApp(home: Scaffold(body: ProductsSection())),
  );
}

void main() {
  testWidgets('shows products returned by the backend', (tester) async {
    final repository = MockProductsRepository();
    when(repository.getProducts).thenAnswer(
      (_) async => const [
        ProductModel(id: 1, name: 'Product one', price: 12.5),
      ],
    );

    await tester.pumpWidget(testApp(repository));
    await tester.pumpAndSettle();

    expect(find.text('Product one'), findsOneWidget);
    expect(find.text('¥12.5'), findsOneWidget);
  });

  testWidgets('shows an understandable retry state on failure', (tester) async {
    final repository = MockProductsRepository();
    when(repository.getProducts).thenThrow(
      const ApiException(
        message: 'Service unavailable',
        kind: ApiExceptionKind.server,
      ),
    );

    await tester.pumpWidget(testApp(repository));
    await tester.pumpAndSettle();

    expect(find.text('Service unavailable'), findsOneWidget);
    expect(find.text('Retry products'), findsOneWidget);
  });
}
