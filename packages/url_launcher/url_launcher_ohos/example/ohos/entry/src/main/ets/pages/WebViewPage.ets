// Copyright (c) 2023 Hunan OpenValley Digital Industry Development Co., Ltd.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE_ODID file.

// WebView 示例页面 - 用于演示 url_launcher 的 inAppWebView 功能
// 该页面支持通过 launchUrl 的 headers 参数传递 url 和 options

import { emitter } from '@kit.BasicServicesKit';
import { webview } from '@kit.ArkWeb';
import router from '@ohos.router';
import Log from '@ohos/flutter_ohos/src/main/ets/util/Log';

const TAG = 'WebViewPage';

@Entry
@Component
struct WebViewPage {
  @State url: string = '';
  @State pageTitle: string = 'WebView';
  @State progress: number = 0;
  @State isLoading: boolean = true;
  controller: webview.WebviewController = new webview.WebviewController();

  aboutToAppear() {
    // 获取路由参数
    let params = router.getParams() as Record<string, Object>;
    if (params && params['url']) {
      this.url = params['url'] as string;
      Log.i(TAG, 'Loading URL: ' + this.url);
    }

    // 订阅 closeWebView 事件
    emitter.on('closeWebView', () => {
      Log.i(TAG, 'Received closeWebView event');
      router.back();
    });
  }

  aboutToDisappear() {
    // 取消订阅事件
    emitter.off('closeWebView');
  }

  build() {
    Column() {
      // 标题栏
      Row() {
        Button() {
          Image($r('app.media.icon'))
            .width(24)
            .height(24)
        }
        .type(ButtonType.Circle)
        .backgroundColor('#f0f0f0')
        .width(40)
        .height(40)
        .onClick(() => {
          router.back();
        })

        Text(this.pageTitle)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .layoutWeight(1)
          .margin({ left: 12, right: 12 })

        Button() {
          Text('关闭')
            .fontSize(14)
            .fontColor('#fff')
        }
        .type(ButtonType.Capsule)
        .backgroundColor('#ff576b95')
        .onClick(() => {
          router.back();
        })
      }
      .width('100%')
      .height(56)
      .padding({ left: 16, right: 16 })
      .backgroundColor('#fff')

      // 进度条
      if (this.isLoading) {
        Progress({ value: this.progress, total: 100, type: ProgressType.Linear })
          .width('100%')
          .height(2)
          .color('#ff576b95')
      }

      // WebView
      Web({ src: this.url, controller: this.controller })
        .width('100%')
        .layoutWeight(1)
        .javaScriptAccess(true)
        .domStorageAccess(true)
        .fileAccess(true)
        .imageAccess(true)
        .mixedMode(MixedMode.All)
        .onPageBegin(() => {
          this.isLoading = true;
          this.progress = 0;
          Log.i(TAG, 'Page begin loading');
        })
        .onPageEnd(() => {
          this.isLoading = false;
          this.progress = 100;
          Log.i(TAG, 'Page finish loading');
        })
        .onProgressChange((event) => {
          if (event) {
            this.progress = event.newProgress;
          }
        })
        .onTitleReceive((event) => {
          if (event) {
            this.pageTitle = event.title;
          }
        })
        .onErrorReceive((event) => {
          Log.e(TAG, 'WebView error: ' + JSON.stringify(event));
          this.isLoading = false;
        })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f5f5')
  }
}
