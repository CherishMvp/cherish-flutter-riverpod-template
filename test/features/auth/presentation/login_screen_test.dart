import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/application/auth_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/auth_state.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/presentation/login_screen.dart';

class FakeAuthNotifier extends AuthNotifier {
  @override
  FutureOr<AuthState> build() async => const AuthState.unauthenticated();
}

void main() {
  testWidgets('shows email/password login controls', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [authNotifierProvider.overrideWith(FakeAuthNotifier.new)],
        child: const MaterialApp(home: LoginScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
  });
}
