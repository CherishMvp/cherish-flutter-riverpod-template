import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/miniapp_entity.dart';

part 'miniapp_manager.g.dart';

@riverpod
class MiniAppManager extends _$MiniAppManager {
  @override
  List<MiniAppEntity> build() {
    return [];
  }

  Future<void> installApp(String appId, String path) async {
    // TODO: implement actual installation logic
  }

  Future<void> openApp(String appId) async {
    // TODO: implement actual open logic
  }

  Future<void> removeApp(String appId) async {
    // TODO: implement actual remove logic
  }
}
