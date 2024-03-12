import { CameraProperties } from '../../CameraProperties';
import { CameraFeature } from '../CameraFeature';

export class ExposureOffsetFeature extends CameraFeature<Number>{

  private currentSetting : number = 0;

  constructor(cameraProperties : CameraProperties ) {
    super(cameraProperties)
  }

  public getDebugName(): string {
    return "ExposureOffsetFeature";
  }

  public getValue(): Number {
    return this.currentSetting;
  }

  public setValue(value: number): void {
    let stepSize = this.getExposureOffsetStepSize();
    this.currentSetting = value / stepSize;
  }

  public checkIsSupported(): boolean {
    return true;
  }

  public getMinExposureOffset()  : number{

    // todo
    return 0;
  }

  public getMaxExposureOffset() : number{

    // todo
    return 0;
  }

  public getExposureOffsetStepSize() : number{
    return super.cameraProperties.getControlAutoExposureCompensationStep();
  }
}