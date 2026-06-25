import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/application/auth_notifier.dart';
import 'package:cherish_flutter_riverpod_template/core/theme/app_theme.dart';
import 'package:cherish_flutter_riverpod_template/core/utils/toast_utils.dart';
import 'package:cherish_flutter_riverpod_template/core/network/dio_client.dart';
import 'package:cherish_flutter_riverpod_template/core/exceptions/api_exception.dart';
import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';
import 'package:cherish_flutter_riverpod_template/features/miniapp/application/miniapp_manager.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  void _onLogout(WidgetRef ref) async {
    ToastUtils.showLoading('Logging out...');
    await ref.read(authNotifierProvider.notifier).logout();
    ToastUtils.dismiss();
  }

  void _simulateSuccessfulApiCall(WidgetRef ref) async {
    ToastUtils.showLoading('Fetching mock API...');
    try {
      final response = await ref
          .read(dioProvider)
          .get(
            'https://jsonplaceholder.typicode.com/posts/1',
            options: Options(headers: {'requiresAuth': false}),
          );
      ToastUtils.dismiss();
      ToastUtils.showSuccess(
        'Fetched: ${response.data['title'].toString().substring(0, 15)}...',
      );
    } catch (e) {
      ToastUtils.dismiss();
      ToastUtils.showError(e.toString());
    }
  }

  void _simulateFailedApiCall(WidgetRef ref) async {
    ToastUtils.showLoading('Triggering 404 API...');
    try {
      await ref.read(dioProvider).get('/invalid-endpoint-triggering-error');
      ToastUtils.dismiss();
    } on DioException catch (dioErr) {
      ToastUtils.dismiss();
      final apiException = ApiException.fromDioException(dioErr);
      ToastUtils.showError('Mapped API Error: ${apiException.message}');
    } catch (e) {
      ToastUtils.dismiss();
      ToastUtils.showError(e.toString());
    }
  }

  void _installZipApp(WidgetRef ref) async {
    ToastUtils.showLoading('Installing mock zip...');
    try {
      await ref.read(miniAppManagerProvider.notifier).installAppFromAsset('test_app_123', 'assets/mock_miniapp.zip');
      ToastUtils.dismiss();
      ToastUtils.showSuccess('Install Success!');
    } catch (e) {
      ToastUtils.dismiss();
      ToastUtils.showError(e.toString());
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);
    final themeMode = ref.watch(themeModeNotifierProvider);

    final user = authState.valueOrNull?.maybeWhen(
      authenticated: (user) => user,
      orElse: () => null,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cherish Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _onLogout(ref),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.teal,
                        child: Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        user?.username ?? 'Anonymous',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user?.email ?? 'no-email@cherish.com',
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Theme Modes',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(
                    value: ThemeMode.system,
                    icon: Icon(Icons.brightness_auto),
                    label: Text('System'),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    icon: Icon(Icons.light_mode),
                    label: Text('Light'),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    icon: Icon(Icons.dark_mode),
                    label: Text('Dark'),
                  ),
                ],
                selected: {themeMode},
                onSelectionChanged: (newSelection) {
                  ref
                      .read(themeModeNotifierProvider.notifier)
                      .setThemeMode(newSelection.first);
                },
              ),
              const SizedBox(height: 32),
              const Text(
                'Http Client (Dio) Demo',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Simulate Successful API Request'),
                onPressed: () => _simulateSuccessfulApiCall(ref),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                icon: const Icon(Icons.error_outline),
                label: const Text('Simulate 404 API Error Mapping'),
                onPressed: () => _simulateFailedApiCall(ref),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Mini-App Testing',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                icon: const Icon(Icons.download),
                label: const Text('1. Install Zip Offline Package'),
                onPressed: () => _installZipApp(ref),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                icon: const Icon(Icons.apps),
                label: const Text('2. Open Test Mini-App'),
                onPressed: () => context.push('/miniapp/test_app_123'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
