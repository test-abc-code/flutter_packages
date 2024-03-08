import { MethodResult } from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import { SurfaceTextureEntry } from '@ohos/flutter_ohos/src/main/ets/view/TextureRegistry';
import { CameraFeatureFactory } from './features/CameraFeatureFactory';
import { DartMessenger } from './DartMessenger';
import { CameraProperties } from './CameraProperties';
import { ResolutionPreset } from './types/ResolutionPreset';

export class Camera {
  constructor(
    context: Context,
    flutterTexture: SurfaceTextureEntry,
    cameraFeatureFactory: CameraFeatureFactory,
    dartMessenger: DartMessenger,
    cameraProperties: CameraProperties,
    resolutionPreset: ResolutionPreset,
    enableAudio: boolean
  ) {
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