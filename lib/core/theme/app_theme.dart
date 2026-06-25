import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'app_theme.g.dart';

@riverpod
class ThemeModeNotifier extends _$ThemeModeNotifier {
  static const _themeKey = 'theme_mode';
  late final SharedPreferences _prefs;

  @override
  ThemeMode build() {
    _prefs = ref.watch(sharedPreferencesProvider);
    final themeValue = _prefs.getString(_themeKey);
    if (themeValue == 'light') return ThemeMode.light;
    if (themeValue == 'dark') return ThemeMode.dark;
    return ThemeMode.system;
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await _prefs.setString(_themeKey, mode.name);
  }
}

@riverpod
SharedPreferences sharedPreferences(SharedPreferencesRef ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in main.dart',
  );
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      // 抹平跨端UI差异的核心全局配置
      visualDensity: VisualDensity.standard,
      typography: Typography.material2021(platform: _getAdaptivePlatform()),
      platform: _getAdaptivePlatform(), // 移动端保持原生，桌面/Web端伪装成Android
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.teal,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      // 抹平跨端UI差异的核心全局配置
      visualDensity: VisualDensity.standard,
      typography: Typography.material2021(platform: _getAdaptivePlatform()),
      platform: _getAdaptivePlatform(), // 移动端保持原生，桌面/Web端伪装成Android
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.teal,
        brightness: Brightness.dark,
      ),
      appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
    );
  }

  static TargetPlatform _getAdaptivePlatform() {
    if (kIsWeb) return TargetPlatform.android;
    switch (defaultTargetPlatform) {
      case TargetPlatform.iOS:
      case TargetPlatform.android:
        return defaultTargetPlatform; // 手机端保持原生行为
      default:
        return TargetPlatform.android; // Windows/Mac等桌面端伪装成 Android
    }
  }
}
