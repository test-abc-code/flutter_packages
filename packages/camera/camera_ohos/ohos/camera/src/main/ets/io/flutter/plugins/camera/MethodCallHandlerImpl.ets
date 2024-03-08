import { BinaryMessenger, EventChannel, JSONMethodCodec, MethodCall, TextureRegistry } from '@ohos/flutter_ohos';
import MethodChannel, {
  MethodCallHandler,
  MethodResult
} from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import { CameraUtils } from './CameraUtils';
import { BusinessError } from '@ohos.base';
import { Camera } from './Camera';
import { CameraPermissions } from './CameraPermissions';
import { promptAction } from '@kit.ArkUI';

export class MethodCallHandlerImpl implements MethodCallHandler {
  private context: Context;
  private messenger: BinaryMessenger;
  private cameraPermissions: CameraPermissions;
  private methodChannel: MethodChannel;
  private imageStreamChannel: EventChannel;
  private camera: Camera | null = null;

  constructor(
    context: Context,
    messenger: BinaryMessenger,
    cameraPermissions: CameraPermissions,
    textureRegistry: TextureRegistry) {
    this.context = context;
    this.messenger = messenger
    this.cameraPermissions = cameraPermissions;
    this.methodChannel = new MethodChannel(messenger, 'plugins.flutter.io/camera_ohos');
    this.imageStreamChannel = new EventChannel(messenger, 'plugins.flutter.io/camera_android/imageStream');
    this.methodChannel.setMethodCallHandler(this);
  }

  onMethodCall(call: MethodCall, result: MethodResult): void {
    console.error("camera_ohos---onMethodCall---call.method---", call.method)

    switch (call.method) {
      case 'availableCameras':
        try {
          result.success(CameraUtils.getSupportedCameras(this.context))
        } catch (e) {
          this.handleException(e, result);
        }
        break;
      case 'create': {
        console.error("camera_ohos---onMethodCall---create")
        if (this.camera != null) {
          this.camera.close();
        }
        // 检查权限
        this.cameraPermissions.requestPermissions(
          this.context,
          false,
          (errCode: string | null, errDesc: string | null) => {
            console.error("camera_ohos---onMethodCall---create---授权成功")
            if (errCode == null) {
              // 授权成功
            } else {
              // 授权拒绝
              console.error("camera_ohos---onMethodCall---create---授权拒绝")
              promptAction.showToast({ message: errDesc });
              result.error(errCode, errDesc, null);
            }
          }
        )
      }
        break;
      case 'initialize':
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
        break;
      case 'takePicture':
        if (this.camera != null) {
          this.camera.takePicture(result);
        }
        break;
      case 'prepareForVideoRecording':
        result.success(null);
        break;
      case 'startVideoRecording':
        if (this.camera != null) {
          this.camera.startVideoRecording();
        }
        break;
      case 'stopVideoRecording':
        if (this.camera != null) {
          this.camera.stopVideoRecording();
        }
        break;
      case 'pauseVideoRecording':
        this.camera?.pauseVideoRecording();
        break;
      case 'resumeVideoRecording':
        this.camera?.resumeVideoRecording();
        break;
      case 'setFlashMode':
        try {
          this.camera?.setFlashMode();
        } catch (e) {
          this.handleException(e, result);
        }
        break;
      case 'setExposureMode':
        try {
          this.camera?.setExposureMode();
        } catch (e) {
          this.handleException(e, result);
        }
        break;
      case 'setExposurePoint':
        try {
          this.camera?.setExposurePoint();
        } catch (e) {
          this.handleException(e, result);
        }
        break;
      case 'getMinExposureOffset':
        try {
          result.success(this.camera?.getMinExposureOffset());
        } catch (e) {
          this.handleException(e, result);
        }
        break;
      case 'getMaxExposureOffset':
        try {
          result.success(this.camera?.getMaxExposureOffset());
        } catch (e) {
          this.handleException(e, result);
        }
        break;
      case 'getExposureOffsetStepSize':
        try {
          result.success(this.camera?.getExposureOffsetStepSize());
        } catch (e) {
          this.handleException(e, result);
        }
        break;
      case 'setExposureOffset':
        try {
          this.camera?.setExposureOffset(result);
        } catch (e) {
          this.handleException(e, result);
        }
        break;
      case 'setFocusMode':
        try {
          this.camera?.setFocusMode(result);
        } catch (e) {
          this.handleException(e, result);
        }
        break;
      case 'setFocusPoint':
        try {
          this.camera?.setFocusPoint(result);
        } catch (e) {
          this.handleException(e, result);
        }
        break;
      case 'startImageStream':

        break;
      case 'stopImageStream':

        break;
      case 'getMaxZoomLevel':

        break;
      case 'getMinZoomLevel':

        break;
      case 'setZoomLevel':

        break;
      case 'lockCaptureOrientation':

        break;
      case 'unlockCaptureOrientation':

        break;
      case 'pausePreview':

        break;
      case 'resumePreview':

        break;
      case 'setDescriptionWhileRecording':

        break;
      case 'dispose':
        if (this.camera != null) {
          this.camera.dispose();
        }
        break;
      default:
        result.notImplemented();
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