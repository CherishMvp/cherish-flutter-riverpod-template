import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/app_logger.dart';
import '../../../core/miniapp/miniapp_js_bridge.dart';
import '../../../core/miniapp/miniapp_local_server.dart';
import '../../../core/network/dio_client.dart';
import '../application/miniapp_manager.dart';
import 'widgets/capsule_button.dart';

class MiniAppContainerPage extends ConsumerStatefulWidget {
  final String appId;

  const MiniAppContainerPage({super.key, required this.appId});

  @override
  ConsumerState<MiniAppContainerPage> createState() => _MiniAppContainerPageState();
}

class _MiniAppContainerPageState extends ConsumerState<MiniAppContainerPage> with WidgetsBindingObserver {
  InAppWebViewController? webViewController;
  late final MiniAppJSBridge _jsBridge;

  @override
  void initState() {
    super.initState();
    AppLogger.i('🚀 [Lifecycle] MiniApp [${widget.appId}] Launching...');
    WidgetsBinding.instance.addObserver(this);
    _jsBridge = MiniAppJSBridge(ref.read(dioProvider));
  }

  @override
  void dispose() {
    AppLogger.i('🛑 [Lifecycle] MiniApp [${widget.appId}] Closed.');
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      AppLogger.d('Host entered background, notifying JS');
      webViewController?.evaluateJavascript(source: "window.dispatchEvent(new Event('appEnterBackground'));");
    } else if (state == AppLifecycleState.resumed) {
      AppLogger.d('Host entered foreground, notifying JS');
      webViewController?.evaluateJavascript(source: "window.dispatchEvent(new Event('appEnterForeground'));");
    }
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
              url: WebUri('http://127.0.0.1:${MiniAppLocalServer.instance.port}/miniapps/${widget.appId}/${currentApp.version}/index.html'),
            ),
            initialSettings: InAppWebViewSettings(
              javaScriptEnabled: true,
              transparentBackground: true,
              allowFileAccessFromFileURLs: true,
              allowUniversalAccessFromFileURLs: true,
            ),
            onWebViewCreated: (controller) {
              webViewController = controller;
              controller.addJavaScriptHandler(
                handlerName: 'JSBridge',
                callback: (args) async {
                  AppLogger.d('addJavaScriptHandler triggered with args: $args');
                  try {
                    final message = args[0] as String;
                    return await _jsBridge.handleMessage(message);
                  } catch (e, stack) {
                    AppLogger.e('Error in addJavaScriptHandler callback', error: e, stackTrace: stack);
                    return '{"success":false,"data":"Dart Handler Error: $e"}';
                  }
                },
              );
            },
            onConsoleMessage: (controller, consoleMessage) {
              AppLogger.d('JS Console: ${consoleMessage.message}');
            },
          ),
          
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            right: 15,
            child: CapsuleButton(
              onMoreTap: () {
                AppLogger.d('More tapped');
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
