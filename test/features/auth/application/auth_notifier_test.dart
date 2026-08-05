import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cherish_flutter_riverpod_template/core/network/dio_client.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/application/auth_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/auth_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/token_storage.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/auth_session.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/auth_state.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/user_model.dart';

class MockTokenStore extends Mock implements TokenStore {}

class MockAuthRepository extends Mock implements AuthRepository {}

UserModel user() => UserModel(
  id: 5,
  email: 'person@example.com',
  name: 'Person',
  avatar: null,
  role: null,
  createdAt: DateTime.utc(2026, 8, 1),
  updatedAt: DateTime.utc(2026, 8, 2),
);

void main() {
  late MockTokenStore store;
  late MockAuthRepository repository;

  setUp(() {
    store = MockTokenStore();
    repository = MockAuthRepository();
  });

  ProviderContainer createContainer() {
    return ProviderContainer(
      overrides: [
        tokenStorageProvider.overrideWithValue(store),
        authRepositoryProvider.overrideWithValue(repository),
      ],
    );
  }

  test('restores profile when an access token exists', () async {
    when(store.getAccessToken).thenAnswer((_) async => 'access');
    when(repository.profile).thenAnswer((_) async => user());
    final container = createContainer();
    addTearDown(container.dispose);

    final state = await container.read(authNotifierProvider.future);

    expect(state, AuthState.authenticated(user()));
    verify(repository.profile).called(1);
  });

  test('login saves both tokens and then loads profile', () async {
    when(store.getAccessToken).thenAnswer((_) async => null);
    when(
      () =>
          repository.login(email: 'person@example.com', password: 'secret123'),
    ).thenAnswer(
      (_) async => AuthSession(
        accessToken: 'access',
        refreshToken: 'refresh',
        user: user(),
      ),
    );
    when(repository.profile).thenAnswer((_) async => user());
    when(
      () => store.saveTokens(accessToken: 'access', refreshToken: 'refresh'),
    ).thenAnswer((_) async {});
    final container = createContainer();
    addTearDown(container.dispose);

    await container.read(authNotifierProvider.future);
    await container
        .read(authNotifierProvider.notifier)
        .login(email: 'person@example.com', password: 'secret123');

    expect(
      container.read(authNotifierProvider).value,
      AuthState.authenticated(user()),
    );
    verify(
      () => store.saveTokens(accessToken: 'access', refreshToken: 'refresh'),
    ).called(1);
    verify(repository.profile).called(1);
  });

  test('logout clears local tokens even when the backend call fails', () async {
    when(store.getAccessToken).thenAnswer((_) async => 'access');
    when(repository.profile).thenAnswer((_) async => user());
    when(repository.logout).thenThrow(Exception('offline'));
    when(store.clearTokens).thenAnswer((_) async {});
    final container = createContainer();
    addTearDown(container.dispose);

    await container.read(authNotifierProvider.future);
    await container.read(authNotifierProvider.notifier).logout();

    expect(
      container.read(authNotifierProvider).value,
      const AuthState.unauthenticated(),
    );
    verify(store.clearTokens).called(1);
  });
}
