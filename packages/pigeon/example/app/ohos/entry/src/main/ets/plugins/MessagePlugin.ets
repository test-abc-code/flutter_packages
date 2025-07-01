// Copyright (c) 2025 Huawei Device Co., Ltd.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE_HW file.
// Based on Camera.java originally written by
// Copyright 2013 The Flutter Authors.

import {
  FlutterPlugin,
  FlutterPluginBinding
} from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/FlutterPlugin';
import { ExampleHostApi, MessageData, Result, FlutterError, Code } from './Messages';
import { PigeonFlutterApi } from './PigeonFlutterApi';

class HostApiImp extends ExampleHostApi {
  getHostLanguage(): string {
    return 'ArkTS';
  }

  add(a: number, b: number): number {
    // 添加错误处理
    if (a < 0 || b < 0) {
      throw new FlutterError("NEGATIVE_NUMBER", "Negative numbers not allowed", "Both numbers must be positive", "");
    }
    return a + b;
  }

  sendMessage(message: MessageData, result: Result<boolean>) {
    console.log("收到消息：" + message.getName());
    
    // 添加条件判断和完整的回调处理
    if (message.getCode() === Code.ONE) {
      result.error(new FlutterError("MESSAGE_ERROR", "Code ONE not allowed", "Message with code ONE is rejected", ""));
      return;
    }
    result.success(true);
  }
}

export default class MessagePlugin implements FlutterPlugin {
  private flutterApi: PigeonFlutterApi | null = null;

  constructor() {
  }

  getUniqueClassName(): string {
    return 'MessagePlugin';
  }

  onAttachedToEngine(binding: FlutterPluginBinding) {
    ExampleHostApi.setup(binding.getBinaryMessenger(), new HostApiImp());
    
    // 初始化Flutter API
    this.flutterApi = new PigeonFlutterApi(binding);
  }

  onDetachedFromEngine(binding: FlutterPluginBinding) {
    this.flutterApi = null;
  }
  
  // 提供调用Flutter方法的接口
  getFlutterApi(): PigeonFlutterApi | null {
    return this.flutterApi;
  }
}