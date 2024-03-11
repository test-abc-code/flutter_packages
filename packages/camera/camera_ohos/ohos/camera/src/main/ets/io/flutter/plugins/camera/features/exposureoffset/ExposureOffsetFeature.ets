import { CameraFeature } from '../CameraFeature';

export class ExposureOffsetFeature extends CameraFeature<Number>{
  public getDebugName(): string {
    throw new Error('Method not implemented.');
  }

  public getValue(): Number {
    throw new Error('Method not implemented.');
  }

  public setValue(value: Number): void {
    throw new Error('Method not implemented.');
  }

  public checkIsSupported(): boolean {
    throw new Error('Method not implemented.');
  }
}