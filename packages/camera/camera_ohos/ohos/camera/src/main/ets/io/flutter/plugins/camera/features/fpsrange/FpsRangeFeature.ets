import { CameraFeature } from '../CameraFeature';
import util from '@ohos.util';

export class FpsRangeFeature extends CameraFeature<util.ScopeHelper>{
  public getDebugName(): string {
    throw new Error('Method not implemented.');
  }

  public getValue(): util.ScopeHelper {
    throw new Error('Method not implemented.');
  }

  public setValue(value: util.ScopeHelper): void {
    throw new Error('Method not implemented.');
  }

  public checkIsSupported(): boolean {
    throw new Error('Method not implemented.');
  }

  // android Range对应ohos什么?待完善

}