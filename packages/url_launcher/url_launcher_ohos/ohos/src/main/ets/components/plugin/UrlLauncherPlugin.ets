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
import {
  AbilityPluginBinding
} from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/ability/AbilityPluginBinding';
import {
  FlutterPlugin,
  FlutterPluginBinding
} from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/FlutterPlugin';
import { UrlLauncherApi } from './Messages';
import { UrlLauncher } from './UrlLauncher';

const TAG = "UrlLauncherPlugin"

export default class UrlLauncherPlugin implements FlutterPlugin, AbilityAware {

  private pluginBinding: FlutterPluginBinding | null = null;
  private urlLauncher: UrlLauncher | null = null;

  getUniqueClassName(): string {
    return "UrlLauncherPlugin"
  }

  onAttachedToAbility(binding: AbilityPluginBinding): void {
    console.debug(TAG, 'onAttachedToAbility')
    if (this.urlLauncher == null) {
      console.error(TAG, 'urlLauncher was never set.')
      return;
    }
    // 更新 Ability 上下文
    this.urlLauncher.setAbilityContext(binding.getAbility().context);
  }

  onDetachedFromAbility(): void {
    if (this.urlLauncher == null) {
      console.error(TAG, 'urlLauncher was never set.')
      return;
    }
    // 清除 Ability 上下文
    this.urlLauncher.setAbilityContext(null);
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    console.debug(TAG, 'onAttachedToEngine')
    this.pluginBinding = binding;
    // 创建 UrlLauncher 实例，此时还没有 Ability 上下文
    this.urlLauncher = new UrlLauncher(null);
    this.urlLauncher.setup(binding.getBinaryMessenger(), this.urlLauncher);
  }

  onDetachedFromEngine(binding: FlutterPluginBinding): void {
    console.debug(TAG, 'onDetachedFromEngine')
    if (this.urlLauncher == null) {
      console.error(TAG, 'urlLauncher was never set.')
      return;
    }
    let messenger = this.pluginBinding?.getBinaryMessenger();
    if (messenger) {
      this.urlLauncher.setup(messenger, null);
    }
    this.urlLauncher = null;
    this.pluginBinding = null;
  }
}