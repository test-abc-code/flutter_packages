import camera from '@ohos.multimedia.camera';

export class FocusMode {
  public static getValueForString(modeStr: string): camera.FocusMode | null {
    switch (modeStr) {
      case 'auto':
        return camera.FocusMode.FOCUS_MODE_AUTO;
      case 'locked':
        return camera.FocusMode.FOCUS_MODE_LOCKED;
      default:
        return null;
    }
  }
}
