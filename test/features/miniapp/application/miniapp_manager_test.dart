import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:cherish_flutter_riverpod_template/features/miniapp/application/miniapp_manager.dart';
import 'package:cherish_flutter_riverpod_template/features/miniapp/domain/miniapp_entity.dart';

class MockPathProviderPlatform extends Fake
    with MockPlatformInterfaceMixin
    implements PathProviderPlatform {
  @override
  Future<String?> getApplicationDocumentsPath() async {
    return Directory.systemTemp.path;
  }
}

void main() {
  late ProviderContainer container;
  
  setUpAll(() {
    // Initialize FFI for desktop/test environments
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() {
    PathProviderPlatform.instance = MockPathProviderPlatform();
  });

  test('MiniAppManager removeApp updates state correctly', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final manager = container.read(miniAppManagerProvider.notifier);
    
    // Seed the state manually for testing
    final mockEntity = MiniAppEntity(
      appId: 'test_app_1',
      name: 'Test App',
      activeVersion: '1.0.0',
      installTime: 1620000000,
      status: 1,
    );
    
    // ignore: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
    manager.state = [mockEntity];

    // Assert initial state
    expect(container.read(miniAppManagerProvider).length, 1);

    // Act
    await manager.removeApp('test_app_123');

    // Assert
    expect(container.read(miniAppManagerProvider).length, 0);
  });
}
