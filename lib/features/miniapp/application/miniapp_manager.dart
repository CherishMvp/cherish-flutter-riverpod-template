import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:archive/archive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/miniapp_entity.dart';

part 'miniapp_manager.g.dart';

@riverpod
class MiniAppManager extends _$MiniAppManager {
  @override
  List<MiniAppEntity> build() {
    return [];
  }

  /// Installs an app from a local asset zip file (for testing)
  Future<MiniAppEntity> installAppFromAsset(String appId, String assetPath) async {
    final byteData = await rootBundle.load(assetPath);
    final buffer = byteData.buffer.asUint8List();
    
    return _extractAndSave(appId, buffer, 'Test App $appId', '1.0.0');
  }

  Future<MiniAppEntity> _extractAndSave(String appId, List<int> zipBytes, String name, String version) async {
    final appDocDir = await getApplicationDocumentsDirectory();
    final miniAppDir = Directory('${appDocDir.path}/miniapps/$appId');
    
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
    }
    
    state = state.where((e) => e.appId != appId).toList();
  }
}
