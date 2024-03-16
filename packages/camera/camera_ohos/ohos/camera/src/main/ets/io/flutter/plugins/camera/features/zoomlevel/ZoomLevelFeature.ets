import { CameraProperties } from '../../CameraProperties';
import { CameraFeature } from '../CameraFeature';


const DEFAULT_ZOOM_LEVEL = 1.0;

export class ZoomLevelFeature extends CameraFeature<number> {
  private readonly hasSupport: boolean = false;
  private currentSetting = DEFAULT_ZOOM_LEVEL;
  private minimumZoomLevel: number = this.currentSetting;
  private readonly maximumZoomLevel: number = 1;

  constructor(cameraProperties: CameraProperties) {
    super(cameraProperties);

  }

  public getDebugName(): string {
    return "ZoomLevelFeature";
  }

  public getValue(): number {
    return this.currentSetting;
  }

  public setValue(value: number): void {
    this.currentSetting = value;
  }

  public checkIsSupported(): boolean {
    return this.hasSupport;
  }

  public getMinimumZoomLevel(): number {
    return this.minimumZoomLevel;
  }

  public getMaximumZoomLevel(): number {
    return this.maximumZoomLevel;
  }
}