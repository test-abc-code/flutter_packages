import { CameraProperties } from '../../CameraProperties';
import { SdkCapabilityChecker } from '../../SdkCapabilityChecker';
import { CameraFeature } from '../CameraFeature';
import { ResolutionPreset } from './ResolutionPreset';
import { Size } from '@kit.ArkUI';
import media from '@ohos.multimedia.media';
import { BusinessError } from '@kit.BasicServicesKit';

const computeBestPreviewSize = (cameraId: number, preset: ResolutionPreset): Size => {
  if (preset > ResolutionPreset.high) {
    preset = ResolutionPreset.high;
  }


  return { width: 1, height: 1 } as Size;
}

export class ResolutionFeature extends CameraFeature<ResolutionPreset> {
  private captureSize: Size | null = null;
  private previewSize: Size = { width: 0, height: 0 };
  // private recordingProfileLegacy: CamcorderProfile;
  // private recordingProfile: EncoderProfiles;
  private currentSetting: ResolutionPreset;
  private cameraId: string | null;

  constructor(
    cameraProperties: CameraProperties,
    resolutionPreset: ResolutionPreset,
    cameraName: string) {
    super(cameraProperties);
    this.currentSetting = resolutionPreset;

    if (cameraName == null) {
      this.cameraId = null;
      return;
    }

    this.cameraId = cameraName;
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

  // todo:待完善
  public getCaptureSize(): Size {
    return {
      width: 480,
      height: 360,
    };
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
    return this.cameraId != null;
  }

  // public static getBestAvailableCamcorderProfileForResolutionPreset(
  //   cameraId: number, preset: ResolutionPreset): EncoderProfiles {
  //   if (cameraId < 0) {
  //     throw new Error(
  //       "getBestAvailableCamcorderProfileForResolutionPreset can only be used with valid (>=0) camera identifiers.");
  //   }
  //   let cameraIdString: string = String(cameraId);
  //   switch (preset) {
  //     case ResolutionPreset.max:
  //
  //       return;
  //     case ResolutionPreset.ultraHigh:
  //
  //       return;
  //     case ResolutionPreset.veryHigh:
  //
  //       return;
  //     case ResolutionPreset.high:
  //
  //       return;
  //     case ResolutionPreset.medium:
  //
  //       return;
  //     case ResolutionPreset.low:
  //
  //       return;
  //     default:
  //       return;
  //   }
  // }


  // 配置分辨率
  private async configureResolution(resolutionPreset: ResolutionPreset, cameraId: string) {
    if (!this.checkIsSupported()) {
      return;
    }
    await media.createAVRecorder().then((recorder: media.AVRecorder) => {
      recorder.getAVRecorderConfig().then((config: media.AVRecorderConfig) => {
        let size: Size = {
          width: config.profile.videoFrameWidth,
          height: config.profile.videoFrameHeight
        } as Size;
        this.captureSize = size;
        this.previewSize = size;
      })
    });
  }
}