import taskpool from '@ohos.taskpool';
import { HashMap } from '@kit.ArkTS';
import { MethodChannel } from '@ohos/flutter_ohos';
import { MethodResult } from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import { BinaryMessenger } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BinaryMessenger';
import { CameraUtils } from './CameraUtils';
import { FocusMode } from './features/autofocus/FocusMode';
import { ExposureMode } from './features/exposurelock/ExposureMode';
import assertFalse from '@ohos/hypium/src/main/module/assert/assertFalse';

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
  cameraChannel: MethodChannel;
  deviceChannel: MethodChannel;

  constructor(messenger: BinaryMessenger, cameraId: Number) {
    this.cameraChannel =
      new MethodChannel(messenger, "plugins.flutter.io/camera_ohos/camera" + cameraId);
    this.deviceChannel = new MethodChannel(messenger, "plugins.flutter.io/camera_ohos/fromPlatform");
  }

  sendDeviceOrientationChangeEvent(orientation: DeviceOrientation) {
    const args: HashMap<String, Object> = new HashMap();
    args.set('orientation', CameraUtils.serializeDeviceOrientation(orientation));
    this.sendDeviceEvent(DeviceEventType.ORIENTATION_CHANGED, args);
  }

  sendCameraInitializedEvent(
    previewWidth: number,
    previewHeight: number,
    exposureMode: ExposureMode,
    focusMode: FocusMode,
    exposurePointSupported: boolean,
    focusPointSupported: boolean) {
    assertFalse(previewWidth == null);
    assertFalse(previewHeight == null);
    assertFalse(exposureMode == null);
    assertFalse(focusMode == null);
    assertFalse(exposurePointSupported == null);
    assertFalse(focusPointSupported == null);

    let args: HashMap<String, Object> = new HashMap();
    args.set("previewWidth", previewWidth);
    args.set("previewHeight", previewHeight);
    args.set("exposureMode", exposureMode);
    args.set("focusMode", focusMode);
    args.set("exposurePointSupported", exposurePointSupported);
    args.set("focusPointSupported", focusPointSupported);
    this.sendCameraEvent(CameraEventType.INITIALIZED, args);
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
    taskpool.execute(() => this.cameraChannel.invokeMethod(eventType, args));
  }

  sendDeviceEvent(eventType: DeviceEventType, args: HashMap<String, Object> = new HashMap()) {
    if (this.deviceChannel == null) {
      return;
    }

    taskpool.execute(() => this.deviceChannel.invokeMethod(eventType, args));
  }

  finish(result: MethodResult, payload?: Object) {
    taskpool.execute(() => result.success(payload));
  }

  public error(
    result: MethodResult,
    errorCode: string,
    errorMessage?: string,
    errorDetails?: Object) {
    taskpool.execute(() => result.error(errorCode, errorMessage, errorDetails));
  }
}