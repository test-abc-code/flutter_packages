import camera from '@ohos.multimedia.camera';
import { BusinessError } from '@ohos.base';
import { HashMap } from '@kit.ArkTS';

// import { DeviceOrientation } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/systemchannels/PlatformChannel';这里要修改flutter_engine代码，没有export出来

enum DeviceOrientation {
  PORTRAIT_UP = "DeviceOrientation.portraitUp",
  PORTRAIT_DOWN = "DeviceOrientation.portraitDown",
  LANDSCAPE_LEFT = "DeviceOrientation.landscapeLeft",
  LANDSCAPE_RIGHT = "DeviceOrientation.landscapeRight",
}

const CameraDeviceMap = (cameraManager: camera.CameraManager): HashMap<string, camera.CameraDevice> => {
  const deviceMap: HashMap<string, camera.CameraDevice> = new HashMap();
  try {
    let cameras: Array<camera.CameraDevice> = [];
    cameras = cameraManager.getSupportedCameras();
    for (let element of cameras) {
      deviceMap.set(element.cameraId, element);
    }
  } catch (error) {
    let err = error as BusinessError;
    console.error(`The getSupportedCameras call failed. error code: ${err.code}`);
  }
  return deviceMap;
}

export class CameraUtils {
  constructor() {
  }

  static getCameraManager(context: Context): camera.CameraManager {
    return camera.getCameraManager(context);
  }

  static getCameraDevice(cameraId: string, cameraManager: camera.CameraManager): camera.CameraDevice {
    return CameraDeviceMap(cameraManager).get(cameraId);
  }

  static getCameraInput(cameraDevice: camera.CameraDevice | undefined, cameraManager: camera.CameraManager): camera.CameraInput | undefined {
    let cameraInput: camera.CameraInput | undefined = undefined;
    try {
      cameraInput = cameraManager.createCameraInput(cameraDevice);
    } catch (error) {
      let err = error as BusinessError;
      console.error(`The createCameraInput call failed. error code: ${err.code}`);
    }
    return cameraInput;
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
        details.set('cameraId', element.cameraId);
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

  static getSupportedOutputCapability(cameraManager: camera.CameraManager): camera.CameraOutputCapability {
    let cameras: Array<camera.CameraDevice> = [];
    cameras = cameraManager.getSupportedCameras();
    let cameraOutputCapability: camera.CameraOutputCapability = cameraManager.getSupportedOutputCapability(cameras[0]);
    return cameraOutputCapability;
  }
}