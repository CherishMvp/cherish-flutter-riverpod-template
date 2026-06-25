import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../utils/app_logger.dart';

class MiniAppLocalServer {
  MiniAppLocalServer._privateConstructor();
  static final MiniAppLocalServer instance = MiniAppLocalServer._privateConstructor();

  HttpServer? _server;
  int _port = 8080;
  
  int get port => _port;

  Future<void> start() async {
    if (_server != null) return;
    
    try {
      _server = await HttpServer.bind(InternetAddress.loopbackIPv4, _port);
    } catch (e) {
      // If 8080 is in use, bind to any available port
      _server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      _port = _server!.port;
    }
    
    AppLogger.i('MiniAppLocalServer started on http://127.0.0.1:$_port');
    
    _server!.listen(_handleRequest);
  }

  Future<void> _handleRequest(HttpRequest request) async {
    final response = request.response;
    
    // Allow CORS for all (since it's a local container)
    response.headers.add('Access-Control-Allow-Origin', '*');
    response.headers.add('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');
    response.headers.add('Access-Control-Allow-Headers', '*');
    
    if (request.method == 'OPTIONS') {
      await response.close();
      return;
    }

    try {
      final appDocDir = await getApplicationDocumentsDirectory();
      // request.uri.path is something like /miniapps/test_app_123/1.0.0/index.html
      // Ensure we don't allow directory traversal
      final path = request.uri.path.replaceAll('..', ''); 
      final file = File('${appDocDir.path}$path');

      if (await file.exists()) {
        final mimeType = _getMimeType(file.path);
        response.headers.contentType = ContentType.parse(mimeType);
        
        // TCP Stream Pipe! High performance, low memory footprint.
        await file.openRead().pipe(response);
      } else {
        AppLogger.w('MiniAppLocalServer 404: ${file.path}');
        response.statusCode = HttpStatus.notFound;
        response.write('404 Not Found');
        await response.close();
      }
    } catch (e, stack) {
      AppLogger.e('MiniAppLocalServer error', error: e, stackTrace: stack);
      response.statusCode = HttpStatus.internalServerError;
      response.write('500 Internal Server Error');
      await response.close();
    }
  }

  String _getMimeType(String path) {
    if (path.endsWith('.html')) return 'text/html; charset=utf-8';
    if (path.endsWith('.js')) return 'application/javascript; charset=utf-8';
    if (path.endsWith('.css')) return 'text/css; charset=utf-8';
    if (path.endsWith('.png')) return 'image/png';
    if (path.endsWith('.jpg') || path.endsWith('.jpeg')) return 'image/jpeg';
    if (path.endsWith('.json')) return 'application/json; charset=utf-8';
    if (path.endsWith('.svg')) return 'image/svg+xml';
    return 'text/plain; charset=utf-8';
  }

  Future<void> stop() async {
    await _server?.close(force: true);
    _server = null;
    AppLogger.i('MiniAppLocalServer stopped');
  }
}
