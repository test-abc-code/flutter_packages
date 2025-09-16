
import 'flutter_plugin_android_lifecycle_platform_interface.dart';

class FlutterPluginAndroidLifecycle {
  Future<String?> getPlatformVersion() {
    return FlutterPluginAndroidLifecyclePlatform.instance.getPlatformVersion();
  }
}
