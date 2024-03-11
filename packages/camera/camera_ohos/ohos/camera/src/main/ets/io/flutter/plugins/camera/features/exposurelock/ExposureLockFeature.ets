import { CameraProperties } from '../../CameraProperties';
import { CameraFeature } from '../CameraFeature';
import { ExposureMode } from './ExposureMode';

export class ExposureLockFeature extends CameraFeature<ExposureMode>{

  private currentSetting : ExposureMode = ExposureMode.auto;

  constructor(cameraProperties : CameraProperties ) {
    super(cameraProperties)
  }

  public getDebugName(): string {
    return "ExposureLockFeature";
  }

  public getValue(): ExposureMode {
    return this.currentSetting;
  }

  public setValue(value: ExposureMode): void {
    this.currentSetting = value;
  }

  public checkIsSupported(): boolean {
    return true;
  }

}