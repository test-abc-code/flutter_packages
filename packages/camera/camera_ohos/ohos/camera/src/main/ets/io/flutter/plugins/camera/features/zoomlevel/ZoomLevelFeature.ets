import { CameraFeature } from '../CameraFeature';

export class ZoomLevelFeature extends CameraFeature<number>{
  public getDebugName(): string {
    throw new Error('Method not implemented.');
  }

  public getValue(): number {
    throw new Error('Method not implemented.');
  }

  public setValue(value: number): void {
    throw new Error('Method not implemented.');
  }

  public checkIsSupported(): boolean {
    throw new Error('Method not implemented.');
  }
}