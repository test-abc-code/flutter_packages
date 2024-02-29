import {
  FlutterPlugin,
  FlutterPluginBinding
} from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/FlutterPlugin';

export default class CameraPlugin implements  FlutterPlugin{
  getUniqueClassName(): string {
    throw new Error('Method not implemented.');
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    throw new Error('Method not implemented.');
  }

  onDetachedFromEngine(binding: FlutterPluginBinding): void {
    throw new Error('Method not implemented.');
  }
}