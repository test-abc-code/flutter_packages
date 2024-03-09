import { MethodResult } from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import { SurfaceTextureEntry } from '@ohos/flutter_ohos/src/main/ets/view/TextureRegistry';
import { CameraFeatureFactory } from './features/CameraFeatureFactory';
import { DartMessenger } from './DartMessenger';
import { CameraProperties } from './CameraProperties';
import { ResolutionPreset, ResolutionPreset_valueOf } from './types/ResolutionPreset';
import UIAbility from '@ohos.app.ability.UIAbility';
import { CameraCaptureCallback, CameraCaptureStateListener } from './CameraCaptureCallback';
import { HashMap } from '@kit.ArkTS';
import { CameraFeatures } from './features/CameraFeatures';
import Ability from '@ohos.app.ability.Ability';
import { CaptureTimeoutsWrapper } from './types/CaptureTimeoutsWrapper';
import { CameraCaptureProperties } from './types/CameraCaptureProperties';
import image from '@ohos.multimedia.image';
import { ResolutionFeature } from './features/resolution/ResolutionFeature';
import camera from '@ohos.multimedia.camera';
import { CameraUtils } from './CameraUtils';


const supportedImageFormats = () => {
  const supportedImageFormats: HashMap<string, image.ImageFormat> = new HashMap();
  supportedImageFormats.set("ycbr422sp", image.ImageFormat.YCBCR_422_SP);
  supportedImageFormats.set("jpeg", image.ImageFormat.JPEG);
  return supportedImageFormats;
}

export class Camera implements CameraCaptureStateListener {
  private static TAG: string = 'Camera';
  cameraFeatures: CameraFeatures;
  private imageFormatGroup: string | null = null;
  // private videoRenderer: VideoRenderer;
  // private initialCameraFacing: number;
  private flutterTexture: SurfaceTextureEntry;
  private resolutionPreset: ResolutionPreset;
  private enableAudio: boolean;
  private applicationContext: Context;
  dartMessenger: DartMessenger;
  private cameraProperties: CameraProperties;
  private cameraFeatureFactory: CameraFeatureFactory;
  private ability: Ability;
  private cameraCaptureCallback: CameraCaptureCallback;
  // backgroundHandler: Function;
  // private backgroundHandlerThread: Function;
  // cameraDevice: CameraDeviceWrapper;
  // captureSession: CameraCaptureSession;
  // private pictureImageReader: ImageReader;
  // imageStreamReader: ImageStreamReader;
  // previewRequestBuilder: CaptureRequest.Builder;
  // private mediaRecorder: MediaRecorder;
  // recordingVideo: boolean;
  // private pausedPreview: boolean;
  // private captureFile: File;
  private captureTimeouts: CaptureTimeoutsWrapper;
  private captureProps: CameraCaptureProperties;

  // flutterResult: MethodChannel.Result;

  constructor(
    ability: UIAbility,
    flutterTexture: SurfaceTextureEntry,
    cameraFeatureFactory: CameraFeatureFactory,
    dartMessenger: DartMessenger,
    cameraProperties: CameraProperties,
    resolutionPreset: ResolutionPreset,
    enableAudio: boolean
  ) {
    if (ability == null) {
      throw new Error('No Ability available!');
    }

    this.ability = ability;
    this.enableAudio = enableAudio;
    this.flutterTexture = flutterTexture;
    this.dartMessenger = dartMessenger;
    this.applicationContext = ability.context;
    this.cameraProperties = cameraProperties;
    this.cameraFeatureFactory = cameraFeatureFactory;
    this.resolutionPreset = resolutionPreset;
    this.cameraFeatures =
      CameraFeatures.init(
        cameraFeatureFactory, cameraProperties, ability, dartMessenger, resolutionPreset);

    // Create capture callback.
    this.captureTimeouts = new CaptureTimeoutsWrapper(3000, 3000);
    this.captureProps = new CameraCaptureProperties();
    this.cameraCaptureCallback = CameraCaptureCallback.create(this, this.captureTimeouts, this.captureProps);

    // startBackgroundThread();
  }

  public onConverged(): void {
  }

  public onPrecapture(): void {
  }

  private prepareMediaRecorder() {

  }

  public open(imageFormatGroup: string) {
    this.imageFormatGroup = imageFormatGroup;
    const resolutionFeature: ResolutionFeature = this.cameraFeatures.getResolution();

    if (!resolutionFeature.checkIsSupported()) {
      this.dartMessenger.sendCameraErrorEvent(
        "Camera with name \""
          + this.cameraProperties.getCameraName()
          + "\" is not supported by this plugin.");
      return;
    }


    const cameraManager: camera.CameraManager = CameraUtils.getCameraManager(this.applicationContext);
  }

  dispose() {
    throw new Error('Method not implemented.');
  }

  setFocusPoint(result: MethodResult) {
    throw new Error('Method not implemented.');
  }

  setFocusMode(result: MethodResult) {
    throw new Error('Method not implemented.');
  }

  setExposureOffset(result: MethodResult) {
    throw new Error('Method not implemented.');
  }

  setExposurePoint() {
    throw new Error('Method not implemented.');
  }

  setExposureMode() {
    throw new Error('Method not implemented.');
  }

  setFlashMode() {
    throw new Error('Method not implemented.');
  }

  resumeVideoRecording() {
    throw new Error('Method not implemented.');
  }

  pauseVideoRecording() {
    throw new Error('Method not implemented.');
  }

  stopVideoRecording() {
    throw new Error('Method not implemented.');
  }

  getMinExposureOffset() {
    throw new Error('Method not implemented.');
  }

  getMaxExposureOffset() {
    throw new Error('Method not implemented.');
  }

  getExposureOffsetStepSize() {
    throw new Error('Method not implemented.');
  }

  takePicture(result: MethodResult) {

  }

  startVideoRecording() {
    throw new Error('Method not implemented.');
  }

  close() {
    console.error("camera_ohos ::: Camera close :::");

  }
}