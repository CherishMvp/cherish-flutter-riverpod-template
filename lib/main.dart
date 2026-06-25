import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:window_manager/window_manager.dart';
import 'package:cherish_flutter_riverpod_template/app.dart';
import 'package:cherish_flutter_riverpod_template/core/theme/app_theme.dart';
import 'package:cherish_flutter_riverpod_template/core/utils/toast_utils.dart';
import 'package:cherish_flutter_riverpod_template/core/utils/app_logger.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() async {
  // Run the app within a zoned guard to catch unhandled async errors
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    
    if (!kIsWeb && (Platform.isWindows || Platform.isLinux)) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }
    
    // Catch Flutter UI and rendering errors
    FlutterError.onError = (FlutterErrorDetails details) {
      FlutterError.presentError(details);
      AppLogger.e('FlutterError caught!', error: details.exception, stackTrace: details.stack);
    };

    // Catch asynchronous errors (Dart 2.17+)
    PlatformDispatcher.instance.onError = (error, stack) {
      AppLogger.e('PlatformDispatcher caught async error!', error: error, stackTrace: stack);
      return true;
    };

    if (!kIsWeb && (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
      await windowManager.ensureInitialized();
      WindowOptions windowOptions = const WindowOptions(
        minimumSize: Size(400, 600), // 设置桌面端最小尺寸
        size: Size(800, 600), // 初始默认尺寸
        center: true,
        title: 'Cherish Riverpod Template',
      );
      windowManager.waitUntilReadyToShow(windowOptions, () async {
        await windowManager.show();
        await windowManager.focus();
      });
    }

    final sharedPreferences = await SharedPreferences.getInstance();
    
    ToastUtils.init();

    runApp(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(sharedPreferences),
        ],
        child: const CherishApp(),
      ),
    );
  }, (error, stack) {
    AppLogger.e('runZonedGuarded caught error!', error: error, stackTrace: stack);
  });
}
