import {
  AbilityAware,
  AbilityPluginBinding,
  BinaryMessenger,
  JSONMessageCodec,
  JSONMethodCodec,
  TextureRegistry
} from '@ohos/flutter_ohos';
import {
  FlutterPlugin,
  FlutterPluginBinding
} from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/FlutterPlugin';
import MethodChannel, { MethodCallHandler } from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import { MethodCallHandlerImpl } from './MethodCallHandlerImpl';
import PlatformViewFactory from '@ohos/flutter_ohos/src/main/ets/plugin/platform/PlatformViewFactory';
import common from '@ohos.app.ability.common';
import "@ohos/flutter_ohos/src/main/ets/component/FlutterComponent"

export default class CameraPlugin implements FlutterPlugin, AbilityAware {
  private TAG: string = 'CameraPlugin';
  private flutterPluginBinding: FlutterPluginBinding | null = null;
  private methodCallHandler: MethodCallHandlerImpl | null = null;
  private methodChannel: MethodChannel | null = null;

  constructor() {
  }

  // registerWith(common:common.Context) {
  //   let plugin: CameraPlugin = new CameraPlugin();
  //   plugin.maybeStartListening();
  // }

  getUniqueClassName(): string {
    return this.TAG;
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    this.flutterPluginBinding = binding;
  }

  onDetachedFromEngine(binding: FlutterPluginBinding): void {
    this.flutterPluginBinding = null;
  }

  onAttachedToAbility(binding: AbilityPluginBinding): void {
    if (this.flutterPluginBinding != null) {
      this.maybeStartListening(this.flutterPluginBinding.getBinaryMessenger(), this.flutterPluginBinding.getTextureRegistry());
    }
  }

  onDetachedFromAbility(): void {
    if (this.methodCallHandler != null) {
      this.methodCallHandler.stopListening();
      this.methodCallHandler = null;
    }
  }

  maybeStartListening(messenger: BinaryMessenger, textureRegistry: TextureRegistry) {
    this.methodCallHandler = new MethodCallHandlerImpl(messenger,textureRegistry);
  }
}