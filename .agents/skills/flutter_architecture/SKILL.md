---
name: flutter_architecture
description: Trigger this BEFORE writing any Flutter code. Contains strict rules for Feature-First structure, Riverpod state management, Freezed models, Dio networking, and routing.
---

# Flutter Architecture Rules

**READ THIS ENTIRE DOCUMENT BEFORE WRITING CODE.**
This project uses a strict clean architecture based on Riverpod and Freezed.

## 1. Directory Structure (Feature-First)
All new features must be placed inside `lib/features/<feature_name>/` and contain EXACTLY these folders:
- `domain/`: Freezed entities and models.
- `data/`: Local storage, API fetching logic, and Repositories.
- `application/`: Riverpod Notifiers (Business Logic).
- `presentation/`: UI screens and components.

## 2. Code Generation (CRITICAL)
Whenever you create or edit a `@riverpod` or `@freezed` file, you MUST generate the code.
Run this command in a background task and leave it running during your session:
```bash
dart run build_runner watch --delete-conflicting-outputs
```

## 3. UI and State (Riverpod)
- **NO StatefulWidgets**: Use `ConsumerWidget` and `ref.watch`.
- **NO Hand-written Providers**: Always use `@riverpod` annotations (Riverpod Generator).
- **Notifiers**: Extend `_$MyNotifier` (sync) or `_$MyAsyncNotifier` (async).
- **Async Handling**: Always consume async data in UI using `.when(data: ..., loading: ..., error: ...)`

## 4. Models (Freezed)
- All data models MUST use `@freezed` and `@JsonSerializable`.
- Use `.copyWith()` to update state. NEVER mutate properties directly.

## 5. Networking (Dio)
- Use `ref.watch(dioProvider)` to get the network client.
- Handle exceptions in the `data/` layer and map `DioException` to `ApiException`. UI must never see raw HTTP errors.

## 6. Routing (GoRouter)
- Navigate using `context.go()` or `context.push()`. Do NOT use Navigator 1.0.

## 7. Storage
- Use `SharedPreferences` for simple sync data (Theme).
- Use `FlutterSecureStorage` for sensitive async data (Tokens).
