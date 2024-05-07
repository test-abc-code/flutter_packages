import 'dart:io';
import 'package:flutter/foundation.dart';

import 'platform_check.dart';

PlatformCheckType get currentPlatform {
  if (Platform.isWindows) return PlatformCheckType.Windows;
  if (Platform.isFuchsia) return PlatformCheckType.Fuchsia;
  if (Platform.isMacOS) return PlatformCheckType.MacOS;
  if (Platform.isLinux) return PlatformCheckType.Linux;
  if (Platform.isIOS) return PlatformCheckType.IOS;
  if (defaultTargetPlatform == TargetPlatform.ohos) return PlatformCheckType.IOS;
  return PlatformCheckType.Android;
}
