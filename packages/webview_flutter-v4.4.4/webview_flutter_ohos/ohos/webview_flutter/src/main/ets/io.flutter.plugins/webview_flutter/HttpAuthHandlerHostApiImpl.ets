import { BinaryMessenger } from '@ohos/flutter_ohos';
import { HttpAuthHandlerHostApi } from './GeneratedOhosWebView';
import { InstanceManager } from './InstanceManager';

export class HttpAuthHandlerHostApiImpl extends HttpAuthHandlerHostApi {

  private binaryMessenger:BinaryMessenger ;

  private instanceManager:InstanceManager;

  constructor(binaryMessenger:BinaryMessenger, instanceManager:InstanceManager) {
    super()
    this.binaryMessenger = binaryMessenger;
    this.instanceManager = instanceManager;
  }

  useHttpAuthUsernamePassword(instanceId: number): boolean {
    return this.getHttpAuthHandlerInstance(instanceId).isHttpAuthInfoSaved()
  }

  cancel(instanceId: number): void {
    this.getHttpAuthHandlerInstance(instanceId).cancel()
  }

  proceed(instanceId: number, username: string, password: string): void {
    this.getHttpAuthHandlerInstance(instanceId).confirm(username, password)
  }

  private getHttpAuthHandlerInstance(instanceId: number): HttpAuthHandler{
    return this.instanceManager.getInstance(instanceId)
  }
}