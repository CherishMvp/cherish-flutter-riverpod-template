import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import '../utils/app_logger.dart';

typedef JSBridgeHandler = Future<dynamic> Function(Map<String, dynamic> params);

class MiniAppJSBridge {
  final Map<String, JSBridgeHandler> _handlers = {};
  final Dio dio;
  final void Function(String)? onSetTitle;

  MiniAppJSBridge(this.dio, {this.onSetTitle}) {
    // Register base handlers
    registerHandler('ping', (params) async {
      AppLogger.d('JSBridge Ping received with params: $params');
      return {'result': 'pong', 'timestamp': DateTime.now().millisecondsSinceEpoch};
    });

    registerHandler('setNavigationBarTitle', (params) async {
      final title = params['title'] as String?;
      if (title != null && onSetTitle != null) {
        onSetTitle!(title);
        return {'success': true};
      }
      return {'success': false, 'error': 'Title not provided or callback missing'};
    });

    registerHandler('getSystemInfo', (params) async {
      // Mock system info
      return {
        'model': 'Flutter Device',
        'osVersion': '1.0',
        'theme': 'light'
      };
    });

    // Simple memory storage for demo purposes
    final Map<String, dynamic> mockStorage = {};

    registerHandler('setStorage', (params) async {
      final key = params['key'] as String?;
      final data = params['data'];
      if (key != null) {
        mockStorage[key] = data;
        return true;
      }
      throw Exception('Key is required');
    });

    registerHandler('getStorage', (params) async {
      final key = params['key'] as String?;
      if (key != null) {
        return mockStorage[key];
      }
      throw Exception('Key is required');
    });

    registerHandler('ai.generate', (params) async {
      final prompt = params['prompt'] as String?;
      if (prompt == null || prompt.isEmpty) throw Exception('Prompt is required');
      
      // Simulate AI generation delay
      await Future.delayed(const Duration(seconds: 1));
      return {
        'text': 'This is a mocked AI response for: "$prompt".\nIn Phase 3, this will connect to a real LLM.'
      };
    });

    registerHandler('request', (params) async {
      final url = params['url'] as String?;
      final method = params['method'] as String? ?? 'GET';
      final data = params['data'];
      
      if (url == null || url.isEmpty) {
        throw Exception('URL is required for network request');
      }
      
      try {
        final response = await dio.request(
          url,
          data: data,
          options: Options(method: method),
        );
        return response.data;
      } on DioException catch (e) {
        AppLogger.w('JSBridge network request failed: ${e.message}');
        throw Exception(e.response?.data?.toString() ?? e.message);
      }
    });
  }

  void registerHandler(String method, JSBridgeHandler handler) {
    _handlers[method] = handler;
  }

  Future<String> handleMessage(String message) async {
    AppLogger.d('JSBridge received RAW message: $message');
    String currentCallbackId = '';
    try {
      final data = jsonDecode(message);
      currentCallbackId = data['callbackId'] as String? ?? '';
      
      final String method = data['method'] as String;
      final Map<String, dynamic> params = data['params'] as Map<String, dynamic>? ?? {};

      if (_handlers.containsKey(method)) {
        final result = await _handlers[method]!(params);
        return _buildResponse(currentCallbackId, true, result);
      } else {
        AppLogger.w('No handler registered for JSBridge method: $method');
        return jsonEncode({
          'success': false,
          'callbackId': currentCallbackId,
          'data': 'Method not found'
        });
      }
    } catch (e, stack) {
      AppLogger.e('Error handling JSBridge message', error: e, stackTrace: stack);
      return jsonEncode({
        'success': false,
        'callbackId': currentCallbackId,
        'data': e.toString()
      });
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
