import { CameraProperties } from '../CameraProperties';
import { CameraFeatureFactory } from './CameraFeatureFactory';
import Ability from '@ohos.app.ability.Ability';
import { DartMessenger } from '../DartMessenger';
import { ResolutionPreset } from './resolution/ResolutionPreset';
import { HashMap } from '@kit.ArkTS';
import { CameraFeature } from './CameraFeature';
import { ResolutionFeature } from './resolution/ResolutionFeature';
import { AutoFocusFeature } from './autofocus/AutoFocusFeature';


const AUTO_FOCUS: string = "AUTO_FOCUS";
const EXPOSURE_LOCK: string = "EXPOSURE_LOCK";
const EXPOSURE_OFFSET: string = "EXPOSURE_OFFSET";
const EXPOSURE_POINT: string = "EXPOSURE_POINT";
const FLASH: string = "FLASH";
const FOCUS_POINT: string = "FOCUS_POINT";
const FPS_RANGE: string = "FPS_RANGE";
const NOISE_REDUCTION: string = "NOISE_REDUCTION";
const REGION_BOUNDARIES: string = "REGION_BOUNDARIES";
const RESOLUTION: string = "RESOLUTION";
const SENSOR_ORIENTATION: string = "SENSOR_ORIENTATION";
const ZOOM_LEVEL: string = "ZOOM_LEVEL";

export class CameraFeatures {
  static init(
    cameraFeatureFactory: CameraFeatureFactory,
    cameraProperties: CameraProperties,
    ability: Ability,
    dartMessenger: DartMessenger,
    resolutionPreset: ResolutionPreset
  ): CameraFeatures {
    const cameraFeatures: CameraFeatures = new CameraFeatures();

    return cameraFeatures;
  }

  private featureMap: HashMap<string, ESObject> = new HashMap();

  public getResolution(): ResolutionFeature {
    return this.featureMap[RESOLUTION] as ResolutionFeature;
  }

  public setAutoFocus(autoFocus : AutoFocusFeature) : void {
    this.featureMap.set(AUTO_FOCUS,autoFocus)
  }

  public getAutoFocus() : AutoFocusFeature {
    return this.featureMap.get(AUTO_FOCUS);
  }

}