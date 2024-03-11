import { CameraProperties } from '../../CameraProperties';
import { CameraFeature } from '../CameraFeature';
import { Point } from '../Point';
import { SensorOrientationFeature } from '../sensororientation/SensorOrientationFeature';
import { Size } from '@kit.ArkUI';
import { CameraRegionUtils } from '../../CameraRegionUtils';

// import { DeviceOrientation } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/systemchannels/PlatformChannel';


export enum DeviceOrientation {
  PORTRAIT_UP = "DeviceOrientation.portraitUp",
  PORTRAIT_DOWN = "DeviceOrientation.portraitDown",
  LANDSCAPE_LEFT = "DeviceOrientation.landscapeLeft",
  LANDSCAPE_RIGHT = "DeviceOrientation.landscapeRight",
} // 等flutter embedding修改后，使用flutter里的


export class ExposurePointFeature extends CameraFeature<Point> {
  private cameraBoundaries: Size | null = null;
  private exposurePoint: Point = new Point(undefined, undefined);
  // private exposureRectangle: MeteringRectangle;
  private readonly sensorOrientationFeature: SensorOrientationFeature;
  private defaultRegionsHasBeenSet: boolean = false;

  // public defaultRegions: MeteringRectangle[];

  constructor(
    cameraProperties: CameraProperties,
    sensorOrientationFeature: SensorOrientationFeature) {
    super(cameraProperties);
    this.sensorOrientationFeature = sensorOrientationFeature;
  }

  public setCameraBoundaries(cameraBoundaries: Size) {
    // this.cameraBoundaries = cameraBoundaries;
    this.buildExposureRectangle();
  }

  public getDebugName(): string {
    return "ExposurePointFeature";
  }

  public getValue(): Point {
    return this.exposurePoint;
  }

  public setValue(value: Point): void {
    this.exposurePoint = (value == null || value.x == null || value.y == null) ? new Point(undefined, undefined) : value;
    this.buildExposureRectangle();
  }

  public checkIsSupported(): boolean {
    throw new Error('Method not implemented.');
  }

  private buildExposureRectangle() {
    if (this.cameraBoundaries == null) {
      throw new Error(
        "The cameraBoundaries should be set (using `ExposurePointFeature.setCameraBoundaries(Size)`) before updating the exposure point.");
    }
    if (this.exposurePoint == null) {
      // this.exposureRectangle = null;
    } else {
      let orientation: DeviceOrientation | null =
        this.sensorOrientationFeature.getLockedCaptureOrientation();
      if (orientation == null) {
        orientation =
          this.sensorOrientationFeature.getDeviceOrientationManager().getLastUIOrientation();
      }
      // this.exposureRectangle =
      //   CameraRegionUtils.convertPointToMeteringRectangle(
      //     this.cameraBoundaries, this.exposurePoint.x, this.exposurePoint.y, orientation);
    }
  }
}