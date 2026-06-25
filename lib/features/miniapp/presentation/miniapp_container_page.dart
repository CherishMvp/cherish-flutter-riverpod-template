import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:go_router/go_router.dart';
import '../../../core/miniapp/miniapp_js_bridge.dart';
import 'widgets/capsule_button.dart';

class MiniAppContainerPage extends StatefulWidget {
  final String appId;

  const MiniAppContainerPage({super.key, required this.appId});

  @override
  State<MiniAppContainerPage> createState() => _MiniAppContainerPageState();
}

class _MiniAppContainerPageState extends State<MiniAppContainerPage> {
  InAppWebViewController? webViewController;
  final MiniAppJSBridge _jsBridge = MiniAppJSBridge();

  @override
  Widget build(BuildContext context) {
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
                final String mockHtml = '''
                  <!DOCTYPE html>
                  <html lang="en">
                  <head>
                      <meta charset="UTF-8">
                      <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
                      <title>MiniApp Test</title>
                      <style>
                          body { font-family: sans-serif; display: flex; flex-direction: column; align-items: center; justify-content: center; height: 100vh; margin: 0; background-color: #f0f0f0; }
                          h1 { color: #333; }
                          button { padding: 10px 20px; font-size: 16px; margin-top: 20px; border-radius: 8px; border: none; background-color: #007bff; color: white; }
                      </style>
                  </head>
                  <body>
                      <h1>Hello MiniApp ${widget.appId}</h1>
                      <button id="pingBtn">Send Ping to Flutter</button>

                      <script>
                          document.getElementById('pingBtn').addEventListener('click', () => {
                              const message = JSON.stringify({
                                  method: 'ping',
                                  params: { text: 'Hello from H5!' },
                                  callbackId: 'cb_' + Date.now()
                              });
                              
                              if (window.flutter_inappwebview && window.flutter_inappwebview.callHandler) {
                                  window.flutter_inappwebview.callHandler('JSBridgeChannel', message).then(function(result) {
                                      console.log("Response from Flutter: " + JSON.stringify(result));
                                      alert("Response: " + JSON.stringify(result));
                                  });
                              } else {
                                  console.error("Flutter InAppWebView channel not found");
                              }
                          });
                      </script>
                  </body>
                  </html>
                ''';
                
                return CustomSchemeResponse(
                  data: Uint8List.fromList(mockHtml.codeUnits),
                  contentType: 'text/html',
                  contentEncoding: 'utf-8',
                );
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
