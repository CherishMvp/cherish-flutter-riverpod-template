import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';

typedef JSBridgeHandler = Future<dynamic> Function(Map<String, dynamic> params);

class MiniAppJSBridge {
  final Map<String, JSBridgeHandler> _handlers = {};

  MiniAppJSBridge() {
    // Register base handlers
    registerHandler('ping', (params) async {
      debugPrint('JSBridge Ping received with params: $params');
      return {'result': 'pong', 'timestamp': DateTime.now().millisecondsSinceEpoch};
    });
  }

  void registerHandler(String method, JSBridgeHandler handler) {
    _handlers[method] = handler;
  }

  Future<String> handleMessage(String message) async {
    try {
      final data = jsonDecode(message);
      final String method = data['method'] as String;
      final Map<String, dynamic> params = data['params'] as Map<String, dynamic>? ?? {};
      final String callbackId = data['callbackId'] as String? ?? '';

      if (_handlers.containsKey(method)) {
        final result = await _handlers[method]!(params);
        return _buildResponse(callbackId, true, result);
      } else {
        return _buildResponse(callbackId, false, 'Method $method not found');
      }
    } catch (e) {
      debugPrint('JSBridge Error handling message: $e');
      return _buildResponse('', false, e.toString());
    }
  }

  String _buildResponse(String callbackId, bool success, dynamic data) {
    final response = {
      'callbackId': callbackId,
      'success': success,
      'data': data,
    };
    return jsonEncode(response);
  }
}
