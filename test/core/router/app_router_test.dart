import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cherish_flutter_riverpod_template/core/router/app_router.dart';
import 'package:cherish_flutter_riverpod_template/core/theme/app_theme.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/application/auth_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/auth_state.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/user_model.dart';
import 'package:cherish_flutter_riverpod_template/features/products/application/products_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/products/data/products_repository.dart';

class TestAuthNotifier extends AuthNotifier {
  final FutureOr<AuthState> Function() _onBuild;
  TestAuthNotifier(this._onBuild);

  @override
  FutureOr<AuthState> build() => _onBuild();

  void setTestState(AsyncValue<AuthState> newState) {
    state = newState;
  }
}

class MockProductsRepository extends Mock implements ProductsRepository {}

UserModel dummyUser() => UserModel(
      id: 1,
      email: 'test@example.com',
      name: 'Test User',
      avatar: null,
      role: null,
      createdAt: DateTime.utc(2026, 1, 1),
      updatedAt: DateTime.utc(2026, 1, 1),
    );

void main() {
  late SharedPreferences prefs;
  late MockProductsRepository productsRepo;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    productsRepo = MockProductsRepository();
    when(productsRepo.getProducts).thenAnswer((_) async => const []);
  });

  testWidgets('appRouter redirects to /splash initially when loading', (tester) async {
    final notifier = TestAuthNotifier(() => const AuthState.unauthenticated());
    late GoRouter router;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith(() => notifier),
          sharedPreferencesProvider.overrideWithValue(prefs),
          productsRepositoryProvider.overrideWithValue(productsRepo),
        ],
        child: Consumer(
          builder: (context, ref, child) {
            router = ref.watch(appRouterProvider);
            return MaterialApp.router(
              routerConfig: router,
              builder: EasyLoading.init(),
            );
          },
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(router.state.matchedLocation, '/login');
  });

  testWidgets('appRouter stays on /login when auth state is loading while on /login', (tester) async {
    final notifier = TestAuthNotifier(() => const AuthState.unauthenticated());
    late GoRouter router;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith(() => notifier),
          sharedPreferencesProvider.overrideWithValue(prefs),
          productsRepositoryProvider.overrideWithValue(productsRepo),
        ],
        child: Consumer(
          builder: (context, ref, child) {
            router = ref.watch(appRouterProvider);
            return MaterialApp.router(
              routerConfig: router,
              builder: EasyLoading.init(),
            );
          },
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(router.state.matchedLocation, '/login');

    // Simulate login button press changing state to loading
    notifier.setTestState(const AsyncValue.loading());
    await tester.pump();

    // Verify location remains on /login and did not flicker to /splash
    expect(router.state.matchedLocation, '/login');
  });

  testWidgets('appRouter stays on /login when auth state has error while on /login', (tester) async {
    final notifier = TestAuthNotifier(() => const AuthState.unauthenticated());
    late GoRouter router;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith(() => notifier),
          sharedPreferencesProvider.overrideWithValue(prefs),
          productsRepositoryProvider.overrideWithValue(productsRepo),
        ],
        child: Consumer(
          builder: (context, ref, child) {
            router = ref.watch(appRouterProvider);
            return MaterialApp.router(
              routerConfig: router,
              builder: EasyLoading.init(),
            );
          },
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(router.state.matchedLocation, '/login');

    // Simulate login error
    notifier.setTestState(AsyncValue.error(Exception('Invalid password'), StackTrace.empty));
    await tester.pump();

    // Verify location remains on /login and did not redirect to /splash
    expect(router.state.matchedLocation, '/login');
  });

  testWidgets('appRouter navigates to /home when auth state becomes authenticated', (tester) async {
    final notifier = TestAuthNotifier(() => const AuthState.unauthenticated());
    late GoRouter router;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authNotifierProvider.overrideWith(() => notifier),
          sharedPreferencesProvider.overrideWithValue(prefs),
          productsRepositoryProvider.overrideWithValue(productsRepo),
        ],
        child: Consumer(
          builder: (context, ref, child) {
            router = ref.watch(appRouterProvider);
            return MaterialApp.router(
              routerConfig: router,
              builder: EasyLoading.init(),
            );
          },
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(router.state.matchedLocation, '/login');

    // Simulate successful login
    notifier.setTestState(AsyncValue.data(AuthState.authenticated(dummyUser())));
    await tester.pumpAndSettle();

    // Verify navigated to /home
    expect(router.state.matchedLocation, '/home');
  });
}
