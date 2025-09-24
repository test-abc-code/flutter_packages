import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'x_method_channel.dart';

abstract class XPlatform extends PlatformInterface {
  /// Constructs a XPlatform.
  XPlatform() : super(token: _token);

  static final Object _token = Object();

  static XPlatform _instance = MethodChannelX();

  /// The default instance of [XPlatform] to use.
  ///
  /// Defaults to [MethodChannelX].
  static XPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [XPlatform] when
  /// they register themselves.
  static set instance(XPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
