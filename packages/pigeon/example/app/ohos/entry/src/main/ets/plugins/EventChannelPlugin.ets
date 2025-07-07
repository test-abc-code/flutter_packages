// Copyright (c) 2025 Huawei Device Co., Ltd.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE_HW file.
// Based on Camera.java originally written by
// Copyright 2013 The Flutter Authors.

import { FlutterPlugin } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/FlutterPlugin';
import { FlutterPluginBinding } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/FlutterPlugin';
import { StreamEventsStreamHandler, PigeonEventSink, PlatformEvent, IntEvent, StringEvent } from './EventChannelMessages.g';
import { PigeonFlutterApi } from './PigeonFlutterApi'; // 添加这行导入

// EventListener implementation
class EventListener extends StreamEventsStreamHandler {
  private intervalId: number | null = null;
  private counter: number = 0;
  private sink: PigeonEventSink<PlatformEvent> | null = null;
  private flutterApi: PigeonFlutterApi | null = null;

  // 添加设置Flutter API的方法
  setFlutterApi(flutterApi: PigeonFlutterApi): void {
    this.flutterApi = flutterApi;
  }

  onListen(args: ESObject, sink: PigeonEventSink<PlatformEvent>): void {
    console.log('EventChannel: onListen called');
    this.sink = sink;
    this.counter = 0; // 重置计数器
    
    // 模拟事件流，每秒发送一个事件
    this.intervalId = setInterval(() => {
      try {
        if (this.counter >= 100) {
          // 达到100次后停止事件流
          console.log('EventChannel: Reached 100 events, ending stream');
          this.onEventsDone();
          return;
        }


        
        if (this.counter % 2 === 0) {
          // 发送IntEvent
          const intEvent = new IntEvent(this.counter);
          this.onIntEvent(intEvent);
          this.counter++;
        } else {
          // 发送StringEvent
          const stringEvent = new StringEvent(`${this.counter}`);
          this.onStringEvent(stringEvent);
          this.counter++;
        }
        
        // 调用Flutter API（如果可用）
        if (this.flutterApi) {
          this.flutterApi.callFlutterMethod(`Event ${this.counter} sent from HarmonyOS`, (result: string) => {
            console.log('EventChannel: Flutter method result:', result);
          });
        }
      } catch (error) {
        console.error('EventChannel: Error sending event:', error);
        this.onEventsDone();
      }
    }, 1000);
  }

  onCancel(args: ESObject): void {
    console.log('EventChannel: onCancel called');
    this.cleanup();
  }

  onIntEvent(event: IntEvent): void {
    console.log('EventChannel: Sending IntEvent:', event.getData());
    if (this.sink) {
      this.sink.success(event);
    }
  }

  onStringEvent(event: StringEvent): void {
    console.log('EventChannel: Sending StringEvent:', event.getData());
    if (this.sink) {
      this.sink.success(event);
    }
  }

  onEventsDone(): void {
    console.log('EventChannel: Events done, ending stream');
    if (this.sink) {
      this.sink.endOfStream();
    }
    this.cleanup();
  }

  private cleanup(): void {
    if (this.intervalId !== null) {
      clearInterval(this.intervalId);
      this.intervalId = null;
    }
    this.sink = null;
    this.counter = 0;
  }
}

export default class EventChannelPlugin implements FlutterPlugin {
  private eventListener: EventListener | null = null;

  constructor() {
  }

  getUniqueClassName(): string {
    return 'EventChannelPlugin';
  }

  onAttachedToEngine(binding: FlutterPluginBinding) {
    this.eventListener = new EventListener();
    
    // 创建Flutter API实例并设置给EventListener
    const flutterApi = new PigeonFlutterApi(binding);
    this.eventListener.setFlutterApi(flutterApi);
    
    // 注册StreamHandler
    StreamEventsStreamHandler.register(binding.getBinaryMessenger(), this.eventListener);
  }

  onDetachedFromEngine(binding: FlutterPluginBinding) {
    if (this.eventListener) {
      this.eventListener.onCancel({});
      this.eventListener = null;
    }
  }
}