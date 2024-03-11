import Ability from '@ohos.app.ability.Ability';
import { CameraProperties } from '../CameraProperties';
import { AutoFocusFeature } from './autofocus/AutoFocusFeature';
import { CameraFeatureFactory } from './CameraFeatureFactory';
import { ExposureLockFeature } from './exposurelock/ExposureLockFeature';
import { ExposureOffsetFeature } from './exposureoffset/ExposureOffsetFeature';
import { FlashFeature } from './flash/FlashFeature';
import { FocusPointFeature } from './focuspoint/FocusPointFeature';
import { FpsRangeFeature } from './fpsrange/FpsRangeFeature';
import { ResolutionFeature } from './resolution/ResolutionFeature';
import { ResolutionPreset } from './resolution/ResolutionPreset';
import { SensorOrientationFeature } from './sensororientation/SensorOrientationFeature';
import { DartMessenger } from '../DartMessenger';
import { ZoomLevelFeature } from './zoomlevel/ZoomLevelFeature';
import { ExposurePointFeature } from './exposurepoint/ExposurePointFeature';
import { NoiseReductionFeature } from './noisereduction/NoiseReductionFeature';

export  class CameraFeatureFactoryImpl implements CameraFeatureFactory{

  createAutoFocusFeature(cameraProperties: CameraProperties, recordingVideo: boolean): AutoFocusFeature {
    return new AutoFocusFeature(cameraProperties,recordingVideo);
  }

  createExposureLockFeature(cameraProperties: CameraProperties): ExposureLockFeature {
    throw new Error('Method not implemented.');
  }

  createExposureOffsetFeature(cameraProperties: CameraProperties): ExposureOffsetFeature {
    throw new Error('Method not implemented.');
  }

  createFlashFeature(cameraProperties: CameraProperties): FlashFeature {
    throw new Error('Method not implemented.');
  }

  createResolutionFeature(cameraProperties: CameraProperties, initialSetting: ResolutionPreset, cameraName: String): ResolutionFeature {
    throw new Error('Method not implemented.');
  }

  createFocusPointFeature(cameraProperties: CameraProperties, sensorOrientationFeature: SensorOrientationFeature): FocusPointFeature {
    throw new Error('Method not implemented.');
  }

  createFpsRangeFeature(cameraProperties: CameraProperties): FpsRangeFeature {
    throw new Error('Method not implemented.');
  }

  createSensorOrientationFeature(cameraProperties: CameraProperties, ability: Ability, dartMessenger: DartMessenger): SensorOrientationFeature {
    throw new Error('Method not implemented.');
  }

  createZoomLevelFeature(cameraProperties: CameraProperties): ZoomLevelFeature {
    throw new Error('Method not implemented.');
  }

  createExposurePointFeature(cameraProperties: CameraProperties, sensorOrientationFeature: SensorOrientationFeature): ExposurePointFeature {
    throw new Error('Method not implemented.');
  }

  createNoiseReductionFeature(cameraProperties: CameraProperties): NoiseReductionFeature {
    throw new Error('Method not implemented.');
  }
}