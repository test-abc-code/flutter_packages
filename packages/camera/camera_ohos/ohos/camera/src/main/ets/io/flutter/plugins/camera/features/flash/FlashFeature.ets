import { CameraProperties } from '../../CameraProperties';
import { CameraFeature } from '../CameraFeature';
import { FlashMode } from './FlashMode';

export class FlashFeature extends CameraFeature<FlashMode>{

  private currentSetting : FlashMode  = FlashMode.auto;

  constructor(cameraProperties : CameraProperties ) {
    super(cameraProperties)
  }

  public getDebugName(): string {
    return "FlashFeature";
  }

  public getValue(): FlashMode {
    return this.currentSetting;
  }

  public setValue(value: FlashMode): void {
    this.currentSetting = value;
  }

  public checkIsSupported(): boolean {
    let available = super.cameraProperties.getFlashInfoAvailable()
    return available != null && available;
  }
}