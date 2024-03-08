import { CameraProperties } from './CameraProperties';
import { camera } from '@kit.CameraKit';

export class CameraPropertiesImpl implements CameraProperties {
  // private cameraCharacteristics: CameraCharacteristics; //未找到对应ohos实现，待完善
  private cameraName: string;

  constructor(cameraName: string, cameraManager: camera.CameraManager) {
    this.cameraName = cameraName;
    // this.cameraCharacteristics = cameraManager.getCameraCharacteristics(cameraName);//未找到对应ohos实现，待完善
  }
}