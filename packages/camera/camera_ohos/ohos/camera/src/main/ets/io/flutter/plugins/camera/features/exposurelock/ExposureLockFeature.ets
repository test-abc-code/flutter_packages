import { CameraFeature } from '../CameraFeature';
import { ExposureMode } from './ExposureMode';

export class ExposureLockFeature extends CameraFeature<ExposureMode>{
  public getDebugName(): string {
    throw new Error('Method not implemented.');
  }

  public getValue(): ExposureMode {
    throw new Error('Method not implemented.');
  }

  public setValue(value: ExposureMode): void {
    throw new Error('Method not implemented.');
  }

  public checkIsSupported(): boolean {
    throw new Error('Method not implemented.');
  }
}