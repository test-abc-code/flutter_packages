import { BinaryMessenger, EventChannel, JSONMethodCodec, MethodCall, TextureRegistry } from '@ohos/flutter_ohos';
import MethodChannel, {
  MethodCallHandler,
  MethodResult
} from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import { CameraUtils } from './CameraUtils';
import { BusinessError } from '@ohos.base';
import { Camera } from './Camera';

export class MethodCallHandlerImpl implements MethodCallHandler {
  private messenger: BinaryMessenger;
  private methodChannel: MethodChannel;
  private imageStreamChannel: EventChannel;
  private context: Context;
  private camera: Camera | null = null;

  constructor(context: Context, messenger: BinaryMessenger, textureRegistry: TextureRegistry) {
    this.context = context;
    this.messenger = messenger
    this.methodChannel = new MethodChannel(messenger, 'plugins.flutter.io/camera_ohos');
    this.imageStreamChannel = new EventChannel(messenger, 'plugins.flutter.io/camera_android/imageStream');
    this.methodChannel.setMethodCallHandler(this);
  }

  onMethodCall(call: MethodCall, result: MethodResult): void {
    console.error("camera_ohos :::  onMethodCall :::", call.method)
    switch (call.method) {
      case 'availableCameras':
        try {
          result.success(CameraUtils.getSupportedCameras(this.context))
        } catch (e) {
          this.handleException(e, result);
        }
        break;
      case 'create': {
        if (this.camera != null) {
          this.camera.close();
        }
        // 检查权限
      }
        break;
      case 'initialize': {
        if (this.camera != null) {
          try {
            this.camera.open();
            result.success(null)
          } catch (e) {
            this.handleException(e, result)
          }
        } else {
          result.error(
            "cameraNotFound",
            "Camera Not found. Please call the 'create' method before calling 'initialize",
            null);
        }
      }
        break;
      default:
        break;
    }
  }

  stopListening() {
    this.methodChannel.setMethodCallHandler(null);
  }

  handleException(error: Error, result: MethodResult) {
    result.error("CameraError", error.message, null);
  }
}