// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'platform_check.dart';

//Default to web, the platform_io class will override this if it gets imported.
PlatformCheckType get currentPlatform => PlatformCheckType.Web;
