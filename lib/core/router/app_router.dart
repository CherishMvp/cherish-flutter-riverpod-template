import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/application/auth_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/bootstrap/presentation/splash_screen.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/presentation/login_screen.dart';
import 'package:cherish_flutter_riverpod_template/features/home/presentation/home_screen.dart';
import 'package:cherish_flutter_riverpod_template/features/miniapp/presentation/miniapp_container_page.dart';
import 'package:cherish_flutter_riverpod_template/features/miniapp/presentation/miniapp_market_page.dart';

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
        path: '/miniapp-market',
        builder: (context, state) => const MiniAppMarketPage(),
      ),
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/miniapp/:appId',
        pageBuilder: (context, state) {
          final appId = state.pathParameters['appId']!;
          return CustomTransitionPage(
            key: state.pageKey,
            child: MiniAppContainerPage(appId: appId),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  const begin = Offset(0.0, 1.0);
                  const end = Offset.zero;
                  const curve = Curves.easeOutQuart;
                  var tween = Tween(
                    begin: begin,
                    end: end,
                  ).chain(CurveTween(curve: curve));
                  return SlideTransition(
                    position: animation.drive(tween),
                    child: child,
                  );
                },
          );
        },
      ),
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
