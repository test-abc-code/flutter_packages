import camera from '@ohos.multimedia.camera';

export class ExposureMode{
  public static getValueForString(modeStr: string): camera.ExposureMode | null {
    switch (modeStr) {
      case 'auto':
        return camera.ExposureMode.EXPOSURE_MODE_AUTO;
      case 'auto':
        return camera.ExposureMode.EXPOSURE_MODE_LOCKED;
      default:
        return null;
    }
  }
}