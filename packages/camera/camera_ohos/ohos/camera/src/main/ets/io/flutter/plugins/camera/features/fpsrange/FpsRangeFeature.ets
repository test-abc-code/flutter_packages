import { CameraFeature } from '../CameraFeature';
import util from '@ohos.util';

export class FpsRangeFeature extends CameraFeature<util.ScopeHelper>{
  public getDebugName(): string {
    return "FpsRangeFeature";
  }

  public getValue(): util.ScopeHelper {
    throw new Error('Method not implemented.');
  }

  public setValue(value: util.ScopeHelper): void {
    // todo
  }

  public checkIsSupported(): boolean {
     // todo:
    return true;
  }

  // android Range对应ohos什么?待完善

}