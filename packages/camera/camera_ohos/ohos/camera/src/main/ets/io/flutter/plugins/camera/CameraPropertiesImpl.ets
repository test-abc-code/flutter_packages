import { CameraProperties } from './CameraProperties';
import { camera } from '@kit.CameraKit';
import { BusinessError } from '@ohos.base';
import { CameraUtils } from './CameraUtils';
import { Rect } from '@ohos.application.AccessibilityExtensionAbility';

export class CameraPropertiesImpl implements CameraProperties {
  // private cameraCharacteristics: CameraCharacteristics; //ohos没有对应实现，需要通过cameraDevice去找
  private cameraName: string;
  private cameraDevice: camera.CameraDevice;

  constructor(cameraName: string, cameraManager: camera.CameraManager) {
    this.cameraName = cameraName;
    this.cameraDevice = CameraUtils.getCameraDevice(cameraName, cameraManager);
  }

  getSensorInfoActiveArraySize(): Rect {
    // todo:
    return {} as Rect
  }

  getControlAutoExposureCompensationRange(captureSession: camera.PhotoSession | camera.VideoSession): Array<number> {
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
    return this.cameraDevice.cameraPosition;
  }

  getLensInfoMinimumFocusDistance(): number {
    throw new Error('Method not implemented.');
  }

  getScalerAvailableMaxDigitalZoom(): number {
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