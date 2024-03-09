import { CameraProperties } from '../CameraProperties';
import { CameraFeatureFactory } from './CameraFeatureFactory';
import Ability from '@ohos.app.ability.Ability';
import { DartMessenger } from '../DartMessenger';
import { ResolutionPreset } from './resolution/ResolutionPreset';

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
}