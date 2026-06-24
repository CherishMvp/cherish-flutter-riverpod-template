---
name: testing_and_logging
description: Guidelines for Error Monitoring, Logging, and Automated Testing. Trigger this skill whenever writing new Notifiers, handling exceptions, or debugging issues.
---

# Testing and Logging Rules

This skill provides the mandatory guidelines for writing robust code that can be tested and monitored effectively.

## 1. Logging Paradigm (NO PRINT)

**CRITICAL RULE:** Never use `print()` or `debugPrint()`.

All logging must go through `AppLogger` located in `lib/core/utils/app_logger.dart`.
This ensures logs are properly formatted, leveled, and can be intercepted by crash reporters (e.g., Sentry) in production.

*   `AppLogger.d('message')` - Debug
*   `AppLogger.i('message')` - Info
*   `AppLogger.w('message')` - Warning
*   `AppLogger.e('message', error: e, stackTrace: stack)` - Error (Always pass error and stackTrace if caught!)

## 2. Global Exception Handling

*   We have already set up `runZonedGuarded`, `FlutterError.onError`, and `PlatformDispatcher.instance.onError` in `main.dart`.
*   If your code runs asynchronously and you catch an error that you *cannot* recover from, do NOT swallow it. Either throw it so the global handler catches it, or manually log it with `AppLogger.e`.
*   When using Riverpod's `AsyncValue.guard`, errors are automatically caught and wrapped in `AsyncError`. The UI should display them using `.when(error: (e, s) => ...)`.

## 3. Automated Testing Paradigm

When writing a new Feature, you MUST write tests for the Application layer (Notifiers).

### Rule 3.1: Unit Testing Notifiers
*   Create tests in the `test/features/<feature_name>/application/` directory.
*   Use `ProviderContainer` to read and test providers.

```dart
test('Notifier state transition', () async {
  final container = ProviderContainer(
    overrides: [
      // Override repository with mock
      userRepositoryProvider.overrideWithValue(MockUserRepository()),
    ],
  );
  addTearDown(container.dispose);
  
  final notifier = container.read(myNotifierProvider.notifier);
  // Perform action and assert state
});
```

### Rule 3.2: Mocking Dependencies
*   We use `mocktail` for mocking.
*   Always mock the `Repository` or `Dio` client. Tests should NEVER make real HTTP requests.
*   Create your mock classes at the top of the test file:
```dart
class MockUserRepository extends Mock implements UserRepository {}
```
