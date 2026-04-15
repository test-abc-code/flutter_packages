// Copyright (c) 2023 Hunan OpenValley Digital Industry Development Co., Ltd.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE_ODID file.

import web_webview from '@ohos.web.webview';
import router from '@ohos.router';
import { ValueType } from '@kit.ArkData';
import Log from '@ohos/flutter_ohos/src/main/ets/util/Log';
import { emitter } from '@kit.BasicServicesKit';
import promptAction from '@ohos.promptAction';

const TAG = 'InAppBrowser';

/**
 * InAppBrowser 组件
 * 用于在应用内显示网页内容的 WebView 组件
 * 支持通过 emitter 接收 closeWebView 事件关闭
 */
@Entry
@Component
export struct InAppBrowser {
  webviewController: web_webview.WebviewController = new web_webview.WebviewController();

  @State private url: string = '';
  @State private pageTitle: string = '加载中...';
  @State private progress: number = 0;
  @State private isLoading: boolean = true;
  @State private canGoBack: boolean = false;
  @State private canGoForward: boolean = false;

  private enableJavaScript: boolean = true;
  private enableDomStorage: boolean = true;
  private headers: Map<string, ValueType> = new Map();

  aboutToDisappear() {
    Log.d(TAG, 'aboutToDisappear');
    emitter.off("closeWebView");
  }

  aboutToAppear() {
    Log.d(TAG, 'aboutToAppear');
    
    let params = router.getParams() as Map<string, ValueType>;
    if (!params) {
      Log.e(TAG, 'No params provided');
      promptAction.showToast({ message: '未提供 URL 参数' });
      return;
    }

    this.url = params['url'] as string;
    Log.d(TAG, 'Loading URL: ' + this.url);

    let options = params['options'] as Map<string, ValueType>;
    if (options) {
      this.enableJavaScript = options['enableJavaScript'] as boolean ?? true;
      this.enableDomStorage = options['enableDomStorage'] as boolean ?? true;
      
      // 获取自定义 headers
      let optionsHeaders = options['headers'] as Map<string, ValueType>;
      if (optionsHeaders) {
        this.headers = optionsHeaders;
      }
    }

    // 订阅 closeWebView 事件
    emitter.once("closeWebView", () => {
      Log.d(TAG, 'Received closeWebView event, closing browser');
      router.back();
    });
  }

  /**
   * 更新导航按钮状态
   */
  private updateNavigationState() {
    try {
      this.canGoBack = this.webviewController.accessBackward();
      this.canGoForward = this.webviewController.accessForward();
    } catch (e) {
      Log.e(TAG, 'Error updating navigation state: ' + JSON.stringify(e));
    }
  }

  build() {
    Column() {
      // 标题栏
      Row() {
        // 返回按钮
        Button() {
          Image($r('app.media.icon'))
            .width(24)
            .height(24)
            .fillColor('#ff576b95')
        }
        .type(ButtonType.Circle)
        .backgroundColor(Color.Transparent)
        .width(40)
        .height(40)
        .onClick(() => {
          if (this.canGoBack) {
            this.webviewController.backward();
          } else {
            router.back();
          }
        })

        // 标题
        Text(this.pageTitle)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .layoutWeight(1)
          .margin({ left: 8, right: 8 })
          .textAlign(TextAlign.Center)

        // 关闭按钮
        Button() {
          Text('关闭')
            .fontSize(14)
            .fontColor('#ff576b95')
        }
        .type(ButtonType.Circle)
        .backgroundColor(Color.Transparent)
        .width(48)
        .height(40)
        .onClick(() => {
          router.back();
        })
      }
      .width('100%')
      .height(56)
      .padding({ left: 8, right: 8 })
      .backgroundColor('#f5f5f5')

      // 进度条
      if (this.isLoading) {
        Progress({ value: this.progress, total: 100, type: ProgressType.Linear })
          .width('100%')
          .height(2)
          .color('#ff576b95')
      }

      // WebView
      Web({ src: this.url, controller: this.webviewController })
        .width('100%')
        .layoutWeight(1)
        .javaScriptAccess(this.enableJavaScript)
        .domStorageAccess(this.enableDomStorage)
        .mixedMode(MixedMode.All)
        .onPageBegin(() => {
          Log.d(TAG, 'Page begin loading');
          this.isLoading = true;
          this.progress = 0;
        })
        .onPageEnd(() => {
          Log.d(TAG, 'Page finish loading');
          this.isLoading = false;
          this.progress = 100;
          this.updateNavigationState();
        })
        .onProgressChange((event) => {
          if (event) {
            this.progress = event.newProgress;
          }
        })
        .onTitleReceive((event) => {
          if (event && event.title) {
            this.pageTitle = event.title;
            Log.d(TAG, 'Page title: ' + event.title);
          }
        })
        .onErrorReceive((event) => {
          Log.e(TAG, 'WebView error: ' + JSON.stringify(event));
          this.isLoading = false;
          promptAction.showToast({ 
            message: '页面加载失败: ' + (event?.error.getErrorInfo() ?? '未知错误') 
          });
        })
        .onCommonDialog((event) => {
          // 处理 JavaScript 弹窗
          if (event) {
            return true;
          }
          return false;
        })

      // 底部导航栏
      Row() {
        // 后退按钮
        Button() {
          Image($r('app.media.icon'))
            .width(24)
            .height(24)
            .fillColor(this.canGoBack ? '#ff576b95' : '#cccccc')
        }
        .type(ButtonType.Circle)
        .backgroundColor(Color.Transparent)
        .width(48)
        .height(48)
        .enabled(this.canGoBack)
        .onClick(() => {
          if (this.canGoBack) {
            this.webviewController.backward();
          }
        })

        // 前进按钮
        Button() {
          Image($r('app.media.icon'))
            .width(24)
            .height(24)
            .fillColor(this.canGoForward ? '#ff576b95' : '#cccccc')
        }
        .type(ButtonType.Circle)
        .backgroundColor(Color.Transparent)
        .width(48)
        .height(48)
        .enabled(this.canGoForward)
        .onClick(() => {
          if (this.canGoForward) {
            this.webviewController.forward();
          }
        })

        // 刷新按钮
        Button() {
          Image($r('app.media.icon'))
            .width(24)
            .height(24)
            .fillColor('#ff576b95')
        }
        .type(ButtonType.Circle)
        .backgroundColor(Color.Transparent)
        .width(48)
        .height(48)
        .onClick(() => {
          this.webviewController.refresh();
        })

        // 在浏览器中打开
        Button() {
          Image($r('app.media.icon'))
            .width(24)
            .height(24)
            .fillColor('#ff576b95')
        }
        .type(ButtonType.Circle)
        .backgroundColor(Color.Transparent)
        .width(48)
        .height(48)
        .onClick(() => {
          // 在外部浏览器中打开当前页面
          // 通过 flutter 插件处理
        })
      }
      .width('100%')
      .height(56)
      .padding({ left: 16, right: 16 })
      .backgroundColor('#f5f5f5')
      .justifyContent(FlexAlign.SpaceAround)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#ffffff')
  }
}
