import { BinaryMessenger } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BinaryMessenger';
import { CustomViewCallback } from './CustomViewCallbackFlutterApiImpl';
import { CustomViewCallbackHostApi } from './GeneratedOhosWebView';
import { InstanceManager } from './InstanceManager';

export class CustomViewCallbackHostApiImpl extends CustomViewCallbackHostApi {

  private binaryMessenger:BinaryMessenger ;

  private instanceManager:InstanceManager;

  constructor(binaryMessenger:BinaryMessenger, instanceManager:InstanceManager) {
    super()
    this.binaryMessenger = binaryMessenger;
    this.instanceManager = instanceManager;
  }


  onCustomViewHidden(identifier: number): void {
    this.getCustomViewCallbackInstance(identifier).onCustomViewHidden()
  }

  private getCustomViewCallbackInstance(identifier: number): CustomViewCallback{
    return this.instanceManager.getInstance(identifier)
  }
}
