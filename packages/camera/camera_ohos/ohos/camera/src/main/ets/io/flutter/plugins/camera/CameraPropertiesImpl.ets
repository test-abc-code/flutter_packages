import { CameraProperties } from './CameraProperties';
import { camera } from '@kit.CameraKit';
import { BusinessError } from '@ohos.base';

export class CameraPropertiesImpl implements CameraProperties {
  // private cameraCharacteristics: CameraCharacteristics; //未找到对应ohos实现，待完善
  private cameraName: string;

  constructor(cameraName: string, cameraManager: camera.CameraManager) {
    this.cameraName = cameraName;
    // this.cameraCharacteristics = cameraManager.getCameraCharacteristics(cameraName);//未找到对应ohos实现，待完善
  }

  getControlAutoExposureCompensationRange(captureSession: camera.CaptureSession):Array<number> {
    let biasRangeArray: Array<number> = [];
    try {
      biasRangeArray = captureSession.getExposureBiasRange();
    } catch (error) {
      // 失败返回错误码error.code并处理
      let err = error as BusinessError;
      console.error(`The getExposureBiasRange call failed. error code: ${err.code}`);
    }
    return biasRangeArray;
  }

  getCameraName(): string {
    return this.cameraName;
  }

  getControlAutoExposureCompensationStep(): number {
    throw new Error('Method not implemented.');
  }

  getControlAutoFocusAvailableModes(): number[] {
    throw new Error('Method not implemented.');
  }

  getControlMaxRegionsAutoExposure(): number {
    throw new Error('Method not implemented.');
  }

  getControlMaxRegionsAutoFocus(): number {
    throw new Error('Method not implemented.');
  }

  getDistortionCorrectionAvailableModes(): number[] {
    throw new Error('Method not implemented.');
  }

  getFlashInfoAvailable(): boolean {
    throw new Error('Method not implemented.');
  }

  getLensFacing(): number {
    return 0;
  }

  getLensInfoMinimumFocusDistance(): number {
    throw new Error('Method not implemented.');
  }

  getScalerAvailableMaxDigitalZoom(): number {
    throw new Error('Method not implemented.');
  }

  getScalerMinZoomRatio(): number {
    throw new Error('Method not implemented.');
  }

  getScalerMaxZoomRatio(): number {
    throw new Error('Method not implemented.');
  }

  getSensorOrientation(): number {
    throw new Error('Method not implemented.');
  }

  getHardwareLevel(): number {
    throw new Error('Method not implemented.');
  }

  getAvailableNoiseReductionModes(): number[] {
    throw new Error('Method not implemented.');
  }
}