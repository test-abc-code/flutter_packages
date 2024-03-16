import camera from '@ohos.multimedia.camera';

export class FlashMode {
  public static getValueForString(modeStr: string): camera.FlashMode | null {
    switch (modeStr) {
      case 'off':
        return camera.FlashMode.FLASH_MODE_CLOSE;
      case 'auto':
        return camera.FlashMode.FLASH_MODE_AUTO;
      case 'always':
        return camera.FlashMode.FLASH_MODE_ALWAYS_OPEN;
      case 'torch':
        return camera.FlashMode.FLASH_MODE_OPEN;
      default:
        return null;
    }
  }
}