import { CameraProperties } from '../../CameraProperties';
import { SdkCapabilityChecker } from '../../SdkCapabilityChecker';
import { CameraFeature } from '../CameraFeature';
import { ResolutionPreset } from './ResolutionPreset';
import { Size } from '@kit.ArkUI';

export class ResolutionFeature extends CameraFeature<ResolutionPreset> {
  // private captureSize: Size;
  // private previewSize: Size;
  // private recordingProfileLegacy: CamcorderProfile;
  // private recordingProfile: EncoderProfiles;
  private currentSetting: ResolutionPreset;
  private cameraId: number;

  constructor(
    cameraProperties: CameraProperties,
    resolutionPreset: ResolutionPreset,
    cameraName: string) {
    super(cameraProperties);
    this.currentSetting = resolutionPreset;
    try {
      this.cameraId = Number.parseInt(cameraName, 10);
    } catch (e) {
      this.cameraId = -1;
      return;
    }
    this.configureResolution(resolutionPreset, this.cameraId);
  }

  public checkIsSupported(): boolean {
    return this.cameraId >= 0;
  }

  private configureResolution(resolutionPreset: ResolutionPreset, cameraId: number) {
    if (!this.checkIsSupported()) {
      return;
    }
    let captureSizeCalculated: boolean = false;

    if (SdkCapabilityChecker.supportsEncoderProfiles()) {
    }
  }
}