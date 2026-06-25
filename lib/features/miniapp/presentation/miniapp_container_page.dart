import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/miniapp/miniapp_js_bridge.dart';
import '../application/miniapp_manager.dart';
import 'widgets/capsule_button.dart';

class MiniAppContainerPage extends ConsumerStatefulWidget {
  final String appId;

  const MiniAppContainerPage({super.key, required this.appId});

  @override
  ConsumerState<MiniAppContainerPage> createState() => _MiniAppContainerPageState();
}

class _MiniAppContainerPageState extends ConsumerState<MiniAppContainerPage> {
  InAppWebViewController? webViewController;
  final MiniAppJSBridge _jsBridge = MiniAppJSBridge();

  String _getMimeType(String filePath) {
    if (filePath.endsWith('.html')) return 'text/html';
    if (filePath.endsWith('.js')) return 'application/javascript';
    if (filePath.endsWith('.css')) return 'text/css';
    if (filePath.endsWith('.png')) return 'image/png';
    if (filePath.endsWith('.jpg') || filePath.endsWith('.jpeg')) return 'image/jpeg';
    if (filePath.endsWith('.json')) return 'application/json';
    return 'text/plain';
  }

  @override
  Widget build(BuildContext context) {
    final miniApps = ref.watch(miniAppManagerProvider);
    final currentApp = miniApps.where((app) => app.appId == widget.appId).firstOrNull;

    if (currentApp == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Mini-App not found or not installed'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('Back'),
              )
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          InAppWebView(
            initialUrlRequest: URLRequest(
              url: WebUri('miniapp://${widget.appId}/index.html'),
            ),
            initialSettings: InAppWebViewSettings(
              javaScriptEnabled: true,
              transparentBackground: true,
              resourceCustomSchemes: ['miniapp'],
              allowFileAccessFromFileURLs: true,
              allowUniversalAccessFromFileURLs: true,
            ),
            onWebViewCreated: (controller) {
              webViewController = controller;
              
              controller.addJavaScriptHandler(
                handlerName: 'JSBridgeChannel',
                callback: (args) async {
                  if (args.isNotEmpty) {
                    final message = args[0].toString();
                    return await _jsBridge.handleMessage(message);
                  }
                  return null;
                },
              );
            },
            onLoadResourceWithCustomScheme: (controller, request) async {
              debugPrint('Intercepted Scheme Request: ${request.url}');
              
              if (request.url.scheme == 'miniapp') {
                final path = request.url.path;
                final localFilePath = '${currentApp.localPath}$path';
                
                final file = File(localFilePath);
                if (await file.exists()) {
                  final data = await file.readAsBytes();
                  final mimeType = _getMimeType(localFilePath);
                  
                  return CustomSchemeResponse(
                    data: data,
                    contentType: mimeType,
                    contentEncoding: 'utf-8',
                  );
                } else {
                  debugPrint('Local file not found: $localFilePath');
                  return CustomSchemeResponse(
                    data: Uint8List.fromList('404 Not Found'.codeUnits),
                    contentType: 'text/plain',
                    contentEncoding: 'utf-8',
                  );
                }
              }
              return null;
            },
            onConsoleMessage: (controller, consoleMessage) {
              debugPrint('JS Console: ${consoleMessage.message}');
            },
          ),
          
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            right: 15,
            child: CapsuleButton(
              onMoreTap: () {
                debugPrint('More tapped');
              },
              onCloseTap: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go('/');
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
