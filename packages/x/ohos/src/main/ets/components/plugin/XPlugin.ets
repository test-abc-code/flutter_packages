import {
  FlutterPlugin,
  FlutterPluginBinding,
  MethodCall,
  MethodCallHandler,
  MethodChannel,
  MethodResult,
  PluginRegistry,
} from '@ohos/flutter_ohos';

import { hilog } from '@kit.PerformanceAnalysisKit';

import deviceInfo from '@ohos.deviceInfo'; // 导入设备信息模块

/** XPlugin **/
export default class XPlugin implements FlutterPlugin, MethodCallHandler {
  private channel: MethodChannel | null = null;

  constructor() {
  }

  getUniqueClassName(): string {
    return "XPlugin"
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    console.log("onAttachedToEngine");
    this.channel = new MethodChannel(binding.getBinaryMessenger(), 'x');
    this.channel.setMethodCallHandler(this)
  }

  onDetachedFromEngine(binding: FlutterPluginBinding): void {
    if (this.channel != null) {
      this.channel.setMethodCallHandler(null)
    }
  }

  onMethodCall(call: MethodCall, result: MethodResult): void {
    console.log("onMethodCall" + call.method);
    if (call.method == "getPlatformVersion") {
      const platformVersion = deviceInfo.osFullName;
      result.success(platformVersion)
    } else {
      result.notImplemented()
    }
  }
}