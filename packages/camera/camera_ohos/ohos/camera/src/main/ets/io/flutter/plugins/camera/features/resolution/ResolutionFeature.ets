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

// import { CameraProperties } from '../../CameraProperties';
// import { CameraFeature } from '../CameraFeature';
// import { ResolutionPreset } from './ResolutionPreset';
// import List from '@ohos.util.List';
// import { Size } from '@ohos.arkui.node';
//
// const computeBestPreviewSize = (cameraId: number, preset: ResolutionPreset): Size => {
//   if (preset > ResolutionPreset.high) {
//     preset = ResolutionPreset.high;
//   }
//   if (true) {
//     let profile: EncoderProfiles =
//       getBestAvailableCamcorderProfileForResolutionPreset(cameraId, preset);
//     let videoProfiles: List<EncoderProfiles.VideoProfile> = profile.getVideoProfiles();
//     let defaultVideoProfile: EncoderProfiles = videoProfiles.get(0);
//
//     if (defaultVideoProfile != null) {
//       return { width: defaultVideoProfile.getWidth(), height: defaultVideoProfile.getHeight() } as Size;
//     }
//   }
//
//   let profile: CamcorderProfile =
//     getBestAvailableCamcorderProfileForResolutionPresetLegacy(cameraId, preset);
//   return { width: profile.videoFrameWidth, height: profile.videoFrameHeight } as Size;
// }
//
// const getBestAvailableCamcorderProfileForResolutionPresetLegacy =
//   (camerId: number, preset: ResolutionPreset): CamcorderProfile => {
//
//     switch (preset) {
//       case max:
//         if (CamcorderProfile.hasProfile(cameraId, CamcorderProfile.QUALITY_HIGH)) {
//           return CamcorderProfile.get(cameraId, CamcorderProfile.QUALITY_HIGH);
//         }
//     // fall through
//       case ultraHigh:
//         if (CamcorderProfile.hasProfile(cameraId, CamcorderProfile.QUALITY_2160P)) {
//           return CamcorderProfile.get(cameraId, CamcorderProfile.QUALITY_2160P);
//         }
//     // fall through
//       case veryHigh:
//         if (CamcorderProfile.hasProfile(cameraId, CamcorderProfile.QUALITY_1080P)) {
//           return CamcorderProfile.get(cameraId, CamcorderProfile.QUALITY_1080P);
//         }
//     // fall through
//       case high:
//         if (CamcorderProfile.hasProfile(cameraId, CamcorderProfile.QUALITY_720P)) {
//           return CamcorderProfile.get(cameraId, CamcorderProfile.QUALITY_720P);
//         }
//     // fall through
//       case medium:
//         if (CamcorderProfile.hasProfile(cameraId, CamcorderProfile.QUALITY_480P)) {
//           return CamcorderProfile.get(cameraId, CamcorderProfile.QUALITY_480P);
//         }
//     // fall through
//       case low:
//         if (CamcorderProfile.hasProfile(cameraId, CamcorderProfile.QUALITY_QVGA)) {
//           return CamcorderProfile.get(cameraId, CamcorderProfile.QUALITY_QVGA);
//         }
//     // fall through
//       default:
//         if (CamcorderProfile.hasProfile(cameraId, CamcorderProfile.QUALITY_LOW)) {
//           return CamcorderProfile.get(cameraId, CamcorderProfile.QUALITY_LOW);
//         } else {
//           throw new IllegalArgumentException(
//             "No capture session available for current capture session.");
//         }
//     }
//   };
//
// const getBestAvailableCamcorderProfileForResolutionPreset =
//   (cameraId: number, preset: ResolutionPreset): EncoderProfiles => {
//     if (cameraId < 0) {
//       throw new Error(
//         "getBestAvailableCamcorderProfileForResolutionPreset can only be used with valid (>=0) camera identifiers.");
//     }
//     let cameraIdString: string = String(cameraId);
//     switch (preset) {
//       case ResolutionPreset.max:
//
//         return;
//       case ResolutionPreset.ultraHigh:
//
//         return;
//       case ResolutionPreset.veryHigh:
//
//         return;
//       case ResolutionPreset.high:
//
//         return;
//       case ResolutionPreset.medium:
//
//         return;
//       case ResolutionPreset.low:
//
//         return;
//       default:
//         return;
//     }
//   }
//
//
// export class ResolutionFeature extends CameraFeature<ResolutionPreset> {
//   private captureSize: Size | null = null;
//   private previewSize: Size = { width: 0, height: 0 };
//   private recordingProfileLegacy: CamcorderProfile;
//   private recordingProfile: EncoderProfiles;
//   private currentSetting: ResolutionPreset;
//   private cameraId: string | null;
//
//   constructor(
//     cameraProperties: CameraProperties,
//     resolutionPreset: ResolutionPreset,
//     cameraName: string) {
//     super(cameraProperties);
//     this.currentSetting = resolutionPreset;
//
//     if (cameraName == null) {
//       this.cameraId = null;
//       return;
//     }
//
//     this.cameraId = cameraName;
//     this.configureResolution(resolutionPreset, this.cameraId);
//   }
//
//   public getRecordingProfileLegacy(): CamcorderProfile {
//     this.recordingProfileLegacy;
//   }
//
//   public getRecordingProfile(): EncoderProfiles {
//     return this.recordingProfile;
//   }
//
//   public getPreviewSize(): Size {
//     return this.previewSize;
//   }
//
//   // todo:待完善
//   public getCaptureSize(): Size {
//     return {
//       width: 480,
//       height: 360,
//     };
//   }
//
//   public getDebugName(): string {
//     return "ResolutionFeature";
//
//   }
//
//   public setValue(value: ResolutionPreset): void {
//     this.currentSetting = value;
//     this.configureResolution(this.currentSetting, this.cameraId);
//   }
//
//   public getValue(): ResolutionPreset {
//     return this.currentSetting;
//   }
//
//   public checkIsSupported(): boolean {
//     return this.cameraId != null;
//   }
//
//   // 配置分辨率
//   private async configureResolution(resolutionPreset: ResolutionPreset, cameraId: string) {
//     if (!this.checkIsSupported()) {
//       return;
//     }
//     let captureSizeCalculated: boolean = false;
//     if (true) {
//       this.recordingProfileLegacy = null;
//       this.recordingProfile =
//         getBestAvailableCamcorderProfileForResolutionPreset(this.cameraId, resolutionPreset);
//       let videoProfiles: List<EncoderProfiles.VideoProfile> = this.recordingProfile.getVideoProfiles();
//
//       let defaultVideoProfile: EncorderProfiles.VideoProfile = videoProfiles.get(0);
//
//       if (defaultVideoProfile != null) {
//         captureSizeCalculated = true;
//         this.captureSize = {
//           width: defaultVideoProfile.getWidth(),
//           height: defaultVideoProfile.getHeight(),
//         } as Size;
//       }
//
//       if (!captureSizeCalculated) {
//         this.recordingProfile = null;
//         let camcorderProfile: CamcorderProfile =
//           getBestAvailableCamcorderProfileForResolutionPreset(this.cameraId, resolutionPreset);
//         this.recordingProfileLegacy = camcorderProfile;
//         this.captureSize = {
//           width: this.recordingProfileLegacy.videoFrameWidth,
//           height: this.recordingProfileLegacy.videoFrameHeight,
//         } as Size;
//       }
//
//       this.previewSize = computeBestPreviewSize(this.cameraId, resolutionPreset);
//     }
//
//     // await media.createAVRecorder().then((recorder: media.AVRecorder) => {
//     //   recorder.getAVRecorderConfig().then((config: media.AVRecorderConfig) => {
//     //     let size: Size = {
//     //       width: config.profile.videoFrameWidth,
//     //       height: config.profile.videoFrameHeight
//     //     } as Size;
//     //     this.captureSize = size;
//     //     this.previewSize = size;
//     //   })
//     // });
//   }
// }