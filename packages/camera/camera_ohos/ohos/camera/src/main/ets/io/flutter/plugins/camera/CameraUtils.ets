import camera from '@ohos.multimedia.camera';
import { BusinessError } from '@ohos.base';

export class CameraUtils {
  static getSupportedCameras(context: Context): Array<camera.CameraDevice> {
    let cameras: Array<camera.CameraDevice> = [];
    try {
      const cameraManager: camera.CameraManager = camera.getCameraManager(context);
      cameras = cameraManager.getSupportedCameras();
    } catch (error) {
      let err = error as BusinessError;
      console.error(`The getSupportedCameras call failed. error code: ${err.code}`);
    }
    return cameras;
  }
}