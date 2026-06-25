import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:go_router/go_router.dart';
import '../../domain/miniapp_entity.dart';

class CapsuleButton extends StatelessWidget {
  final MiniAppEntity? appInfo;
  final InAppWebViewController? webViewController;

  const CapsuleButton({
    super.key,
    this.appInfo,
    this.webViewController,
  });

  void _showMoreMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.refresh),
                title: const Text('Refresh'),
                onTap: () {
                  context.pop();
                  webViewController?.reload();
                },
              ),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('About'),
                onTap: () {
                  context.pop();
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(appInfo?.name ?? 'Unknown App'),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Version: ${appInfo?.activeVersion ?? "1.0.0"}'),
                          Text('App ID: ${appInfo?.appId ?? "unknown"}'),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => context.pop(),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.2),
          width: 0.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () => _showMoreMenu(context),
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Icon(Icons.more_horiz, size: 20, color: Colors.black87),
            ),
          ),
          Container(width: 0.5, height: 18, color: Colors.black.withValues(alpha: 0.2)),
          InkWell(
            onTap: () => context.pop(),
            borderRadius: const BorderRadius.horizontal(right: Radius.circular(16)),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Icon(Icons.close, size: 20, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
