import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/auth_state.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/domain/user_model.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/data/token_storage.dart';
import 'package:cherish_flutter_riverpod_template/core/network/dio_client.dart';

part 'auth_notifier.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  late final TokenStorage _tokenStorage;

  @override
  FutureOr<AuthState> build() async {
    _tokenStorage = ref.watch(tokenStorageProvider);
    final token = await _tokenStorage.getAccessToken();

    if (token == null || token.isEmpty) {
      return const AuthState.unauthenticated();
    }

    try {
      // In a real application, fetch user profile:
      // final response = await ref.read(dioProvider).get('/auth/profile');
      // final user = UserModel.fromJson(response.data['data']);
      
      // Simulated network call
      await Future.delayed(const Duration(milliseconds: 500));
      
      const mockUser = UserModel(
        id: '1',
        username: 'Cherish Developer',
        email: 'dev@cherish.com',
      );
      return const AuthState.authenticated(mockUser);
    } catch (e) {
      await _tokenStorage.clearTokens();
      return const AuthState.unauthenticated();
    }
  }

  Future<void> login(String username, String password) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      if (username.trim().isEmpty || password.trim().isEmpty) {
        throw Exception('Username and password cannot be empty');
      }

      // Simulated network login
      await Future.delayed(const Duration(seconds: 1));

      // Mock save tokens
      await _tokenStorage.saveTokens(
        accessToken: 'mock_jwt_access_token',
        refreshToken: 'mock_jwt_refresh_token',
      );

      final user = UserModel(
        id: '1',
        username: username,
        email: '${username.toLowerCase()}@cherish.com',
      );

      return AuthState.authenticated(user);
    });
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _tokenStorage.clearTokens();
      return const AuthState.unauthenticated();
    });
  }
}
