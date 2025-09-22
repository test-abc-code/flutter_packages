import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'aliyun_log_dart_sdk_method_channel.dart';

abstract class AliyunLogDartSdkPlatform extends PlatformInterface {
  /// Constructs a AliyunLogDartSdkPlatform.
  AliyunLogDartSdkPlatform() : super(token: _token);

  static final Object _token = Object();

  static AliyunLogDartSdkPlatform _instance = MethodChannelAliyunLogDartSdk();

  /// The default instance of [AliyunLogDartSdkPlatform] to use.
  ///
  /// Defaults to [MethodChannelAliyunLogDartSdk].
  static AliyunLogDartSdkPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [AliyunLogDartSdkPlatform] when
  /// they register themselves.
  static set instance(AliyunLogDartSdkPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
