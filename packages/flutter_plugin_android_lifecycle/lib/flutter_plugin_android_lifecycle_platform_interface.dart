import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_plugin_android_lifecycle_method_channel.dart';

abstract class FlutterPluginAndroidLifecyclePlatform extends PlatformInterface {
  /// Constructs a FlutterPluginAndroidLifecyclePlatform.
  FlutterPluginAndroidLifecyclePlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterPluginAndroidLifecyclePlatform _instance = MethodChannelFlutterPluginAndroidLifecycle();

  /// The default instance of [FlutterPluginAndroidLifecyclePlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterPluginAndroidLifecycle].
  static FlutterPluginAndroidLifecyclePlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterPluginAndroidLifecyclePlatform] when
  /// they register themselves.
  static set instance(FlutterPluginAndroidLifecyclePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
