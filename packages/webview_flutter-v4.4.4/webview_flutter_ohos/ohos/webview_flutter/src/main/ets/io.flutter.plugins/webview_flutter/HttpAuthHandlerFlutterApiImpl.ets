import { BinaryMessenger } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BinaryMessenger';
import {  HttpAuthHandlerFlutterApi, Reply } from './GeneratedOhosWebView';
import { InstanceManager } from './InstanceManager';

export class HttpAuthHandlerFlutterApiImpl {

  private binaryMessenger: BinaryMessenger;

  private instanceManager: InstanceManager;

  private api: HttpAuthHandlerFlutterApi;

  constructor(binaryMessenger: BinaryMessenger, instanceManager: InstanceManager) {
    this.binaryMessenger = binaryMessenger;
    this.instanceManager = instanceManager;
    this.api = new HttpAuthHandlerFlutterApi(binaryMessenger);
  }

  create(instance: HttpAuthHandler, callback: Reply<void>): void {
    if (!this.instanceManager.containsInstance(instance)) {
      this.api.create(this.instanceManager.addHostCreatedInstance(instance), callback);
    }
  }
}