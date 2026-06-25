import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:archive/archive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:crypto/crypto.dart';
import '../../../core/utils/app_logger.dart';
import '../../../core/miniapp/miniapp_local_server.dart';
import '../domain/miniapp_entity.dart';
import '../../../core/network/dio_client.dart';

part 'miniapp_manager.g.dart';

@Riverpod(keepAlive: true)
class MiniAppManager extends _$MiniAppManager {
  @override
  List<MiniAppEntity> build() {
    // Start the local proxy server for WebView in the background
    MiniAppLocalServer.instance.start();
    // Scan disk for installed apps asynchronously and update state
    _initFromDisk();
    return [];
  }

  Future<void> _initFromDisk() async {
    try {
      final appDocDir = await getApplicationDocumentsDirectory();
      final miniappsDir = Directory('${appDocDir.path}/miniapps');
      if (!await miniappsDir.exists()) return;

      final List<MiniAppEntity> loadedApps = [];
      
      // Basic scanning: Assuming directory structure miniapps/<appId>/<version>/
      final appDirs = miniappsDir.listSync().whereType<Directory>();
      for (final appDir in appDirs) {
        final appId = appDir.uri.pathSegments[appDir.uri.pathSegments.length - 2];
        final versionDirs = appDir.listSync().whereType<Directory>();
        if (versionDirs.isNotEmpty) {
          // Just pick the first version folder for simplicity in this demo
          final versionDir = versionDirs.first;
          final version = versionDir.uri.pathSegments[versionDir.uri.pathSegments.length - 2];
          loadedApps.add(MiniAppEntity(
            appId: appId,
            name: 'App: $appId',
            version: version,
            localPath: versionDir.path,
          ));
        }
      }
      
      if (loadedApps.isNotEmpty) {
        state = loadedApps;
        AppLogger.i('Loaded ${loadedApps.length} installed mini-apps from disk.');
      }
    } catch (e, stack) {
      AppLogger.e('Failed to load installed apps from disk', error: e, stackTrace: stack);
    }
  }

  /// Installs an app from a network URL (Production flow)
  Future<MiniAppEntity> installAppFromNetwork(String appId, String url, String version, {String? expectedMd5}) async {
    final tempDir = await getTemporaryDirectory();
    final tempZipFile = File('${tempDir.path}/${appId}_$version.zip');

    try {
      // 1. Download to temporary directory
      final dio = ref.read(dioProvider);
      await dio.download(url, tempZipFile.path);

      // 2. Verification / Decryption (MD5 checksum example)
      final bytes = await tempZipFile.readAsBytes();
      if (expectedMd5 != null) {
        final hash = md5.convert(bytes).toString();
        if (hash != expectedMd5) {
          throw Exception('Package verification failed: MD5 mismatch.');
        }
      }
      
      // (Optional: If encrypted, perform AES decryption here before extraction)

      // 3. Extract to specified directory
      final entity = await _extractAndSave(appId, bytes, 'Cloud App $appId', version);
      return entity;

    } finally {
      // 4. Cleanup original zip
      if (await tempZipFile.exists()) {
        await tempZipFile.delete();
        AppLogger.d('Cleaned up temporary zip file: ${tempZipFile.path}');
      }
    }
  }

  /// Installs an app from a local asset zip file (For Development/Testing)
  Future<MiniAppEntity> installAppFromAsset(String appId, String assetPath) async {
    final byteData = await rootBundle.load(assetPath);
    final buffer = byteData.buffer.asUint8List();
    
    return _extractAndSave(appId, buffer, 'Test App $appId', '1.0.0');
  }

  Future<MiniAppEntity> _extractAndSave(String appId, List<int> zipBytes, String name, String version) async {
    final appDocDir = await getApplicationDocumentsDirectory();
    // Use versioning in path: /miniapps/{appId}/{version}/
    final miniAppDir = Directory('${appDocDir.path}/miniapps/$appId/$version');
    
    if (await miniAppDir.exists()) {
      await miniAppDir.delete(recursive: true);
    }
    await miniAppDir.create(recursive: true);

    // Extract zip
    final archive = ZipDecoder().decodeBytes(zipBytes);
    for (final file in archive) {
      final filename = file.name;
      if (file.isFile) {
        final data = file.content as List<int>;
        final outFile = File('${miniAppDir.path}/$filename');
        await outFile.parent.create(recursive: true);
        await outFile.writeAsBytes(data);
      } else {
        await Directory('${miniAppDir.path}/$filename').create(recursive: true);
      }
    }

    final entity = MiniAppEntity(
      appId: appId,
      name: name,
      version: version,
      localPath: miniAppDir.path,
    );

    state = [...state.where((e) => e.appId != appId), entity];
    return entity;
  }

  Future<void> removeApp(String appId) async {
    final appDocDir = await getApplicationDocumentsDirectory();
    final miniAppDir = Directory('${appDocDir.path}/miniapps/$appId');
    
    if (await miniAppDir.exists()) {
      await miniAppDir.delete(recursive: true);
      AppLogger.d('Removed miniapp directory: ${miniAppDir.path}');
    }
    
    state = state.where((e) => e.appId != appId).toList();
  }
}
