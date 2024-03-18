import { CameraProperties } from '../../CameraProperties';
import { CameraFeature } from '../CameraFeature';
import camera from '@ohos.multimedia.camera';
import { CameraUtils } from '../../CameraUtils';

export class ExposureOffsetFeature extends CameraFeature<Number> {
  private currentSetting: number = 0;

  constructor(cameraProperties: CameraProperties) {
    super(cameraProperties)
  }

  public getDebugName(): string {
    return "ExposureOffsetFeature";
  }

  public getValue(): Number {
    return this.currentSetting;
  }

  public checkIsSupported(): boolean {
    return true;
  }

  public setValue(value: number, captureSession: camera.CaptureSession): void {
    let stepSize = this.getExposureOffsetStepSize(captureSession);
    this.currentSetting = value / stepSize;
  }


  public getMinExposureOffset(captureSession: camera.CaptureSession): number {
    return CameraUtils.getMinExposureBias(captureSession);
  }

  public getMaxExposureOffset(captureSession: camera.CaptureSession): number {
    return CameraUtils.getMaxExposureBias(captureSession);
  }

  public getExposureOffsetStepSize(captureSession: camera.CaptureSession): number {
    return CameraUtils.getExposureBiasStep(captureSession);
  }
}