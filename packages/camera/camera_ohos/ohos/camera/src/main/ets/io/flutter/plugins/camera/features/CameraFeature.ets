import { CameraProperties } from '../CameraProperties'

export abstract class CameraFeature<T> {
  protected cameraProperties: CameraProperties;

  constructor(cameraProperties: CameraProperties) {
    this.cameraProperties = cameraProperties;
  }

}