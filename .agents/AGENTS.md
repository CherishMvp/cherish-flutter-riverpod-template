# Code Generation & Architecture Guidelines

This document outlines the coding standards, patterns, and code generation practices for this project. All future development (and AI assistant interactions) must follow these rules.

---

## 1. Directory Structure (Feature-First)

The project follows a **Feature-First** structure. Each business module resides in `lib/features/<feature_name>/` and contains:
*   `presentation/` - UI pages and widgets.
*   `application/` - Riverpod providers and State Notifiers.
*   `domain/` - Data models (Freezed) and entities.
*   `data/` - API clients, local storage cache, and repository implementations.

---

## 2. Riverpod Generator Guidelines

We use **Riverpod Generator** for all state management. Hand-written providers are forbidden unless absolutely necessary.

### Rule 2.1: Functional Providers (Stateless/Read-only)
Use functional providers for read-only values or simple GET API calls that do not require mutable state.
```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_provider.g.dart';

@riverpod
Future<User> fetchUser(FetchUserRef ref, {required String userId}) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.getUser(userId);
}
```

### Rule 2.2: Class Notifiers (Stateful/Mutable)
Use `Notifier` or `AutoDisposeNotifier` (synchronous) or `AsyncNotifier` / `AutoDisposeAsyncNotifier` (asynchronous) when state needs to be modified by user actions (mutations).
```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_notifier.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  FutureOr<AuthState> build() async {
    // Initialization logic (e.g., check local token)
    return const AuthState.unauthenticated();
  }

  Future<void> login(String username, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final user = await ref.read(authRepositoryProvider).login(username, password);
      return AuthState.authenticated(user);
    });
  }
}
```

### Rule 2.3: Keep Notifier Constructors Parameterless
Never pass arguments to Notifier constructors. Use family parameters on the `build` method instead:
```dart
@riverpod
class ProductDetails extends _$ProductDetails {
  @override
  FutureOr<Product> build(String productId) {
    return ref.read(productRepositoryProvider).getProduct(productId);
  }
}
```

---

## 3. Freezed & JsonSerializable Guidelines

We use **Freezed** for all domain/data models. This guarantees immutability and simplifies serialization.

### Rule 3.1: File Header Imports & Part Files
Every model file must contain:
1. `import 'package:freezed_annotation/freezed_annotation.dart';`
2. `import 'package:flutter/foundation.dart';` (optional, for `@freezed` mixin and diagnostics)
3. `part 'filename.freezed.dart';`
4. `part 'filename.g.dart';` (only if JSON serialization is required)

### Rule 3.2: Model Definition Structure
Use the following exact pattern for defining Freezed models with JSON serialization:
```dart
@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    @JsonKey(name: 'display_name') required String displayName,
    @Default(false) bool isAdmin,
    @Default([]) List<String> roles,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
```

### Rule 3.3: Field Mapping and Snake Case
Modern backends often return `snake_case` JSON keys. In Dart, we use `camelCase`.
*   Use `@JsonKey(name: 'snake_case_key')` to map individual fields.
*   Alternatively, for entire models, you can apply `@JsonSerializable(fieldRename: FieldRename.snake)` above the constructor (or via global configuration).

### Rule 3.4: Immutable State Copies
Always use `.copyWith` to update models in Notifiers to ensure widget rebuilds trigger correctly:
```dart
state = state.copyWith(email: 'newemail@example.com');
```

---

## 4. Code Generation Command

Whenever you modify any `@riverpod` or `@freezed` models, run:
```bash
dart run build_runner build --delete-conflicting-outputs
```
Or for continuous generation during development:
```bash
dart run build_runner watch --delete-conflicting-outputs
```
