import camera from '@ohos.multimedia.camera';
import { BusinessError } from '@ohos.base';
import { DeviceOrientation } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/systemchannels/PlatformChannel';

export class CameraUtils {
  constructor() {
  }

  static getCameraManager(context: Context): camera.CameraManager {
    return camera.getCameraManager(context);
  }

  static serializeDeviceOrientation(orientation: DeviceOrientation): string {
    if (orientation == null)
      throw new Error("Could not serialize null device orientation.");
    switch (orientation) {
      case DeviceOrientation.PORTRAIT_UP:
        return "portraitUp";
      case DeviceOrientation.PORTRAIT_DOWN:
        return "portraitDown";
      case DeviceOrientation.LANDSCAPE_LEFT:
        return "landscapeLeft";
      case DeviceOrientation.LANDSCAPE_RIGHT:
        return "landscapeRight";
      default:
        throw new Error(
          "Could not serialize device orientation: " + String(orientation));
    }
  }

  static getSupportedCameras(context: Context): Array<Map<String, Object>> {
    let cameraArray: Array<Map<String, Object>> = [];
    try {
      const cameraManager: camera.CameraManager = camera.getCameraManager(context);
      let cameras: Array<camera.CameraDevice> = [];
      cameras = cameraManager.getSupportedCameras();

      for (let element of cameras) {
        const details: Map<String, Object> = new Map<String, Object>();
        details.set('name', element.cameraId);
        details.set('sensorOrientation', 0);
        let position: camera.CameraPosition = element.cameraPosition;
        switch (position) {
          case camera.CameraPosition.CAMERA_POSITION_UNSPECIFIED:
            details.set('lensFacing', 'external');
            break;
          case camera.CameraPosition.CAMERA_POSITION_BACK:
            details.set('lensFacing', 'back');
            break;
          case camera.CameraPosition.CAMERA_POSITION_FRONT:
            details.set('lensFacing', 'front');
            break;
          case camera.CameraPosition.CAMERA_POSITION_FOLD_INNER:
            details.set('lensFacing', 'external');
            break;
        }
        cameraArray.push(details);
      }
    } catch (error) {
      let err = error as BusinessError;
      console.error(`The getSupportedCameras call failed. error code: ${err.code}`);
    }
    return cameraArray;
  }
}