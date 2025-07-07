// Copyright (c) 2025 Huawei Device Co., Ltd.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE_HW file.
// Based on Camera.java originally written by
// Copyright 2013 The Flutter Authors.

import { FlutterPluginBinding } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/FlutterPlugin';
import { MessageFlutterApi } from './Messages';
import { Reply } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BasicMessageChannel';

export class PigeonFlutterApi {
  private flutterApi: MessageFlutterApi;

  constructor(binding: FlutterPluginBinding) {
    this.flutterApi = new MessageFlutterApi(binding.getBinaryMessenger());
  }

  callFlutterMethod(aString: string, callback: (result: string) => void): void {
    this.flutterApi.flutterMethod(aString, {
      reply: (result: string) => {
        callback(result);
      }
    } as Reply<string>);
  }
}