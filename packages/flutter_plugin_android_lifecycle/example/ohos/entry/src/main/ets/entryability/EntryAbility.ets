/*
 * Copyright (C) 2025 Huawei Device Co., Ltd.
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
import { FlutterAbility, FlutterEngine } from '@ohos/flutter_ohos';
import { GeneratedPluginRegistrant } from '../plugins/GeneratedPluginRegistrant';
import AbilityConstant from '@ohos.app.ability.AbilityConstant';
import Want from '@ohos.app.ability.Want';
import FlutterPluginAndroidLifecyclePlugin from 'flutter_plugin_android_lifecycle';

export default class EntryAbility extends FlutterAbility {
  private lifecycle: FlutterPluginAndroidLifecyclePlugin | null = null;
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): Promise<void> {
    super.onCreate(want, launchParam)
    return Promise.resolve();
  }

  configureFlutterEngine(flutterEngine: FlutterEngine): Promise<void> {
    super.configureFlutterEngine(flutterEngine)
    GeneratedPluginRegistrant.registerWith(flutterEngine)
    if (flutterEngine?.getPlugins()?.get("FlutterPluginAndroidLifecyclePlugin")) {
      this.lifecycle = flutterEngine?.getPlugins()?.get("FlutterPluginAndroidLifecyclePlugin") as FlutterPluginAndroidLifecyclePlugin
      if (this.lifecycle == null) {
        console.log("Couldn't obtained Lifecycle!");
        return Promise.resolve();
      }
      console.log('Successfully obtained Lifecycle:'+this.lifecycle)

      try {
          this.lifecycle.onAbilityCreate();
      } catch (error) {
        console.error('Failed to trigger onAbilityCreate:', error);
      }
    }
    return Promise.resolve();
  }

  onDestroy(): Promise<void> {
    super.onDestroy();
    this.lifecycle = null;
    return Promise.resolve();
  }
}
