// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'platform_web.dart' if (dart.library.io) 'platform_io.dart';

/// Class to check which is the current platform allow the compilation from web/mobile/desktop
abstract class PlatformCheck {
  static bool get isWeb => currentPlatform == PlatformCheckType.Web;
  static bool get isMacOS => currentPlatform == PlatformCheckType.MacOS;
  static bool get isWindows => currentPlatform == PlatformCheckType.Windows;
  static bool get isLinux => currentPlatform == PlatformCheckType.Linux;
  static bool get isAndroid => currentPlatform == PlatformCheckType.Android;
  static bool get isIOS => currentPlatform == PlatformCheckType.IOS;
  static bool get isOHOS => currentPlatform == PlatformCheckType.OHOS;
}

enum PlatformCheckType { Web, Windows, Linux, MacOS, Android, Fuchsia, IOS, OHOS }
