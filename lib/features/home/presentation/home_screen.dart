import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cherish_flutter_riverpod_template/core/theme/app_theme.dart';
import 'package:cherish_flutter_riverpod_template/core/utils/toast_utils.dart';
import 'package:cherish_flutter_riverpod_template/features/auth/application/auth_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/products/application/products_notifier.dart';
import 'package:cherish_flutter_riverpod_template/features/products/presentation/products_section.dart';
import 'package:cherish_flutter_riverpod_template/core/config/env_config.dart';
import 'package:cherish_flutter_riverpod_template/features/payment/presentation/mock_payment_section.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _onLogout(WidgetRef ref) async {
    ToastUtils.showLoading('Logging out...');
    await ref.read(authNotifierProvider.notifier).logout();
    ToastUtils.dismiss();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);
    final themeMode = ref.watch(themeModeNotifierProvider);
    final user = authState.valueOrNull?.maybeWhen(
      authenticated: (value) => value,
      orElse: () => null,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cherish Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () => _onLogout(ref),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(productsNotifierProvider.notifier).refresh(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: user?.avatar?.isNotEmpty == true
                            ? NetworkImage(user!.avatar!)
                            : null,
                        backgroundColor: Colors.teal,
                        child: user?.avatar?.isNotEmpty == true
                            ? null
                            : const Icon(
                                Icons.person,
                                size: 50,
                                color: Colors.white,
                              ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        user?.name ?? user?.email ?? 'Authenticated user',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user?.email ?? 'No email returned',
                        style: const TextStyle(color: Colors.grey),
                      ),
                      if (user?.role?.name != null) ...[
                        const SizedBox(height: 4),
                        Text('Role: ${user!.role!.name}'),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Products',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              if (!EnvConfig.isDev) const ProductsSection(),
              if (EnvConfig.isDev) ...[
                const SizedBox(height: 24),
                const MockPaymentSection(),
              ],
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: () => context.push('/payments'),
                icon: const Icon(Icons.receipt_long),
                label: const Text('View payment orders'),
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
            ],
          ),
        ),
      ),
    );
  }
}
