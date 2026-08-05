import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cherish_flutter_riverpod_template/core/theme/app_theme.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/application/auth_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/auth_state.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/user_model.dart';
import 'package:cherish_flutter_riverpod_template/features/home/presentation/home_screen.dart';
import 'package:cherish_flutter_riverpod_template/features/products/application/products_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/products/data/products_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/products/domain/product_model.dart';

class FakeAuthNotifier extends AuthNotifier {
  @override
  FutureOr<AuthState> build() async => AuthState.authenticated(
    UserModel(
      id: 5,
      email: 'person@example.com',
      name: 'Person',
      createdAt: DateTime.utc(2026, 8, 1),
      updatedAt: DateTime.utc(2026, 8, 2),
    ),
  );
}

class MockProductsRepository extends Mock implements ProductsRepository {}

void main() {
  testWidgets('shows profile data and real products on the home page', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final repository = MockProductsRepository();
    when(repository.getProducts).thenAnswer(
      (_) async => const [
        ProductModel(id: 1, name: 'Product one', price: 12.5),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith(FakeAuthNotifier.new),
          productsRepositoryProvider.overrideWithValue(repository),
          sharedPreferencesProvider.overrideWithValue(preferences),
        ],
        child: const MaterialApp(home: HomeScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Person'), findsOneWidget);
    expect(find.text('person@example.com'), findsOneWidget);
    expect(find.text('Product one'), findsOneWidget);
  });
}
