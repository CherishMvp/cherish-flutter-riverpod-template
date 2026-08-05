import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:cherish_flutter_riverpod_template/core/utils/app_logger.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/auth_state.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/auth_repository.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/token_storage.dart';
import 'package:cherish_flutter_riverpod_template/core/network/dio_client.dart';

part 'auth_notifier.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  late final TokenStore _tokenStorage;
  late final AuthRepository _repository;

  @override
  FutureOr<AuthState> build() async {
    _tokenStorage = ref.watch(tokenStorageProvider);
    _repository = ref.watch(authRepositoryProvider);
    final token = await _tokenStorage.getAccessToken();

    if (token == null || token.isEmpty) {
      return const AuthState.unauthenticated();
    }

    try {
      final user = await _repository.profile();
      return AuthState.authenticated(user);
    } catch (error, stackTrace) {
      AppLogger.w(
        'Session restore failed',
        error: error,
        stackTrace: stackTrace,
      );
      await _tokenStorage.clearTokens();
      return const AuthState.unauthenticated();
    }
  }

  Future<void> login({required String email, required String password}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final normalizedEmail = email.trim();
      if (normalizedEmail.isEmpty || password.isEmpty) {
        throw const ApiException(
          message: 'Email and password are required.',
          kind: ApiExceptionKind.validation,
        );
      }

      final session = await _repository.login(
        email: normalizedEmail,
        password: password,
      );
      await _tokenStorage.saveTokens(
        accessToken: session.accessToken,
        refreshToken: session.refreshToken,
      );
      try {
        final user = await _repository.profile();
        return AuthState.authenticated(user);
      } catch (_) {
        await _tokenStorage.clearTokens();
        rethrow;
      }
    });
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      try {
        await _repository.logout();
      } catch (error, stackTrace) {
        AppLogger.w(
          'Backend logout failed; clearing local session',
          error: error,
          stackTrace: stackTrace,
        );
      } finally {
        await _tokenStorage.clearTokens();
      }
      return const AuthState.unauthenticated();
    });
  }

  void markUnauthenticated() {
    state = const AsyncData(AuthState.unauthenticated());
  }
}
