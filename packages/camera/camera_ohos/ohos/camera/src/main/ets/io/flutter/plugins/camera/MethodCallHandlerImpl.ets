import { HashMap } from '@kit.ArkTS';
import { promptAction } from '@kit.ArkUI';
import UIAbility from '@ohos.app.ability.UIAbility';
import { BinaryMessenger, EventChannel, JSONMethodCodec, MethodCall, TextureRegistry } from '@ohos/flutter_ohos';
import MethodChannel, {
  MethodCallHandler,
  MethodResult
} from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import { CameraUtils } from './CameraUtils';
import { Camera } from './Camera';
import { CameraPermissions } from './CameraPermissions';
import { SurfaceTextureEntry } from '@ohos/flutter_ohos/src/main/ets/view/TextureRegistry';
import { DartMessenger } from './DartMessenger';
import { ResolutionPreset, ResolutionPreset_valueOf } from './types/ResolutionPreset';
import { CameraPropertiesImpl } from './CameraPropertiesImpl';
import { CameraProperties } from './CameraProperties';
import { CameraFeatureFactoryImpl } from './features/CameraFeatureFactoryImpl';

function handleException(error: Error, result: MethodResult) {
  result.error("CameraError", error.message, null);
}

export class MethodCallHandlerImpl implements MethodCallHandler {
  private ability: UIAbility;
  private context: Context;
  private messenger: BinaryMessenger;
  private cameraPermissions: CameraPermissions;
  private textureRegistry: TextureRegistry;
  private methodChannel: MethodChannel;
  private imageStreamChannel: EventChannel;
  private camera: Camera | null = null;

  constructor(
    ability: UIAbility,
    messenger: BinaryMessenger,
    cameraPermissions: CameraPermissions,
    textureRegistry: TextureRegistry) {
    this.ability = ability;
    this.context = ability.context;
    this.messenger = messenger
    this.cameraPermissions = cameraPermissions;
    this.textureRegistry = textureRegistry;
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
          handleException(e, result);
        }
        break;
      case 'create': {
        this.camera?.close();
        // 检查权限
        this.cameraPermissions.requestPermissions(
          this.context,
          false,
          (errCode: string | null, errDesc: string | null) => {
            if (errCode == null) {
              console.error("camera_ohos---create---授权成功")
              try {
                this.instantiateCamera(call, result);
              } catch (e) {
                handleException(e, result);
              }
            } else {
              console.error("camera_ohos---create---授权拒绝")
              promptAction.showToast({ message: errDesc });
              result.error(errCode, errDesc, null);
            }
          }
        )
      }
        break;
      case 'initialize':
        console.error("camera_ohos---initialize---", JSON.stringify(call))
        if (this.camera != null) {
          try {
            this.camera.open(call.argument('imageFormatGroup'));
            result.success(null)
          } catch (e) {
            handleException(e, result)
          }
        } else {
          result.error(
            "cameraNotFound",
            "Camera Not found. Please call the 'create' method before calling 'initialize",
            null);
        }
        break;
      case 'takePicture':
        this.camera?.takePicture(result);
        break;
      case 'prepareForVideoRecording':
        result.success(null);
        break;
      case 'startVideoRecording':
        this.camera?.startVideoRecording(result, this.imageStreamChannel);
        break;
      case 'stopVideoRecording':
        this.camera?.stopVideoRecording(result);
        break;
      case 'pauseVideoRecording':
        this.camera?.pauseVideoRecording(result);
        break;
      case 'resumeVideoRecording':
        this.camera?.resumeVideoRecording(result);
        break;
      case 'setFlashMode':
        try {
          this.camera?.setFlashMode();
        } catch (e) {
          handleException(e, result);
        }
        break;
      case 'setExposureMode':
        try {
          this.camera?.setExposureMode();
        } catch (e) {
          handleException(e, result);
        }
        break;
      case 'setExposurePoint':
        try {
          this.camera?.setExposurePoint();
        } catch (e) {
          handleException(e, result);
        }
        break;
      case 'getMinExposureOffset':
        try {
          result.success(this.camera?.getMinExposureOffset());
        } catch (e) {
          handleException(e, result);
        }
        break;
      case 'getMaxExposureOffset':
        try {
          result.success(this.camera?.getMaxExposureOffset());
        } catch (e) {
          handleException(e, result);
        }
        break;
      case 'getExposureOffsetStepSize':
        try {
          result.success(this.camera?.getExposureOffsetStepSize());
        } catch (e) {
          handleException(e, result);
        }
        break;
      case 'setExposureOffset':
        try {
          this.camera?.setExposureOffset(result);
        } catch (e) {
          handleException(e, result);
        }
        break;
      case 'setFocusMode':
        try {
          this.camera?.setFocusMode(result);
        } catch (e) {
          handleException(e, result);
        }
        break;
      case 'setFocusPoint':
        try {
          this.camera?.setFocusPoint(result);
        } catch (e) {
          handleException(e, result);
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
        try {
          let cameraName: string = call.argument('cameraName');
          let cameraProperties: CameraProperties =
            new CameraPropertiesImpl(cameraName, CameraUtils.getCameraManager(this.context));
          this.camera?.setDescriptionWhileRecording(result, cameraProperties);
        } catch (e) {
          handleException(e, result);
        }
        break;
      case 'dispose':
        this.camera?.dispose();
        result.success(null);
        break;
      default:
        result.notImplemented();
        break;
    }
  }

  stopListening() {
    this.methodChannel.setMethodCallHandler(null);
  }

  instantiateCamera(call: MethodCall, result: MethodResult) {
    let cameraName: string = call.argument('cameraName');
    let preset: string = call.argument('resolutionPreset');
    let enableAudio: boolean = call.argument('enableAudio');

    const flutterSurfaceTexture: SurfaceTextureEntry =
      this.textureRegistry.createSurfaceTexture();
    const dartMessenger: DartMessenger =
      new DartMessenger(
        this.messenger, flutterSurfaceTexture.getTextureId(), () => {
      });
    const cameraProperties: CameraProperties =
      new CameraPropertiesImpl(cameraName, CameraUtils.getCameraManager(this.context));
    const resolutionPreset: ResolutionPreset = ResolutionPreset_valueOf(preset);

    this.camera =
      new Camera(
        this.ability,
        flutterSurfaceTexture,
        new CameraFeatureFactoryImpl(),
        dartMessenger,
        cameraProperties,
        resolutionPreset,
        enableAudio);

    const reply: HashMap<String, Object> = new HashMap();
    reply.set('cameraId', flutterSurfaceTexture.getTextureId());
    result.success(reply);
  }
}