import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cherish_flutter_riverpod_template/app.dart';
import 'package:cherish_flutter_riverpod_template/core/theme/app_theme.dart';
import 'package:cherish_flutter_riverpod_template/core/utils/toast_utils.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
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
}
