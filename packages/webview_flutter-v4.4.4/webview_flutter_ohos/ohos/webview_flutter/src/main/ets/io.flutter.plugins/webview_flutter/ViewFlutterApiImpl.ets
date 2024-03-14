import { BinaryMessenger } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BinaryMessenger';
import { DVModel } from '@ohos/flutter_ohos/src/main/ets/view/DynamicView/dynamicView';
import { Reply, ViewFlutterApi } from './GeneratedOhosWebView';
import { InstanceManager } from './InstanceManager';

export class ViewFlutterApiImpl {

  private binaryMessenger: BinaryMessenger;

  private instanceManager: InstanceManager;

  private api: ViewFlutterApi;

  constructor(binaryMessenger: BinaryMessenger, instanceManager: InstanceManager) {
    this.binaryMessenger = binaryMessenger;
    this.instanceManager = instanceManager;
    this.api = new ViewFlutterApi(binaryMessenger);
  }

  create(instance: DVModel, callback: Reply<void>): void {
    if (!this.instanceManager.containsInstance(instance)) {
      this.api.create(this.instanceManager.addHostCreatedInstance(instance), callback);
    }
  }
}
