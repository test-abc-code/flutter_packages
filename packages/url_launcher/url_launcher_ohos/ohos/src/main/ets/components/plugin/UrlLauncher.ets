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
import { BinaryMessenger } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BinaryMessenger';
import MessageCodec from '@ohos/flutter_ohos/src/main/ets/plugin/common/MessageCodec';
import BasicMessageChannel, { Reply } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BasicMessageChannel';
import Want from '@ohos.app.ability.Want';
import wantConstant from '@ohos.app.ability.wantConstant';
import fileuri from '@ohos.file.fileuri';
import { FlutterError, UrlLauncherApi, UrlLauncherApiCodec, WebViewOptions, wrapError } from './Messages';
import common from '@ohos.app.ability.common';
import Log from '@ohos/flutter_ohos/src/main/ets/util/Log';
import call from '@ohos.telephony.call';
import i18n from '@ohos.i18n';
import abilityAccessCtrl, { Permissions } from '@ohos.abilityAccessCtrl';
import bundleManager from '@ohos.bundle.bundleManager';
import router from '@ohos.router'
import promptAction from '@ohos.promptAction';
import { BusinessError } from '@kit.BasicServicesKit';
import { emitter } from '@kit.BasicServicesKit';

const TAG = 'UrlLauncher'

class SendMessageParams {
  telephone: string = '';
  telephoneFormat: string = '';
  contactName: string = '';
}

export class UrlLauncher implements UrlLauncherApi {
  static LAUNCH_TYPE_TEL: string = 'tel:';
  static LAUNCH_TYPE_WEB_HTTP: string = 'http:';
  static LAUNCH_TYPE_WEB_HTTPS: string = 'https:';
  static LAUNCH_TYPE_MAILTO: string = 'mailto:';
  static LAUNCH_TYPE_SMS: string = 'sms:';
  static LAUNCH_TYPE_FILE: string = 'file:';
  static LAUNCH_TYPE_APP_GALLERY: string = 'store:';

  static MMS_BUNDLE_NAME = "com.ohos.mms";
  static MMS_ABILITY_NAME = "com.ohos.mms.MainAbility";
  static MMS_ENTITIES = 'entity.system.home';
  static SMS_QUERY_BODY_REGEX: RegExp = /(?:^|&)body=([^&]*)/;

  private context: common.UIAbilityContext | null = null;

  constructor(ctx: common.UIAbilityContext | null = null) {
    this.context = ctx;
  }

  /**
   * 设置 Ability 上下文
   * 用于在 Ability 生命周期变化时更新 context
   * @param ctx Ability 上下文
   */
  setAbilityContext(ctx: common.UIAbilityContext | null): void {
    this.context = ctx;
  }

  /**
   * 获取当前 Ability 上下文
   * @returns Ability 上下文
   */
  getAbilityContext(): common.UIAbilityContext | null {
    return this.context;
  }

  getPermission() {
    let array: Array<Permissions> = [
      "ohos.permission.READ_MEDIA",
      "ohos.permission.WRITE_MEDIA",
      "ohos.permission.MEDIA_LOCATION",
      "ohos.permission.GET_BUNDLE_INFO",
      "ohos.permission.DISTRIBUTED_DATASYNC",
    ];

    let atManager = abilityAccessCtrl.createAtManager();
    //requestPermissionsFromUser会判断权限的授权状态来决定是否唤起弹窗
    atManager.requestPermissionsFromUser(this.context, array).then((data) => {
      Log.d(TAG, "data type:" + typeof (data));
      Log.d(TAG, "data:" + data);
      Log.d(TAG, "data permissions:" + data.permissions);
      Log.d(TAG, "data result:" + data.authResults);
    }, (err: Error) => {
      Log.e(TAG,'Failed to start ability', JSON.stringify(err));
    });
  }

