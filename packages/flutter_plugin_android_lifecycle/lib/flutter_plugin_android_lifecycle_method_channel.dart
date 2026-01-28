import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_plugin_android_lifecycle_platform_interface.dart';

/// An implementation of [FlutterPluginAndroidLifecyclePlatform] that uses method channels.
class MethodChannelFlutterPluginAndroidLifecycle extends FlutterPluginAndroidLifecyclePlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_plugin_android_lifecycle');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
