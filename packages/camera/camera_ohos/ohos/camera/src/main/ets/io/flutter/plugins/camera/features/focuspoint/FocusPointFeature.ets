import { CameraProperties } from '../../CameraProperties';
import { CameraFeature } from '../CameraFeature';
import { Point } from '../Point';
import { SensorOrientationFeature } from '../sensororientation/SensorOrientationFeature';
import { Size } from '@kit.ArkUI';
import { PlatformChannel } from '@ohos/flutter_ohos';
import { CameraRegionUtils } from '../../CameraRegionUtils';

// import { DeviceOrientation } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/systemchannels/PlatformChannel';


export enum DeviceOrientation {
  PORTRAIT_UP = "DeviceOrientation.portraitUp",
  PORTRAIT_DOWN = "DeviceOrientation.portraitDown",
  LANDSCAPE_LEFT = "DeviceOrientation.landscapeLeft",
  LANDSCAPE_RIGHT = "DeviceOrientation.landscapeRight",
} // 等flutter embedding修改后，使用flutter里的


export class FocusPointFeature extends CameraFeature<Point> {
  private cameraBoundaries: Size | null = null;
  private focusPoint: Point | null = null;
  // private focusRectangle: MeteringRectangle;
  private readonly sensorOrientationFeature: SensorOrientationFeature;

  constructor(cameraProperties: CameraProperties, sensorOrientationFeature: SensorOrientationFeature) {
    super(cameraProperties);
    this.sensorOrientationFeature = sensorOrientationFeature;
  }

  public setCameraBoundaries(cameraBoundaries: Size) {
    this.cameraBoundaries = cameraBoundaries;
    this.buildFocusRectangle();
  }

  public getDebugName(): string {
    return "FocusPointFeature";
  }

  public getValue(): Point {
    return this.focusPoint == null ? new Point(undefined, undefined) : this.focusPoint; // 待完善?
  }

  public setValue(value: Point): void {
    this.focusPoint = value == null || value.x == null || value.y == null ? null : value;
    this.buildFocusRectangle();
  }

  public checkIsSupported(): boolean {
    let supportedRegions: number = this.cameraProperties.getControlMaxRegionsAutoFocus();
    return supportedRegions != null && supportedRegions > 0;
  }

  private buildFocusRectangle() {
    if (this.cameraBoundaries == null) {
      throw new Error(
        "The cameraBoundaries should be set (using `FocusPointFeature.setCameraBoundaries(Size)`) before updating the focus point.");
    }
    if (this.focusPoint == null) {
      // this.focusRectangle = null;
    } else {
      let orientation: DeviceOrientation | null =
        this.sensorOrientationFeature.getLockedCaptureOrientation();
      if (orientation == null) {
        orientation =
          this.sensorOrientationFeature.getDeviceOrientationManager().getLastUIOrientation();
      }
      // this.focusRectangle =
      //   CameraRegionUtils.convertPointToMeteringRectangle(
      //     this.cameraBoundaries, this.focusPoint.x, this.focusPoint.y, orientation);
    }
  }
}