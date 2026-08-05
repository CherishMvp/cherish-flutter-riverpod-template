# Cherish Flutter 快速开发最佳实践指南

本指南基于 Cherish Flutter 模板的最新前端架构与实践沉淀，为团队后续开展新业务、构建 Mini-App 及维护现有功能提供标准化范式与最佳实践。

---

## 1. 核心架构与目录规范 (Feature-First)

采用 **按业务功能划分 (Feature-First)** 的目录结构。所有新业务模块均应存放在 `lib/features/<feature_name>/` 下，严禁将业务代码直接堆叠在全局目录。

```text
lib/features/<feature_name>/
├── domain/         # 数据模型与实体定义 (Freezed Models)
├── data/           # Repository 实现、API 请求与本地缓存
├── application/    # Riverpod 业务逻辑与状态管理 (Notifiers)
└── presentation/   # 页面 (Screens) 与 UI 组件 (Widgets)
```

跨模块通用的基础设施存放在 `lib/core/`：
- `core/network/`：集中式 `DioClient` 与拦截器
- `core/router/`：基于 GoRouter 的声明式路由
- `core/storage/`：`TokenStore` 与 `SharedPreferences`
- `core/exceptions/`：统一 `ApiException` 模型
- `core/utils/`：`AppLogger` 与 `ToastUtils`

---

## 2. 状态管理最佳实践 (Riverpod Generator)

本项目全面采用 **Riverpod Generator** (`@riverpod`)，禁止手写传统 Provider。

### 2.1 模式选择：Functional vs Class Notifier
- **Functional Provider (只读/无状态)**：用于单次 GET 数据获取或只读计算。
  ```dart
  @riverpod
  Future<Product> fetchProductDetails(FetchProductDetailsRef ref, {required String id}) async {
    final repository = ref.watch(productsRepositoryProvider);
    return repository.getProduct(id);
  }
  ```
- **Class Notifier (有状态/可变操作)**：用于需要响应用户交互、修改状态的场景（如登录、表单提交、购物车操作）。
  ```dart
  @riverpod
  class CartNotifier extends _$CartNotifier {
    @override
    FutureOr<List<CartItem>> build() async {
      return ref.read(cartRepositoryProvider).getCartItems();
    }

    Future<void> addItem(String productId) async {
      state = const AsyncValue.loading();
      state = await AsyncValue.guard(() async {
        await ref.read(cartRepositoryProvider).addToCart(productId);
        return ref.read(cartRepositoryProvider).getCartItems();
      });
    }
  }
  ```

### 2.2 规则与踩坑避坑
1. **构造函数保持零参数**：Notifier 构造函数严禁声明参数，如需参数统一声明在 `build()` 方法中（自动生成 Family Provider）。
2. **状态防闪烁规范**：对于有异步提交的页面（如登录页），`Notifier` 状态发生 `AsyncLoading` 或 `AsyncError` 时，路由侧需协同拦截，避免触发多重页面重定向（见第 4 节）。
3. **UI 消费**：优先继承 `ConsumerWidget` 或 `ConsumerStatefulWidget`。页面统一使用 `.when()` 或 `.maybeWhen()` 优雅渲染 `data` / `loading` / `error` 状态。

---

## 3. 数据模型规范 (Freezed & JsonSerializable)

所有 Entity / DTO 模型统一使用 **Freezed** 结合 `json_annotation` 构建不可变对象。

```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required int id,
    required String email,
    @JsonKey(name: 'display_name') String? displayName,
    @Default(false) bool isAdmin,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
```

### 最佳实践要点：
- **snake_case 映射**：后端 JSON 普遍使用 `snake_case`，Dart 保持 `camelCase`，单个字段使用 `@JsonKey(name: 'snake_case_key')` 映射。
- **状态更新**：在 Notifier 中修改模型状态时，**必须**使用 `.copyWith(...)` 创建新实例，以触发 Riverpod 的 UI 重新渲染。

---

## 4. 路由与防跳闪处理 (GoRouter + RouterNotifier)

项目路由统一定义于 `lib/core/router/app_router.dart`。

### 4.1 保持 GoRouter 实例稳定
避免直接在 `appRouter` 内部使用 `ref.watch(authNotifierProvider)` 导致整个 `GoRouter` 实例在状态变化时被销毁重建（重置路由栈至 `/splash`）。正确范式是引入 `RouterNotifier` 并使用 `refreshListenable`：

