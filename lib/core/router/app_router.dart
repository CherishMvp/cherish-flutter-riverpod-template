import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/application/auth_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/bootstrap/presentation/splash_screen.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/presentation/login_screen.dart';
import 'package:cherish_flutter_riverpod_template/features/home/presentation/home_screen.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/presentation/payment_orders_screen.dart';

part 'app_router.g.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen(
      authNotifierProvider,
      (_, __) => notifyListeners(),
    );
  }
}

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  final notifier = RouterNotifier(ref);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/splash',
    refreshListenable: notifier,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/payments',
        builder: (context, state) => const PaymentOrdersScreen(),
      ),
    ],
    redirect: (context, state) {
      final authStateAsync = ref.read(authNotifierProvider);
      final isLoggingIn = state.matchedLocation == '/login';
      final isSplash = state.matchedLocation == '/splash';

      if (authStateAsync.isLoading) {
        if (isLoggingIn) {
          return null;
        }
        return '/splash';
      }

      if (authStateAsync.hasError) {
        if (isLoggingIn) {
          return null;
        }
        return '/login';
      }

      final authState = authStateAsync.value;
      if (authState == null) {
        if (isLoggingIn) {
          return null;
        }
        return '/splash';
      }

      return authState.when(
        initial: () => isLoggingIn ? null : '/splash',
        authenticated: (user) {
          if (isLoggingIn || isSplash) {
            return '/home';
          }
          return null;
        },
        unauthenticated: () {
          if (!isLoggingIn) {
            return '/login';
          }
          return null;
        },
      );
    },
  );
}
