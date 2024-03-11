import { CameraProperties } from '../../CameraProperties';
import { CameraFeature } from '../CameraFeature';
import Ability from '@ohos.app.ability.Ability';
import { DartMessenger } from '../../DartMessenger';
import { DeviceOrientationManager } from './DeviceOrientationManager';

// import { DeviceOrientation } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/systemchannels/PlatformChannel';

export enum DeviceOrientation {
  PORTRAIT_UP = "DeviceOrientation.portraitUp",
  PORTRAIT_DOWN = "DeviceOrientation.portraitDown",
  LANDSCAPE_LEFT = "DeviceOrientation.landscapeLeft",
  LANDSCAPE_RIGHT = "DeviceOrientation.landscapeRight",
} // 等flutter embedding修改后，使用flutter里的


export class SensorOrientationFeature extends CameraFeature<number> {
  private currentSetting: number = 0;
  private readonly deviceOrientationListener: DeviceOrientationManager;
  private lockedCaptureOrientation: DeviceOrientation | null = null;

  constructor(cameraProperties: CameraProperties, ability: Ability, dartMessenger: DartMessenger) {
    super(cameraProperties);

    // let isFrontFacing: boolean = cameraProperties.getLensFacing() == CameraMetadata.LENS_FACING_FRONT;
    let isFrontFacing: boolean = cameraProperties.getLensFacing() == 0;
    this.deviceOrientationListener =
      DeviceOrientationManager.create(ability, dartMessenger, isFrontFacing, this.currentSetting);
    this.deviceOrientationListener.start();
  }


  public getDebugName(): string {
    return "SensorOrientationFeature";
  }

  public getValue(): number {
    return this.currentSetting;
  }

  public setValue(value: number): void {
    this.currentSetting = value;
  }

  public checkIsSupported(): boolean {
    return true;
  }

  public getDeviceOrientationManager(): DeviceOrientationManager {
    return this.deviceOrientationListener;
  }

  public lockCaptureOrientation(orientation: DeviceOrientation) {
    this.lockedCaptureOrientation = orientation;
  }

  public unlockCaptureOrientation() {
    this.lockedCaptureOrientation = null;
  }

  public getLockedCaptureOrientation(): DeviceOrientation | null {
    return this.lockedCaptureOrientation;
  }
}