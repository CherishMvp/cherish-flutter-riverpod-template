# Cherish Flutter Riverpod Template

A robust, production-ready Flutter template implementing a clean, feature-first architecture using the Riverpod + Freezed ecosystem.

> 📖 **快速开发指南**: 请参考 [docs/FAST_DEV_PRACTICES.md](docs/FAST_DEV_PRACTICES.md) 了解新业务开发规范、防跳闪路由、网络与状态管理最佳实践。

## 🚀 Getting Started

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Backend API environments

The app reads `ENV_NAME` and `BASE_URL` through `--dart-define-from-file`.

```bash
flutter run --dart-define-from-file=config/dev.desktop.json -d windows
flutter run --dart-define-from-file=config/dev.android.json -d <android-device>
flutter build windows --dart-define-from-file=config/prod.json
```

Development desktop uses `http://localhost:3010/api/v1`; Android emulator uses
`http://10.0.2.2:3010/api/v1`. `config/dev.json` remains as a desktop-compatible
development alias.

### 3. Code Generation (Crucial Step)
This project relies heavily on code generation for State Management (`Riverpod`) and Immutable Data Models (`Freezed`).

**During Active Development (Auto-Generate on save):**
You **MUST** run the `watch` command in a separate terminal. It will actively watch your files and automatically regenerate the `.g.dart` and `.freezed.dart` files whenever you hit save. This prevents you from having to manually run the build command every time you modify a provider or model.

```bash
dart run build_runner watch --delete-conflicting-outputs
```

*Alternatively, to run it just once (e.g., in a CI/CD pipeline):*
```bash
dart run build_runner build --delete-conflicting-outputs
```

## 🏗 Architecture (Feature-First)

The codebase is organized by business feature rather than technical layers. Every feature resides in `lib/features/<feature_name>/` and follows this structure:
*   `presentation/` - UI Pages and Widgets.
*   `application/` - Riverpod Providers and Notifiers (Business Logic).
*   `domain/` - Freezed Models and Entities.
*   `data/` - Repositories, APIs, and Data Sources.

## 🛠 Tech Stack
*   **State Management:** Riverpod 2.x
*   **Networking:** Dio + Pretty Dio Logger
*   **Routing:** GoRouter
*   **Data Models:** Freezed + JSON Serializable
*   **Storage:** Shared Preferences (Sync) + Flutter Secure Storage (Async/Encrypted)
*   **UI Utils:** Flutter EasyLoading
