import 'dart:collection';
import 'package:flutter/foundation.dart';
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
  PullToRefreshController? pullToRefreshController;
  String? dynamicTitle;

  @override
  void initState() {
    super.initState();
    AppLogger.i('🚀 [Lifecycle] MiniApp [${widget.appId}] Launching...');
    WidgetsBinding.instance.addObserver(this);
    _jsBridge = MiniAppJSBridge(ref.read(dioProvider), onSetTitle: (title) {
      if (mounted) {
        setState(() {
          dynamicTitle = title;
        });
      }
    });

    // PullToRefresh is only supported on mobile platforms
    if (!kIsWeb && (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS)) {
      pullToRefreshController = PullToRefreshController(
        settings: PullToRefreshSettings(color: Colors.blue),
        onRefresh: () async {
          webViewController?.reload();
        },
      );
    }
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

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final indexUrl = 'http://127.0.0.1:${MiniAppLocalServer.instance.port}/miniapps/${widget.appId}/${currentApp.activeVersion}/index.html?t=$timestamp';

    return Scaffold(
      appBar: AppBar(
        title: Text(dynamicTitle ?? currentApp.name),
        actions: [
          CapsuleButton(
            appInfo: currentApp,
            webViewController: webViewController,
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Stack(
        children: [
          InAppWebView(
            pullToRefreshController: pullToRefreshController,
            initialUrlRequest: URLRequest(
              url: WebUri(indexUrl),
            ),
            initialSettings: InAppWebViewSettings(
              javaScriptEnabled: true,
              transparentBackground: true,
              allowFileAccessFromFileURLs: true,
              allowUniversalAccessFromFileURLs: true,
              overScrollMode: OverScrollMode.ALWAYS,
            ),
            initialUserScripts: UnmodifiableListView<UserScript>([
              UserScript(
                source: "document.body.style.minHeight = '101vh';",
                injectionTime: UserScriptInjectionTime.AT_DOCUMENT_END,
              )
            ]),
            onWebViewCreated: (controller) {
              setState(() {
                webViewController = controller;
              });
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
            onLoadStop: (controller, url) async {
              pullToRefreshController?.endRefreshing();
            },
            onConsoleMessage: (controller, consoleMessage) {
              AppLogger.d('JS Console: ${consoleMessage.message}');
            },
          ),
        ],
      ),
    );
  }
}
