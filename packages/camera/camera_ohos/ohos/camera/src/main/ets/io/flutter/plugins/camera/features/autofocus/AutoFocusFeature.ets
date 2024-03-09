import { CameraProperties } from '../../CameraProperties';
import { CameraFeature } from '../CameraFeature';
import { FocusMode } from './FocusMode';

export class AutoFocusFeature extends CameraFeature<FocusMode>{

  private currentSetting : FocusMode = FocusMode.auto;

  private readonly  recordingVideo : boolean;

  constructor(cameraProperties : CameraProperties,recordingVideo : boolean) {
    super(cameraProperties);
    this.recordingVideo = recordingVideo;
}


   getDebugName(): string {
    return "AutoFocusFeature";
  }

  getValue(): FocusMode {
    return this.currentSetting;
  }

  setValue(value: FocusMode): void {
    this.currentSetting = value;
  }

  public checkIsSupported(): boolean {

    // todo 待实现
    return false;
  }

}