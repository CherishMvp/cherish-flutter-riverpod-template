import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/toast_utils.dart';
import '../application/miniapp_manager.dart';

final installingAppProvider = StateProvider<String?>((ref) => null);

class MiniAppMarketPage extends ConsumerWidget {
  const MiniAppMarketPage({super.key});

  void _installZipApp(BuildContext context, WidgetRef ref, String appId) async {
    ref.read(installingAppProvider.notifier).state = appId;
    try {
      String assetPath;
      if (appId == 'test_app_123') {
        assetPath = 'assets/ai_hub.zip';
      } else if (appId == 'lucky_draw_789') {
        assetPath = 'assets/lucky_draw.zip';
      } else if (appId == 'badge_collection_888') {
        assetPath = 'assets/badge_collection.zip';
      } else {
        assetPath = 'assets/mock_miniapp.zip';
      }

      await Future.delayed(const Duration(seconds: 5));

      await ref
          .read(miniAppManagerProvider.notifier)
          .installAppFromAsset(appId, assetPath);
      ref.read(installingAppProvider.notifier).state = null;
    } catch (e) {
      ref.read(installingAppProvider.notifier).state = null;
      ToastUtils.showError(e.toString());
    }
  }

  void _removeApp(WidgetRef ref, String appId) {
    ref.read(miniAppManagerProvider.notifier).removeApp(appId);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final installedApps = ref.watch(miniAppManagerProvider);
    final installingAppId = ref.watch(installingAppProvider);

    // Mock available apps from server
    final availableApps = [
      {
        'id': 'test_app_123',
        'name': 'AI Inspiration Hub',
        'desc': 'Demo AI capabilities and storage.',
      },
      {
        'id': 'game_app_456',
        'name': 'Mini Game Mockup',
        'desc': 'A fast-paced HTML5 mini game.',
      },
      {
        'id': 'lucky_draw_789',
        'name': 'Lucky Draw',
        'desc': 'Spin the wheel and test your luck!',
      },
      {
        'id': 'badge_collection_888',
        'name': 'Badge Collection',
        'desc': 'View your badges with stunning Hero animations.',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Mini-App Market')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: availableApps.length,
        itemBuilder: (context, index) {
          final appInfo = availableApps[index];
          final appId = appInfo['id']!;

          final isInstalled = installedApps.any((app) => app.appId == appId);

          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.extension, size: 30),
              ),
              title: Text(
                appInfo['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(appInfo['desc']!),
              ),
              trailing: isInstalled
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _removeApp(ref, appId),
                        ),
                        ElevatedButton(
                          onPressed: () => context.push('/miniapp/$appId'),
                          child: const Text('Open'),
                        ),
                      ],
                    )
                  : ElevatedButton.icon(
                      icon: installingAppId == appId
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.download),
                      label: Text(
                        installingAppId == appId ? 'Installing...' : 'Install',
                      ),
                      onPressed: installingAppId != null
                          ? null
                          : () => _installZipApp(context, ref, appId),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Theme.of(
                          context,
                        ).colorScheme.onPrimary,
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}
