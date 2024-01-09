/*
* Copyright (c) 2023 Hunan OpenValley Digital Industry Development Co., Ltd.
* Licensed under the Apache License, Version 2.0 (the "License");
* you may not use this file except in compliance with the License.
* You may obtain a copy of the License at
*
*     http://www.apache.org/licenses/LICENSE-2.0
*
* Unless required by applicable law or agreed to in writing, software
* distributed under the License is distributed on an "AS IS" BASIS,
* WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
* See the License for the specific language governing permissions and
* limitations under the License.
*/

// import android.content.pm.FeatureInfo
// import android.content.pm.PackageManager
// import android.os.Build
// import android.util.DisplayMetrics
// import android.view.Display
// import android.view.WindowManager
// import io.flutter.plugin.common.MethodCall
// import io.flutter.plugin.common.MethodChannel
// import io.flutter.plugin.common.MethodChannel.MethodCallHandler
// import kotlin.collections.HashMap

import deviceInfo from '@ohos.deviceInfo'
import Log from '@ohos/flutter_ohos/src/main/ets/util/Log';
import { BinaryMessenger } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BinaryMessenger';
import {
  AbilityPluginBinding
} from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/ability/AbilityPluginBinding';
import common from '@ohos.app.ability.common';
import MethodCall from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodCall';
import { MethodResult } from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import { MethodCallHandler, MethodResult } from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';

const TAG = "FileSelectorApiImpl";
const DOCUMENT = "Document";
const TEXT_MIME_TYPE = "text/*";
const PICTURE = "Picture";
const TEXT = "Text";

export class FileSelectorApiImpl implements MethodCallHandler {
  private packageManager: PackageManager;
  private windowManager: WindowManager;

  onMethodCall(call: MethodCall, result: MethodResult): void {
    Log.d(TAG, 'onMethodCall step in')
    console.log(call.method)
    switch (call.method) {
      case "getDeviceInfo":
        let device: HashMap<String, Any> = HashMap()
        device["brand"] = deviceInfo.brand
        device["deviceType"] = deviceInfo.deviceType
        device["manufacture"] = deviceInfo.manufacture
        result.success(null);
        break;
      default:
        result.notImplemented();
        break;
    }
  }

  private getSystemFeatures(): List<String> {
    let featureInfos: Array<FeatureInfo> = packageManager.systemAvailableFeatures
    return featureInfos
      .filter(featureInfo => featureInfo.name != null)
      .map(featureInfo => featureInfo.name)
  }

  private isEmulator: Boolean = ((Build.BRAND.startsWith("generic") && Build.DEVICE.startsWith("generic"))
    || Build.FINGERPRINT.startsWith("generic")
    || Build.FINGERPRINT.startsWith("unknown")
    || Build.HARDWARE.contains("goldfish")
    || Build.HARDWARE.contains("ranchu")
    || Build.MODEL.contains("google_sdk")
    || Build.MODEL.contains("Emulator")
    || Build.MODEL.contains("Android SDK built for x86")
    || Build.MANUFACTURER.contains("Genymotion")
    || Build.PRODUCT.contains("sdk")
    || Build.PRODUCT.contains("vbox86p")
    || Build.PRODUCT.contains("emulator")
    || Build.PRODUCT.contains("simulator"))
}
