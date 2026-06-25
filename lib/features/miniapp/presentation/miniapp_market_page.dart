import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/toast_utils.dart';
import '../application/miniapp_manager.dart';

final installingAppProvider = StateProvider<String?>((ref) => null);

class MiniAppMarketPage extends ConsumerWidget {
  const MiniAppMarketPage({super.key});

  void _installZipApp(BuildContext context, WidgetRef ref, String appId, String version) async {
    ref.read(installingAppProvider.notifier).state = appId;
    try {
      String assetPath;
      if (appId == 'test_app_123') {
        assetPath = 'assets/ai_hub.zip';
      } else if (appId == 'lucky_draw_789') {
        assetPath = 'assets/lucky_draw.zip';
      } else if (appId == 'badge_collection_888') {
        if (version == '1.0.2') {
          assetPath = 'assets/badge_collection_1.0.2.zip';
        } else if (version == '1.0.1') {
          assetPath = 'assets/badge_collection_1.0.1.zip';
        } else {
          assetPath = 'assets/badge_collection.zip';
        }
      } else {
        assetPath = 'assets/mock_miniapp.zip';
      }

      await Future.delayed(const Duration(seconds: 2));

      await ref
          .read(miniAppManagerProvider.notifier)
          .installAppFromAsset(appId, assetPath, version: version);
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
        'name': 'AI Agent Hub',
        'desc': 'Explore intelligent agents.',
        'version': '1.0.0',
      },
      {
        'id': 'lucky_draw_789',
        'name': 'Lucky Draw',
        'desc': 'Spin the wheel and test your luck!',
        'version': '1.0.0',
      },
      {
        'id': 'badge_collection_888',
        'name': 'Badge Collection',
        'desc': 'View your badges with stunning Hero animations.',
        'version': '1.0.2', // Mock static latest version
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini-App Market'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: availableApps.length,
        itemBuilder: (context, index) {
          final appInfo = availableApps[index];
          final appId = appInfo['id']!;

          final installedAppList = installedApps.where((app) => app.appId == appId).toList();
          final installedApp = installedAppList.isNotEmpty ? installedAppList.first : null;
          final isInstalled = installedApp != null;
          final isInstalling = installingAppId == appId;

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
                child: Text('${appInfo['desc']!}\nVersion: ${appInfo['version']}'),
              ),
              trailing: isInstalling
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isInstalled && installedApp.activeVersion == appInfo['version']) ...[
                          TextButton(
                            onPressed: () => context.push('/miniapp/$appId'),
                            child: const Text('Open'),
                          ),
                          TextButton(
                            onPressed: () => _removeApp(ref, appId),
                            child: const Text('Remove', style: TextStyle(color: Colors.red)),
                          ),
                        ],
                        if (isInstalled && installedApp.activeVersion != appInfo['version']) ...[
                          ElevatedButton(
                            onPressed: () => _installZipApp(context, ref, appId, appInfo['version']!),
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                            child: Text('Update (${appInfo['version']})'),
                          ),
                        ],
                        if (!isInstalled) ...[
                          ElevatedButton.icon(
                            icon: const Icon(Icons.download),
                            label: const Text('Install'),
                            onPressed: () => _installZipApp(context, ref, appId, appInfo['version']!),
                          ),
                        ],
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}
