import 'package:flutter_test/flutter_test.dart';
import 'package:aliyun_log_dart_sdk/aliyun_log_dart_sdk.dart';
import 'package:aliyun_log_dart_sdk/aliyun_log_dart_sdk_platform_interface.dart';
import 'package:aliyun_log_dart_sdk/aliyun_log_dart_sdk_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockAliyunLogDartSdkPlatform
    with MockPlatformInterfaceMixin
    implements AliyunLogDartSdkPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final AliyunLogDartSdkPlatform initialPlatform = AliyunLogDartSdkPlatform.instance;

  test('$MethodChannelAliyunLogDartSdk is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelAliyunLogDartSdk>());
  });

  test('getPlatformVersion', () async {
    AliyunLogDartSdk aliyunLogDartSdkPlugin = AliyunLogDartSdk();
    MockAliyunLogDartSdkPlatform fakePlatform = MockAliyunLogDartSdkPlatform();
    AliyunLogDartSdkPlatform.instance = fakePlatform;

    expect(await aliyunLogDartSdkPlugin.getPlatformVersion(), '42');
  });
}
