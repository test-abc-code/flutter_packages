import { CameraProperties } from '../CameraProperties'
import camera from '@ohos.multimedia.camera';

export abstract class CameraFeature<T> {
  protected cameraProperties: CameraProperties;

  constructor(cameraProperties: CameraProperties) {
    this.cameraProperties = cameraProperties;
  }

  public abstract getDebugName(): string;

  public abstract getValue(): T;

  public abstract setValue(value: T, captureSession?: camera.PhotoSession | camera.VideoSession);

  public abstract checkIsSupported(): boolean;

  // public abstract updateBuilder(requestBuilder: CaptureRequest.Builder);
}