```dart
class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen(
      authNotifierProvider,
      (_, __) => notifyListeners(),
    );
  }
}

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  final notifier = RouterNotifier(ref);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/splash',
    refreshListenable: notifier,
    routes: [...],
    redirect: (context, state) {
      final authStateAsync = ref.read(authNotifierProvider);
      final isLoggingIn = state.matchedLocation == '/login';
      final isSplash = state.matchedLocation == '/splash';

      // 1. 在登录页发起的异步请求，加载中时不跳转 /splash，保持原位展示 Loading 按钮
      if (authStateAsync.isLoading) {
        if (isLoggingIn) return null;
        return '/splash';
      }

      // 2. 在登录页发起的请求报错时，保持在登录页展示错误 Toast
      if (authStateAsync.hasError) {
        if (isLoggingIn) return null;
        return '/login';
      }

      final authState = authStateAsync.value;
      if (authState == null) {
        if (isLoggingIn) return null;
        return '/splash';
      }

      return authState.when(
        initial: () => isLoggingIn ? null : '/splash',
        authenticated: (user) {
          if (isLoggingIn || isSplash) return '/home';
          return null;
        },
        unauthenticated: () {
          if (!isLoggingIn) return '/login';
          return null;
        },
      );
    },
  );
}
```

---

## 5. 网络请求与异常映射 (Dio + ApiException)

网络层通过 `dioProvider` 提供统一配置的 `DioClient`。

### 核心规则：
1. **禁止直接创建 Dio 实例**：必须通过 `ref.watch(dioProvider)` 获取。
2. **严禁将 raw `DioException` 抛至 UI 层**：所有仓库层 (`Repository`) 必须在捕获 `DioException` 后映射为 `ApiException`。
   ```dart
   try {
     final response = await _dio.get('/profile');
     return UserModel.fromJson(response.data);
   } on DioException catch (e) {
     throw ApiException.fromDioException(e);
   }
   ```
3. **UI 异常拦截展示**：在页面中使用 `ref.listen` 或 `userFacingErrorMessage(error)` 提取安全的用户友好提示文本。

---

## 6. 本地存储分离原则 (Storage)

严格区分同步设置与敏感凭据：

| 存储类型 | 方案 | 适用场景 | 管理类 |
| :--- | :--- | :--- | :--- |
| **同步非敏感数据** | `SharedPreferences` | ThemeMode、语言偏好、首次引导标志 | `sharedPreferencesProvider` |
| **异步安全数据** | `FlutterSecureStorage` | JWT Access Token、Refresh Token、密钥 | `tokenStorageProvider` (`TokenStore`) |

---

## 7. 日志与测试规范 (Logging & Testing)

### 7.1 日志打印
统一使用 `AppLogger` 格式化打印：
- `AppLogger.d()`: 开发调试日志
- `AppLogger.i()`: 普通业务信息
- `AppLogger.w()`: 警告信息（如 Token 自动刷新失败）
- `AppLogger.e()`: 严重异常（附带 `error` 与 `stackTrace`）

### 7.2 单元与 Widget 测试
- **Provider 覆盖**：测试中一律通过 `ProviderScope(overrides: [...])` 提供 Mock 实现。
- **EasyLoading 兼容**：若被测试的 Widget 或 Notifier 包含 Toast / `EasyLoading` 交互，测试的 `MaterialApp.router` 必须包含 `builder: EasyLoading.init()`。
  ```dart
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authNotifierProvider.overrideWith(() => mockAuthNotifier),
        sharedPreferencesProvider.overrideWithValue(mockPrefs),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        builder: EasyLoading.init(),
      ),
    ),
  );
  ```

---

## 8. 日常高效开发工作流 (Quick Workflow)

### Step 1: 开启代码自动监听生成 (后台常驻)
在终端中启动代码监听，保存文件时会自动更新 `.freezed.dart` 与 `.g.dart`：
```bash
dart run build_runner watch --delete-conflicting-outputs
```

### Step 2: 启动应用 (指定环境配置)
```bash
# Windows Desktop 开发调试
flutter run --dart-define-from-file=config/dev.desktop.json -d windows

# Android 模拟器调试
flutter run --dart-define-from-file=config/dev.android.json -d android
```

### Step 3: 代码提交前校验
在提交 Git 代码前，运行静态分析与单元测试，确保无潜在类型错误或语法回归：
```bash
flutter analyze
flutter test
```
