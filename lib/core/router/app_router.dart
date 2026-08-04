import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/application/auth_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/bootstrap/presentation/splash_screen.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/presentation/login_screen.dart';
import 'package:cherish_flutter_riverpod_template/features/home/presentation/home_screen.dart';

part 'app_router.g.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  final authStateAsync = ref.watch(authNotifierProvider);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/splash',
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
    ],
    redirect: (context, state) {
      if (authStateAsync.isLoading) {
        return '/splash';
      }

      final authState = authStateAsync.value;
      final isLoggingIn = state.matchedLocation == '/login';
      final isSplash = state.matchedLocation == '/splash';

      if (authState == null) {
        return '/splash';
      }

      return authState.when(
        initial: () => '/splash',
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
