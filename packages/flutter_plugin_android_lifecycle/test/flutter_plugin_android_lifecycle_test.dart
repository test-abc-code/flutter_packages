import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_plugin_android_lifecycle/flutter_plugin_android_lifecycle.dart';
import 'package:flutter_plugin_android_lifecycle/flutter_plugin_android_lifecycle_platform_interface.dart';
import 'package:flutter_plugin_android_lifecycle/flutter_plugin_android_lifecycle_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterPluginAndroidLifecyclePlatform
    with MockPlatformInterfaceMixin
    implements FlutterPluginAndroidLifecyclePlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final FlutterPluginAndroidLifecyclePlatform initialPlatform = FlutterPluginAndroidLifecyclePlatform.instance;

  test('$MethodChannelFlutterPluginAndroidLifecycle is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelFlutterPluginAndroidLifecycle>());
  });

  test('getPlatformVersion', () async {
    FlutterPluginAndroidLifecycle flutterPluginAndroidLifecyclePlugin = FlutterPluginAndroidLifecycle();
    MockFlutterPluginAndroidLifecyclePlatform fakePlatform = MockFlutterPluginAndroidLifecyclePlatform();
    FlutterPluginAndroidLifecyclePlatform.instance = fakePlatform;

    expect(await flutterPluginAndroidLifecyclePlugin.getPlatformVersion(), '42');
  });
}