  canLaunchUrl(url: string): boolean {
    let encodedUri = encodeURI(url);

    try {
      // 优先使用系统 API 检查 link 是否可打开（需要在 src/main/module.json5 的 querySchemes 中增加对应的头部信息，例如打开 "amapuri://route/plan/?did=xxx"，module.json5 的样例：{ "module": { "querySchemes": [ "amapuri" ] } }）
      if (bundleManager.canOpenLink(encodedUri)) {
        return true;
      }
    } catch (error) {
      // bundleManager.canOpenLink 对特定 scheme 会报 17700055 错误（如 sms、tel 等）
      // 这是预期行为，使用白名单作为兜底
      Log.d(TAG, 'canOpenLink error for scheme check: ', JSON.stringify(error));
    }

    // 白名单兜底：对于系统级 scheme，即使 bundleManager.canOpenLink 报错也认为可打开
    if (encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_TEL) ||
        encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_WEB_HTTP) ||
        encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_WEB_HTTPS) ||
        encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_MAILTO) ||
        encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_SMS) ||
        encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_FILE) ||
        encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_APP_GALLERY)) {
      return true;
    }

    return false;
  }

  launchUrl(url: string, headers: Map<string, string>): boolean {
    if (!this.canLaunchUrl(url)) {
      return false;
    }

    this.ensureContext();
    let encodedUri = encodeURI(url);
    Log.d(TAG, 'launchUrl. url:' + url + '  eurl:' + encodedUri);
    if (encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_TEL)) {
      return this.launchTel(url);
    } else if (encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_WEB_HTTP) ||
               encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_WEB_HTTPS)) {
      return this.launchWeb(url, headers);
    } else if (encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_MAILTO)) {
      return this.launchMail(url);
    } else if (encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_SMS)) {
      return this.launchSms(url);
    } else if (encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_FILE)) {
      return this.launchFile(url);
    } else if (encodedUri.startsWith(UrlLauncher.LAUNCH_TYPE_APP_GALLERY)) {
      return this.launchAppGallery(url);
    } else {
      return this.launchOther(url);
    }
  }

  format(number: string) {
    let regex: RegExp = new RegExp('/[\s]/g');
    let phoneNumber = number.replace(regex, '');
    let countryId = i18n.getSystemRegion();
    let phoneNumberFormat= new i18n.PhoneNumberFormat(countryId);
    let isNumberValid:boolean = phoneNumberFormat.isValidNumber(phoneNumber);
    let formatNumber = isNumberValid ? phoneNumberFormat.format(phoneNumber) : phoneNumber;
    return formatNumber;
  }

  launchSms(url: string): boolean {
    this.ensureContext();
    let smsUrl = this.parseUrl(url, UrlLauncher.LAUNCH_TYPE_SMS);
    let phoneNumber: string = '';
    let messageBody: string = '';

    let questionMarkIndex = smsUrl.indexOf('?');
    if (questionMarkIndex !== -1) {
      let queryString = smsUrl.substring(questionMarkIndex + 1);
      phoneNumber = smsUrl.substring(0, questionMarkIndex);
      let bodyMatch = queryString.match(UrlLauncher.SMS_QUERY_BODY_REGEX);
      if (bodyMatch) {
        try {
          messageBody = decodeURIComponent(bodyMatch[1]);
        } catch (e) {
          Log.e(TAG, 'decodeURIComponent failed for sms body, raw: ' + bodyMatch[1]);
          messageBody = bodyMatch[1];
        }
      }
    } else {
      phoneNumber = smsUrl;
    }
    let formatNum = this.format(phoneNumber);

    let msgParam = new SendMessageParams();
    msgParam.telephone = phoneNumber;
    msgParam.telephoneFormat = formatNum;

    let params = new Array<SendMessageParams>();
    params.push(msgParam);

    let actionData: ESObject = {};
    actionData.contactObjects = JSON.stringify(params);
    actionData.pageFlag = 'conversation';
    if (messageBody) {
      actionData.content = messageBody;
    }
    let str : Want = {
      'bundleName': UrlLauncher.MMS_BUNDLE_NAME,
      'abilityName': UrlLauncher.MMS_ABILITY_NAME,
      'parameters': actionData,
      'entities': [
        UrlLauncher.MMS_ENTITIES,
      ]
    };
    Log.i(TAG, 'jumpToMms want: %s', JSON.stringify(params));
    this.context!.startAbility(str).then(() => {
      Log.i(TAG, 'jumpToMms success.');
    }).catch((error: ESObject) => {
      Log.e(TAG, 'jumpToMms failed: %s', JSON.stringify(error));
    })
    return true
  }

  launchTel(url: string): boolean {
    Log.d(TAG, 'launchTel:' + url);
    let phoneNum = this.parseUrl(url, UrlLauncher.LAUNCH_TYPE_TEL + ':');
    call.makeCall(phoneNum).then(() => {
      Log.e(TAG, `launchTel success`);
    }).catch((err: ESObject) => {
      Log.e(TAG, `launchTel failed,  error: ${JSON.stringify(err)}`);
    })
    return true;
  }

  /**
   * 打开文件
   * 注意：鸿蒙平台仅支持应用沙箱路径下的文件
   * 文件必须位于应用的 filesDir 目录下，且需要通过 file:// 协议访问
   * 示例：file:///data/app/el2/100/base/{bundleName}/haps/entry/files/example.pdf
   * @param url 文件 URL
   * @returns 是否成功启动
   */
  launchFile(url: string): boolean {
    this.ensureContext();
    let fileUrl = this.parseUrl(url, UrlLauncher.LAUNCH_TYPE_FILE + '://');
    let fileName = url.substring(url.lastIndexOf('/') + 1);
    let filePath = this.context!.filesDir + '/' + fileName;

    // 检查文件是否存在
    try {
      // 将沙箱路径转换为uri
      let uriFromPath = fileuri.getUriFromPath(filePath);
      Log.d(TAG, 'launchFile:' + fileUrl + '  uriFromPath:' + uriFromPath);
      let want: Want = {
        flags: wantConstant.Flags.FLAG_AUTH_WRITE_URI_PERMISSION | wantConstant.Flags.FLAG_AUTH_READ_URI_PERMISSION,
        // 配置分享应用的隐式拉起规则
        action: 'ohos.want.action.viewData',
        uri: uriFromPath,
      }
      this.context!.startAbility(want)
        .then(() => {
          Log.i(TAG, 'launchFile succeeded.');
        })
        .catch((err: ESObject) => {
          Log.e(TAG, `launchFile failed, code is ${err.code}, message is ${err.message}`);
        });
      return true;
    } catch (error) {
      Log.e(TAG, 'launchFile error: file may not exist or path is invalid. ' + JSON.stringify(error));
      return false;
    }
  }

  launchWeb(url: string, headers: Map<string, string>): boolean {
    this.ensureContext();
    Log.d(TAG, 'launchWeb url:' + url);
    let params: Record<string, Object>  = {};

    for (let val of headers) {
      params[val[0]] = val[1]
    }

    let want: Want = {
      uri: url,
      parameters: params,
      entities: ['entity.system.browsable'],
      action: 'ohos.want.action.viewData',
    }
    try {
      this.context!.startAbility(want)
    } catch (e) {
      Log.e(TAG, 'launchWeb failed. err:' + JSON.stringify(e))
      return false
    }
    return true;
  }

  launchMail(url: string): boolean {
    this.ensureContext();
    let mailAddress = this.parseUrl(url, UrlLauncher.LAUNCH_TYPE_MAILTO + ':');
    let want: Want = {
      uri: mailAddress,
      action: 'ohos.want.action.sendToData',
    }
    try {
      this.context!.startAbility(want)
    } catch (e) {
      Log.e(TAG, 'launchMail failed. err:' + JSON.stringify(e))
      return false
    }
    return true;
  }

  /**
   * 跳转到应用商店详情页
   * 文档参考：https://developer.huawei.com/consumer/cn/doc/harmonyos-faqs/faqs-ability-kit#section42001122242
   * @param url
   * @returns
   */
  launchAppGallery(url: string): boolean {
    this.ensureContext();
    Log.d(TAG, 'launchAppGallery:' + url);
    //url 格式示范 store://appgallery.huawei.com/app/detail?id=C5765880207855137621
    let want: Want = {
      'action': 'ohos.want.action.appdetail',
      'uri': url,
    };
    try {
      this.context!.startAbility(want)
    } catch (e) {
      Log.e(TAG, 'launchAppGallery failed. err:' + JSON.stringify(e))
      return false
    }
    return true
  }

  launchOther(url: string): boolean {
    this.ensureContext();
    let want: Want = {
      uri: url,
    }
    try {
      this.context!.startAbility(want)
    } catch (e) {
      Log.e(TAG, 'launchOther failed. err:' + JSON.stringify(e))
      return false
    }
    return true;
  }

  parseUrl(url: string, prefix: string): string {
    if (url == null || url == undefined) {
      return ''
    }
    return url.replace(prefix, '');
  }

  /**
   * 确保 Ability 上下文可用
   * @throws FlutterError 当上下文不可用时抛出错误
   */
  private ensureContext(): void {
    if (this.context == null) {
      throw new FlutterError(
        "ACTIVITY_NOT_FOUND", "No Activity found to handle intent", null);
    }
  }

  /**
   * 在应用内 WebView 中打开 URL
   * 注意：需要在鸿蒙工程中创建 InAppBrowser 页面并配置路由
   * 使用方式：在 headers 中添加 'harmony_browser_page' 指定页面路径，如 'pages/InAppBrowser'
   * @param url 要打开的 URL
   * @param options WebView 配置选项
   * @returns 是否成功启动
   */
  openUrlInWebView(url: string, options: WebViewOptions): boolean {
    this.ensureContext();
    let headers = options.getHeaders();
    let my_header_key = headers.get('my_header_key');

    // 检查是否配置了浏览器页面路径
    if (!headers.has('harmony_browser_page')) {
      Log.e(TAG, 'openUrlInWebView failed: harmony_browser_page not found in headers');
      promptAction.showToast({
        message: '请在 launch 函数的 headers 参数中添加 harmony_browser_page 和对应的值，并在鸿蒙工程中增加对应的页面和配置路由',
        duration: 5000
      });
      return false;
    }

    let harmonyBrowserPage = headers.get('harmony_browser_page');
    Log.d(TAG, 'openUrlInWebView: url=' + url + ', page=' + harmonyBrowserPage);

    // 构建页面参数
    let params: Record<string, ESObject> = {
      'url': url,
      'options': options,
      'my_header_key': my_header_key
    };

    // 使用 router 跳转到应用内浏览器页面
    router.pushUrl({
      url: harmonyBrowserPage,
      params: params
    }).then(() => {
      Log.i(TAG, 'openUrlInWebView succeeded: ' + harmonyBrowserPage);
    }).catch((error: BusinessError) => {
      Log.e(TAG, 'openUrlInWebView failed: ' + harmonyBrowserPage + ', Error: ' + JSON.stringify(error));

      // 根据错误码给出具体提示
      let errorMessage = '';
      switch (error.code) {
        case 100002:
          errorMessage = harmonyBrowserPage + ' 页面不存在，或者没有在 main_pages.json 中声明';
          break;
        case 100003:
          errorMessage = '路由参数错误，请检查 params 格式';
          break;
        default:
          errorMessage = '打开页面失败: ' + error.message;
      }

      promptAction.showToast({
        message: errorMessage,
        duration: 5000
      });
    });

    return true;
  }

  closeWebView(): boolean {
      emitter.emit("closeWebView");
      return true
  }

  getCodec(): MessageCodec<ESObject> {
    return UrlLauncherApiCodec.INSTANCE;
  }

  setup(binaryMessenger: BinaryMessenger, api: UrlLauncherApi | null) {
    {
      if (binaryMessenger == null) {
        return;
      }
      let channel: BasicMessageChannel<ESObject> = new BasicMessageChannel<ESObject>(
        binaryMessenger, "dev.flutter.pigeon.UrlLauncherApi.canLaunchUrl", this.getCodec());
      Log.d(TAG, 'setup launchUrl')
      if (api != null && api != undefined) {
        Log.d(TAG, 'setMessageHandler')
        channel.setMessageHandler({
          onMessage(msg: ESObject, reply: Reply<ESObject>): void {
            let wrapped = new Array<Object>();
            let args = msg as Array<Object>;
            let urlArg = args[0] as string;
            try {
              let output = api.canLaunchUrl(urlArg);
              wrapped.push(output);
            } catch (err) {
              let errs = wrapError(err);
              wrapped = errs;
            }
            reply.reply(wrapped)
          }
        });
      } else {
        channel.setMessageHandler(null)
      }
    }
    {
      let channel = new BasicMessageChannel<Object>(
        binaryMessenger, "dev.flutter.pigeon.UrlLauncherApi.launchUrl", this.getCodec());
      Log.d(TAG, 'setup launchUrl')
      if (api != null && api != undefined) {
        Log.d(TAG, 'setMessageHandler')
        channel.setMessageHandler({
          onMessage(msg: ESObject, reply: Reply<ESObject>): void {
            let wrapped = new Array<Object>();
            let args = msg as Array<Object>;
            let urlArg = args[0] as string;
            let headersArg = args[1] as Map<string, string>;
            try {
              let output = api.launchUrl(urlArg, headersArg);
              wrapped.push(output);
            } catch (err) {
              let errs = wrapError(err);
              wrapped = errs;
            }
            reply.reply(wrapped)
          }
        });
      } else {
        channel.setMessageHandler(null)
      }
    }
    {
      let channel = new BasicMessageChannel<Object>(
        binaryMessenger, "dev.flutter.pigeon.UrlLauncherApi.openUrlInWebView", this.getCodec());
      Log.d(TAG, 'setup launchUrl')
      if (api != null && api != undefined) {
        Log.d(TAG, 'setMessageHandler')
        channel.setMessageHandler({
          onMessage(msg: ESObject, reply: Reply<ESObject>): void {
            let wrapped = new Array<Object>();
            let args = msg as Array<Object>;
            let urlArg = args[0] as string;
            let optionsArg = args[1] as WebViewOptions;
            try {
              let output = api.openUrlInWebView(urlArg, optionsArg);
              wrapped.push(output);
            } catch (err) {
              let errs = wrapError(err);
              wrapped = errs;
            }
            reply.reply(wrapped)
          }
        });
      } else {
        channel.setMessageHandler(null)
      }
    }
    {
      let channel = new BasicMessageChannel<Object>(
        binaryMessenger, "dev.flutter.pigeon.UrlLauncherApi.closeWebView", this.getCodec());
      Log.d(TAG, 'setup launchUrl')
      if (api != null && api != undefined) {
        Log.d(TAG, 'setMessageHandler')
        channel.setMessageHandler({
          onMessage(msg: ESObject, reply: Reply<ESObject>): void {
            let wrapped = new Array<Object>();
            try {
              let output = api.closeWebView();
              wrapped.push(output);
            } catch (err) {
              let errs = wrapError(err);
              wrapped = errs;
            }
            reply.reply(wrapped)
          }
        });
      } else {
        channel.setMessageHandler(null)
      }
    }
  }
}