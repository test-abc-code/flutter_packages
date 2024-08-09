import 'package:flutter_test/flutter_test.dart';
import 'package:app_settings_ohos/app_settings_ohos.dart';
import 'package:app_settings_ohos/app_settings_ohos_platform_interface.dart';
import 'package:app_settings_ohos/app_settings_ohos_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockAppSettingsOhosPlatform
    with MockPlatformInterfaceMixin
    implements AppSettingsOhosPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final AppSettingsOhosPlatform initialPlatform = AppSettingsOhosPlatform.instance;

  test('$MethodChannelAppSettingsOhos is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelAppSettingsOhos>());
  });

  test('getPlatformVersion', () async {
    AppSettingsOhos appSettingsOhosPlugin = AppSettingsOhos();
    MockAppSettingsOhosPlatform fakePlatform = MockAppSettingsOhosPlatform();
    AppSettingsOhosPlatform.instance = fakePlatform;

    expect(await appSettingsOhosPlugin.getPlatformVersion(), '42');
  });
}
