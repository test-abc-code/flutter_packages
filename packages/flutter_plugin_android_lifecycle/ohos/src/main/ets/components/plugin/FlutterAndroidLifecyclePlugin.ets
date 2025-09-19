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
import {
  FlutterPlugin,
  FlutterPluginBinding,
  MethodCall,
  MethodCallHandler,
  MethodResult,
  EventChannel
} from '@ohos/flutter_ohos';
import { AbilityLifecycleCallback } from '@kit.AbilityKit';
import { EventSink } from '@ohos/flutter_ohos/src/main/ets/plugin/common/EventChannel';
import common from '@ohos.app.ability.common';

export default class FlutterAndroidLifecyclePlugin extends AbilityLifecycleCallback implements FlutterPlugin, MethodCallHandler{
  private eventChannel: EventChannel | null = null;
  private eventSink: EventSink | null = null;
  private mContext: common.Context | null = null;
  private cachedEvents: string[] = [];
  private binding: FlutterPluginBinding | null = null;
  private lifecycleCallbackId: number | null = null;

  constructor() {
    super();
  }

  onMethodCall(call: MethodCall, result: MethodResult): void {
    result.notImplemented();
  }

  getUniqueClassName(): string {
    return "FlutterPluginAndroidLifecyclePlugin"
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    this.binding = binding;
    this.eventChannel = new EventChannel(binding.getBinaryMessenger(), "flutter_plugin_android_lifecycle_event");
    this.eventChannel.setStreamHandler(this);
  }

  onDetachedFromEngine(binding: FlutterPluginBinding): void {
    try {
      if (this.eventChannel != null) {
        this.eventChannel.setStreamHandler(null)
      }
      if (this.binding != null && this.lifecycleCallbackId != null && this.lifecycleCallbackId != -1) {
        this.binding.getApplicationContext().getApplicationContext().off('abilityLifecycle', this.lifecycleCallbackId);
        console.info('off lifecycle');
      }
    } catch (e) {
      console.info('error' + JSON.stringify(e));
    }
  }

  onCancel() {
    this.eventSink = null;
  }

  onListen(args: object, events: EventSink): void {
    this.eventSink = events;
    if (this.binding == null) {
      return;
    }
    this.setEvent(events, this.binding.getApplicationContext());

    try {
      this.lifecycleCallbackId = this.binding.getApplicationContext().getApplicationContext().on('abilityLifecycle', this);
      console.info('Lifecycle callback registered with id: ' + this.lifecycleCallbackId);
    } catch (e) {
      console.error('Failed to register lifecycle callback: ' + JSON.stringify(e));
    }
  }

  onAbilityCreate(): void {
    this.sendEvent("create")
  }

  onAbilityWillCreate(): void {
    this.sendEvent("willCreate")
  }

  onWindowStageCreate(): void {
    this.sendEvent("windowStageCreate")
  }

  onWindowStageWillCreate(): void {
    this.sendEvent("willWindowStageCreate")
  }

  onWillNewWant(): void {
    this.sendEvent("WillNewWant")
  }

  onNewWant(): void {
    this.sendEvent("onNewWant")
  }

  onWindowStageActive():void {
    this.sendEvent("onWindowStageActive")
  }

  onWindowStageInactive(): void {
    this.sendEvent("onWindowStageInactive")
  }

  onWindowStageDestroy(): void {
    this.sendEvent("onWindowStageDestroy")
  }

  onWindowStageWillDestroy(): void{
    this.sendEvent("onWindowStageWillDestroy")
  }

  onAbilityDestroy(): void {
    this.sendEvent("onAbilityDestroy")
  }

  onAbilityForeground(): void {
    this.sendEvent("onAbilityForeground");
  }

  onAbilityBackground(): void {
    this.sendEvent("onAbilityBackground");
  }

  sendEvent(event: string) {
    if (this.eventSink == null) {
      console.info('Cache event: '+event+', waiting for eventSink connection');
      this.cachedEvents.push(event);
      return;
    }
    this.eventSink.success(event)
  }


  setEvent(event: EventSink, context: common.Context) {
    this.eventSink = event;
    this.mContext = context;

    if (event !== null && this.cachedEvents.length > 0) {
      console.info('EventSink has been connected, sending cached '+this.cachedEvents.length+' events');
      this.cachedEvents.forEach((cachedEvent) => {
        this.eventSink?.success(cachedEvent.toString());
      });
      this.cachedEvents = [];
    }
  }
}