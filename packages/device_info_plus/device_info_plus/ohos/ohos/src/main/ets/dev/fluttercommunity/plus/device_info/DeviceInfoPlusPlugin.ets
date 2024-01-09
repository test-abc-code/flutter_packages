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

import AbilityAware from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/ability/AbilityAware';
import { AbilityPluginBinding } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/ability/AbilityPluginBinding';
import { FlutterPlugin, FlutterPluginBinding } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/FlutterPlugin';
import { MethodCallHandler, MethodResult } from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import { BinaryMessenger } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BinaryMessenger';
import MethodChannel from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import MethodCall from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodCall';
import Log from '@ohos/flutter_ohos/src/main/ets/util/Log';
import { MethodCallHandlerImpl } from './MethodCallHandlerImpl'

const TAG = "DeviceInfoPlusPlugin";
const CHANNEL_NAME = "plus.fluttercommunity.dev/device_info";

/** DeviceInfoPlusPlugin  */
export default class DeviceInfoPlusPlugin implements FlutterPlugin, AbilityAware, MethodCallHandler {
    private abilityPluginBinding: AbilityPluginBinding | null = null;
    private methodCallHandlerImpl: MethodCallHandlerImpl | null = null;
    private channel: MethodChannel | null = null;

    onAttachedToAbility(binding: AbilityPluginBinding) {
        this.abilityPluginBinding = binding;
        this.channel?.setMethodCallHandler(this);
    }

    onDetachedFromAbility() {
    }

    onAttachedToEngine(binding: FlutterPluginBinding): void {
        Log.d(TAG, 'onAttachedToEngine device info')
        this.channel = new MethodChannel(binding.getBinaryMessenger(), CHANNEL_NAME);
        this.channel.setMethodCallHandler(this);
    }

    onDetachedFromEngine(binding: FlutterPluginBinding): void {
        this.channel.setMethodCallHandler(null);
    }

    onMethodCall(call: MethodCall, result: MethodResult): void {
        Log.d(TAG, 'onMethodCall step in')
        console.log(call.method)
    }

    // override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    //     setupMethodChannel(binding.binaryMessenger, binding.applicationContext)
    // }
    //
    // override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    //     methodChannel.setMethodCallHandler(null)
    // }
    //
    // private fun setupMethodChannel(messenger: BinaryMessenger, context: Context) {
    //     methodChannel = MethodChannel(messenger, "dev.fluttercommunity.plus/device_info")
    //     val packageManager: PackageManager = context.packageManager
    //     val windowManager: WindowManager = context.getSystemService(Context.WINDOW_SERVICE) as WindowManager
    //     val handler = MethodCallHandlerImpl(packageManager, windowManager)
    //     methodChannel.setMethodCallHandler(handler)
    // }
}
