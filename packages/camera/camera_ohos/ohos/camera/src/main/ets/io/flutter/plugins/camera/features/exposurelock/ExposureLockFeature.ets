import { camera } from '@kit.CameraKit';
import { CameraFeature } from '../CameraFeature';
import { CameraProperties } from '../../CameraProperties';
import { ExposureMode } from './ExposureMode';

export class ExposureLockFeature extends CameraFeature<camera.ExposureMode> {
  private currentSetting: camera.ExposureMode = camera.ExposureMode.EXPOSURE_MODE_AUTO;

  constructor(cameraProperties: CameraProperties) {
    super(cameraProperties)
  }

  public getDebugName(): string {
    return "ExposureLockFeature";
  }

  public getValue(): camera.ExposureMode {
    return this.currentSetting;
  }

  public setValue(value: camera.ExposureMode): void {
    this.currentSetting = value;
  }

  public checkIsSupported(): boolean {
    return true;
  }
}