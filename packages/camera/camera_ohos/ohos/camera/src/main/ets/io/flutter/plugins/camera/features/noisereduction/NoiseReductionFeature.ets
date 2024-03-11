import { CameraProperties } from '../../CameraProperties';
import { CameraFeature } from '../CameraFeature';
import { NoiseReductionMode } from './NoiseReductionMode';

export class NoiseReductionFeature extends CameraFeature<NoiseReductionMode>{

  private currentSetting : NoiseReductionMode = NoiseReductionMode.fast;

  constructor(cameraProperties : CameraProperties ) {
    super(cameraProperties)
  }

  public getDebugName(): string {
    return "NoiseReductionFeature";
  }

  public getValue(): NoiseReductionMode {
    return this.currentSetting;
  }

  public setValue(value: NoiseReductionMode): void {
    this.currentSetting = value;
  }

  public checkIsSupported(): boolean {
    let modes = super.cameraProperties.getAvailableNoiseReductionModes();
    return modes != null && modes.length > 0;
  }
}