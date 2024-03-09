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

export class Camera implements CameraCaptureStateListener, ImageReader.OnImageAvailableListener {
  private static TAG: string = 'Camera';
  private static supportedImageFormats: HashMap<string, number>;
  static {
    Camera.supportedImageFormats = new HashMap<string, number>();

    Camera.supportedImageFormats.set("yuv420", ImageFormat.YUV_420_888);
    Camera.supportedImageFormats.set("jpeg", ImageFormat.JPEG);
    Camera.supportedImageFormats.set("nv21", ImageFormat.NV21);
  }

  cameraFeatures: CameraFeatures;
  private imageFormatGroup: string;
  private videoRenderer: VideoRenderer;
  private initialCameraFacing: number;
  private flutterTexture: SurfaceTextureEntry;
  private resolutionPreset: ResolutionPreset;
  private enableAudio: boolean;
  private applicationContext: Context;
  dartMessenger: DartMessenger;
  private cameraProperties: CameraProperties;
  private cameraFeatureFactory: CameraFeatureFactory;
  private ability: Ability;
  private cameraCaptureCallback: CameraCaptureCallback;
  backgroundHandler: Function;
  private backgroundHandlerThread: Function;
  cameraDevice: CameraDeviceWrapper;
  captureSession: CameraCaptureSession;
  private pictureImageReader: ImageReader;
  imageStreamReader: ImageStreamReader;
  previewRequestBuilder: CaptureRequest.Builder;
  private mediaRecorder: MediaRecorder;
  recordingVideo: boolean;
  private pausedPreview: boolean;
  private captureFile: File;
  private captureTimeouts: CaptureTimeoutsWrapper;
  private captureProps: CameraCaptureProperties;
  flutterResult: MethodChannel.Result;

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

  onConverged(): void {
    throw new Error('Method not implemented.');
  }

  onPrecapture(): void {
    throw new Error('Method not implemented.');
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

  open() {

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