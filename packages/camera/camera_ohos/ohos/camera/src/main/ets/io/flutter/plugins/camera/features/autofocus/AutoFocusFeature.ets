import { CameraProperties } from '../../CameraProperties';
import { CameraFeature } from '../CameraFeature';
import camera from '@ohos.multimedia.camera';

export class AutoFocusFeature extends CameraFeature<camera.FocusMode> {
  private currentSetting: camera.FocusMode = camera.FocusMode.FOCUS_MODE_AUTO;
  private readonly recordingVideo: boolean;

  constructor(cameraProperties: CameraProperties, recordingVideo: boolean) {
    super(cameraProperties);
    this.recordingVideo = recordingVideo;
  }

  getDebugName(): string {
    return "AutoFocusFeature";
  }

  getValue(): camera.FocusMode {
    return this.currentSetting;
  }

  setValue(value: camera.FocusMode): void {

    this.currentSetting = value;
  }

  public checkIsSupported(): boolean {
    let modes: number[] = this.cameraProperties.getControlAutoFocusAvailableModes();
    const minFocus: number = this.cameraProperties.getLensInfoMinimumFocusDistance();

    let isFixedLength = minFocus == null || minFocus == 0;

    return!isFixedLength
      && !(modes.length == 0
        // || (modes.length == 1 && modes[0] == CameraCharacteristics.CONTROL_AF_MODE_OFF));
        || (modes.length == 1 && modes[0] == 0)); // ohos没有CameraCharacteristics，待完善
  }
}