import { CameraFeature } from '../CameraFeature';
import { FlashMode } from './FlashMode';

export class FlashFeature extends CameraFeature<FlashMode>{
  public getDebugName(): string {
    throw new Error('Method not implemented.');
  }

  public getValue(): FlashMode {
    throw new Error('Method not implemented.');
  }

  public setValue(value: FlashMode): void {
    throw new Error('Method not implemented.');
  }

  public checkIsSupported(): boolean {
    throw new Error('Method not implemented.');
  }
}