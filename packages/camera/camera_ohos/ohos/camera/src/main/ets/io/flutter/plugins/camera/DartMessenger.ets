import { MethodChannel, PlatformChannel } from '@ohos/flutter_ohos';
// import { DeviceOrientation } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/systemchannels/PlatformChannel'; 这里要修改flutter_engine代码，没有export出来
import { BinaryMessageHandler, BinaryMessenger } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BinaryMessenger';
import { HashMap } from '@kit.ArkTS';
import { CameraUtils } from './CameraUtils';
import { MethodResult } from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';

enum DeviceOrientation {
  PORTRAIT_UP = "DeviceOrientation.portraitUp",
  PORTRAIT_DOWN = "DeviceOrientation.portraitDown",
  LANDSCAPE_LEFT = "DeviceOrientation.landscapeLeft",
  LANDSCAPE_RIGHT = "DeviceOrientation.landscapeRight",
}

enum DeviceEventType {
  ORIENTATION_CHANGED = "orientation_changed",
}

enum CameraEventType {
  ERROR = "error",
  CLOSING = "camera_closing",
  INITIALIZED = "initialized",

}

export class DartMessenger {
  private handler: Function; // 这里是Handler类型，ohos上handler怎么实现还不知道，待完善
  cameraChannel: MethodChannel;
  deviceChannel: MethodChannel;

  constructor(messenger: BinaryMessenger, cameraId: Number, handler: Function) {
    this.cameraChannel =
      new MethodChannel(messenger, "plugins.flutter.io/camera_ohos/camera" + cameraId);
    this.deviceChannel = new MethodChannel(messenger, "plugins.flutter.io/camera_ohos/fromPlatform");
    this.handler = handler;
  }

  sendDeviceOrientationChangeEvent(orientation: DeviceOrientation) {
    const args: HashMap<String, Object> = new HashMap();
    args.set('orientation', CameraUtils.serializeDeviceOrientation(orientation));
    this.sendDeviceEvent(DeviceEventType.ORIENTATION_CHANGED, args);
  }

  sendCameraInitializedEvent() {

  }

  sendCameraClosingEvent() {
    this.sendCameraEvent(CameraEventType.CLOSING);
  }

  sendCameraErrorEvent(description?: string) {
    const args: HashMap<String, Object> = new HashMap();
    if (description) {
      args.set('description', description);
    }
    this.sendCameraEvent(CameraEventType.ERROR, args);
  }

  sendCameraEvent(eventType: CameraEventType, args: HashMap<String, Object> = new HashMap()) {
    if (this.cameraChannel == null) {
      return;
    }
  }

  sendDeviceEvent(eventType: DeviceEventType, args: HashMap<String, Object> = new HashMap()) {
    if (this.deviceChannel == null) {
      return;
    }
  }

  finish(result: MethodResult, payload?: Object) {

  }

  public error(
    result: MethodResult,
    errorCode: string,
    errorMessage?: string,
    errorDetails?: Object) {
    result.error(errorCode, errorMessage, errorDetails);
  }
}