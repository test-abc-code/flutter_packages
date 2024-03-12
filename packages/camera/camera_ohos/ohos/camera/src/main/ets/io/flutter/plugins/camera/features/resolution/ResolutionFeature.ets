import { CameraProperties } from '../../CameraProperties';
import { SdkCapabilityChecker } from '../../SdkCapabilityChecker';
import { CameraFeature } from '../CameraFeature';
import { ResolutionPreset } from './ResolutionPreset';
import { Size } from '@kit.ArkUI';

const computeBestPreviewSize =
  (cameraId: number, preset: ResolutionPreset): Size => {

    return { width: 1, height: 1 } as Size;
  }

export class ResolutionFeature extends CameraFeature<ResolutionPreset> {
  private captureSize: Size | null = null;
  private previewSize: Size = { width: 0, height: 0 };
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

  // public getRecordingProfileLegacy(): CamcorderProfile {
  //   this.recordingProfileLegacy;
  // }
  //
  // public getRecordingProfile(): EncoderProfiles {
  //   return this.recordingProfile;
  // }

  public getPreviewSize(): Size {
    return this.previewSize;
  }

  public getCaptureSize(): Size | null {
    return this.captureSize;
  }

  public getDebugName(): string {
    return "ResolutionFeature";

  }

  public setValue(value: ResolutionPreset): void {
    this.currentSetting = value;
    // configureResolution(this.currentSetting, this.cameraId);
  }

  public getValue(): ResolutionPreset {
    return this.currentSetting;
  }

  public checkIsSupported(): boolean {
    return this.cameraId >= 0;
  }

  // public static getBestAvailableCamcorderProfileForResolutionPreset(
  //   cameraId: number, preset: ResolutionPreset): EncoderProfiles {
  //
  //   if (cameraId < 0) {
  //     throw new Error(
  //       "getBestAvailableCamcorderProfileForResolutionPreset can only be used with valid (>=0) camera identifiers.");
  //   }
  //
  //   let cameraIdString: string = String(cameraId);
  //
  //
  // }


  private configureResolution(resolutionPreset: ResolutionPreset, cameraId: number) {
    if (!this.checkIsSupported()) {
      return;
    }
    let captureSizeCalculated: boolean = false;

    if (SdkCapabilityChecker.supportsEncoderProfiles()) {
      // this.recordingProfileLegacy = null;

    }
  }
}