import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'x_platform_interface.dart';

/// An implementation of [XPlatform] that uses method channels.
class MethodChannelX extends XPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('x');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
