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

---

## 5. Networking Paradigm (Dio)

All HTTP requests must go through the centralized `DioClient` and its interceptors.

### Rule 5.1: Dio Provider
Do not instantiate `Dio` directly in repositories. Always inject it via Riverpod:
```dart
final dio = ref.watch(dioProvider);
```

### Rule 5.2: Error Handling
Never expose raw `DioException` to the UI or Application layer. Map them to our custom `ApiException` inside the repository or data layer, then throw or return a Failure object.
```dart
try {
  final response = await dio.get('/api/data');
  return Data.fromJson(response.data);
} on DioException catch (e) {
  throw ApiException.fromDioException(e);
}
```

---

## 6. Routing Paradigm (GoRouter)

We use declarative routing with **GoRouter**.

### Rule 6.1: Router Provider
The router is defined as a Riverpod Provider (`appRouterProvider`). Future routes should be added there.
### Rule 6.2: Navigation
Always prefer `context.go()` or `context.push()` over Navigator 1.0. If you need to access parameters, use `GoRouterState.of(context)`.

---

## 7. Storage Paradigm

We strictly separate secure storage from standard key-value configuration.

*   **SharedPreferences**: Used ONLY for non-sensitive, synchronous app settings (e.g., ThemeMode, FirstLaunch flag).
*   **FlutterSecureStorage**: Used ONLY for highly sensitive, asynchronous data (e.g., JWT Access Tokens, Refresh Tokens, Passwords). Managed via `TokenStorage`.

---

## 8. UI Paradigm (ConsumerWidget)

*   **Avoid StatefulWidget**: Always default to `ConsumerWidget` or `ConsumerStatefulWidget`.
*   **AsyncValue Handling**: When watching an `AsyncNotifier`, strictly use `.when()` or `.maybeWhen()` to handle `data`, `loading`, and `error` states gracefully in the UI.

```dart
final authState = ref.watch(authNotifierProvider);
return authState.when(
  data: (user) => Text(user.name),
  loading: () => CircularProgressIndicator(),
  error: (err, stack) => Text('Error: $err'),
);
```

---

## 9. Code Editing & Tool Replacement Safety

When modifying files using `replace_file_content` or `multi_replace_file_content`, you MUST adhere to the following strict safety guidelines to prevent syntax errors and structural corruption:

### Rule 9.1: Unique and Precise Targeting
`TargetContent` must be entirely unique within the file. Avoid generic snippets like `} catch (e) { ... }` unless accompanied by enough surrounding context (e.g., method signatures or specific comments) to make it unambiguously unique.

### Rule 9.2: Structural Integrity and Brace Balancing
Never truncate or "slice" the closing braces (`}`) of a preceding method when targeting the beginning of a new method. If your target region borders a structural boundary, always include the full boundary (all closing braces) in BOTH the `TargetContent` and `ReplacementContent` to guarantee balanced braces.

### Rule 9.3: Proactive Verification
After performing multi-line replacements—especially those involving structural changes (methods, classes, widgets)—proactively run `flutter analyze` or `dart analyze` in the background to instantly catch any syntax errors or missing braces before concluding your turn.

