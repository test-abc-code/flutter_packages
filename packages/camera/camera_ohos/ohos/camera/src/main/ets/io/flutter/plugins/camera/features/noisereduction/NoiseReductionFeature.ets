import { CameraFeature } from '../CameraFeature';
import { NoiseReductionMode } from './NoiseReductionMode';

export class NoiseReductionFeature extends CameraFeature<NoiseReductionMode>{
  public getDebugName(): string {
    throw new Error('Method not implemented.');
  }

  public getValue(): NoiseReductionMode {
    throw new Error('Method not implemented.');
  }

  public setValue(value: NoiseReductionMode): void {
    throw new Error('Method not implemented.');
  }

  public checkIsSupported(): boolean {
    throw new Error('Method not implemented.');
  }
}