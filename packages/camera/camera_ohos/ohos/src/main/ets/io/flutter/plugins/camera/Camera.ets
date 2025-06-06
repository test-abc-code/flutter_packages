/**
 * Copyright (c) 2024 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { media } from '@kit.MediaKit';
import fs from '@ohos.file.fs';
import UIAbility from '@ohos.app.ability.UIAbility';
import camera from '@ohos.multimedia.camera';
import image from '@ohos.multimedia.image';
import { HashMap } from '@kit.ArkTS';
import { EventChannel, Log } from '@ohos/flutter_ohos';
import { MethodResult } from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import { SurfaceTextureEntry } from '@ohos/flutter_ohos/src/main/ets/view/TextureRegistry';
import { CameraFeatureFactory } from './features/CameraFeatureFactory';
import { DartMessenger } from './DartMessenger';
import { CameraProperties } from './CameraProperties';
import { ResolutionPreset } from './types/ResolutionPreset';
import { CameraCaptureCallback, CameraCaptureStateListener } from './CameraCaptureCallback';
import { CameraFeatures } from './features/CameraFeatures';
import { CaptureTimeoutsWrapper } from './types/CaptureTimeoutsWrapper';
import { CameraCaptureProperties } from './types/CameraCaptureProperties';
import { ResolutionFeature } from './features/resolution/ResolutionFeature';
import { CameraUtils } from './CameraUtils';
import { VideoRenderer } from './VideoRenderer';
import { ImageStreamReader } from './media/ImageStreamReader';
import { BusinessError } from '@kit.BasicServicesKit';
import { CameraState } from './CameraState';
import { AutoFocusFeature } from './features/autofocus/AutoFocusFeature';
import { DeviceOrientationManager } from './features/sensororientation/DeviceOrientationManager';
import { Point } from './features/Point';
import { FlashFeature } from './features/flash/FlashFeature';
import { ExposureLockFeature } from './features/exposurelock/ExposureLockFeature';
import { ExposurePointFeature } from './features/exposurepoint/ExposurePointFeature';
import { ExposureOffsetFeature } from './features/exposureoffset/ExposureOffsetFeature';
import { FocusPointFeature } from './features/focuspoint/FocusPointFeature';
import { ZoomLevelFeature } from './features/zoomlevel/ZoomLevelFeature';
import { EventSink, StreamHandler } from '@ohos/flutter_ohos/src/main/ets/plugin/common/EventChannel';
import { FocusMode } from './features/autofocus/FocusMode';
import { ExposureMode } from './features/exposurelock/ExposureMode';
import photoAccessHelper from '@ohos.file.photoAccessHelper';
import { DeviceOrientation } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/systemchannels/PlatformChannel';
import display from '@ohos.display';
import { UIContext } from '@kit.ArkUI';

const TAG = "Camera";

const FOUR = 4; // format
const EIGHT = 8; // capacity
const FOUR_THOUSAND_AND_SIXTY_NINE = 4096; // buffer大小

const supportedImageFormats: HashMap<string, image.ImageFormat> = new HashMap();
supportedImageFormats.set("ycbr422sp", image.ImageFormat.YCBCR_422_SP);
supportedImageFormats.set("jpeg", image.ImageFormat.JPEG);

export class Camera implements CameraCaptureStateListener {
  private static TAG: string = 'Camera';
  cameraFeatures: CameraFeatures;
  private imageFormatGroup: string | null = null;
  private videoRenderer: VideoRenderer | null = null;
  private flutterTexture: SurfaceTextureEntry;
  private resolutionPreset: ResolutionPreset;
  private enableAudio: boolean;
  private applicationContext: Context;
  dartMessenger: DartMessenger;
  private cameraProperties: CameraProperties;
  private cameraFeatureFactory: CameraFeatureFactory;
  private ability: UIAbility;
  private cameraCaptureCallback: CameraCaptureCallback;
  private cameraDevice: camera.CameraDevice | null = null;
  imageStreamReader: ImageStreamReader | null = null;
  private pausedPreview: boolean = false; // 暂停预览
  private captureTimeouts: CaptureTimeoutsWrapper;
  private captureProps: CameraCaptureProperties;
  // private cameraManager: camera.CameraManager;
  private mAvRecorder: media.AVRecorder | null = null;
  // private videoOutput: camera.VideoOutput | null = null;
  /** True when recording video. */
  private recordingVideo: boolean = false;
  private captureFile: fs.File | null = null;
  private initialCameraFacing: number = 0;
  private cameras: Array<camera.CameraDevice> | null = null;
  private fd: number = -1;
  private mCurrentSession: camera.PhotoSession | camera.VideoSession | null = null;
  private mCameraInput: camera.CameraInput | null = null;
  private mPreviewOutput: camera.PreviewOutput | null = null; // 第一路预览流
  private mPreviewOutput2: camera.PreviewOutput | null = null; // 第二路预览流
  private mPhotoOutPut: camera.PhotoOutput | null = null;
  private mVideoOutput: camera.VideoOutput | null = null;
  private isVideoMode: boolean = false; // 视频模式
  private aVRecorderProfile: media.AVRecorderProfile = {
    audioChannels: 2,
    audioCodec: media.CodecMimeType.AUDIO_AAC,
    audioBitrate: 48000,
    audioSampleRate: 48000,
    fileFormat: media.ContainerFormatType.CFT_MPEG_4, // 视频文件封装格式，只支持MP4
    videoBitrate: 100000000, // 视频比特率
    videoCodec: media.CodecMimeType.VIDEO_AVC, // 视频文件编码格式，支持mpeg4和avc两种格式
    videoFrameWidth: 1920, // 视频分辨率的宽
    videoFrameHeight: 1080, // 视频分辨率的高
    videoFrameRate: 30 // 视频帧率
  };
  private phAccessHelper: photoAccessHelper.PhotoAccessHelper;
  private videoPath: string | undefined = undefined;
  private mVideoId: string | undefined = undefined;
  private takePictureResult: MethodResult | undefined;
  private takePictureName: string = '';

  constructor(
    ability: UIAbility,
    flutterTexture: SurfaceTextureEntry,
    cameraFeatureFactory: CameraFeatureFactory,
    dartMessenger: DartMessenger,
    cameraProperties: CameraProperties,
    resolutionPreset: ResolutionPreset,
    enableAudio: boolean
  ) {
    if (ability == null) {
      throw new Error('No Ability available!');
    }

    this.ability = ability;
    this.enableAudio = enableAudio;
    this.flutterTexture = flutterTexture;
    this.dartMessenger = dartMessenger;
    this.applicationContext = ability.context;
    this.cameraProperties = cameraProperties;
    this.cameraFeatureFactory = cameraFeatureFactory;
    this.resolutionPreset = resolutionPreset;
    this.cameraFeatures =
      CameraFeatures.init(
        cameraFeatureFactory, cameraProperties, ability, dartMessenger, resolutionPreset);

    // Create capture callback.
    this.captureTimeouts = new CaptureTimeoutsWrapper(3000, 3000);
    this.captureProps = new CameraCaptureProperties();
    this.cameraCaptureCallback = CameraCaptureCallback.create(this, this.captureTimeouts, this.captureProps);

    this.phAccessHelper = photoAccessHelper.getPhotoAccessHelper(getContext(this));
  }


  public onConverged(): void {
  }

  public onPrecapture(): void {
  }

  public async open(imageFormatGroup: string | null): Promise<void> {
    this.imageFormatGroup = imageFormatGroup;
    const resolutionFeature: ResolutionFeature = this.cameraFeatures.getResolution();

    if (!resolutionFeature.checkIsSupported()) {
      this.dartMessenger.sendCameraErrorEvent(
        "Camera with name \""
          + this.cameraProperties.getCameraName()
          + "\" is not supported by this plugin.");
      return;
    }

    let imageFormat: number = supportedImageFormats.get(imageFormatGroup);
    if (imageFormat == null) {
      Log.w(TAG, "The selected imageFormatGroup is not supported by ohos. Defaulting to yuv420")
      imageFormat = image.ImageFormat.JPEG
    }

    this.imageStreamReader = new ImageStreamReader(
      resolutionFeature.getPreviewSize(),
      imageFormat,
      1
    );

    if (this.mCameraInput != null) {
      this.mCameraInput.close();
    }
    // Open the camera.
    const cameraManager = CameraUtils.getCameraManager(this.ability.context);
    this.cameraDevice = CameraUtils.getCameraDevice(this.cameraProperties.getCameraName(), cameraManager);
    this.mCameraInput = cameraManager.createCameraInput(this.cameraDevice);
    this.mCameraInput.open().then(() => {
      try {
        this.startPreview();
        if (!this.recordingVideo) {
          this.dartMessenger.sendCameraInitializedEvent(
            resolutionFeature.getPreviewSize().width,
            resolutionFeature.getPreviewSize().height,
            ExposureMode.getValueForMode(this.cameraFeatures.getExposureLock().getValue()),
            FocusMode.getValueForMode(this.cameraFeatures.getAutoFocus().getValue()),
            this.cameraFeatures.getExposurePoint().checkIsSupported(),
            this.cameraFeatures.getFocusPoint().checkIsSupported()
          )
        }
      } catch (e) {
        this.dartMessenger.sendCameraErrorEvent(e.message);
        this.close();
      }
    }).catch((err: BusinessError) => {
      this.close();
      let errorDescription: string;
      switch (err.code) {
        case camera.CameraErrorCode.INVALID_ARGUMENT:
          errorDescription = "Can not use camera cause of conflict.";
          break;
        case camera.CameraErrorCode.DEVICE_DISABLED:
          errorDescription = "Camera disabled cause of security reason.";
          break;
        case camera.CameraErrorCode.SERVICE_FATAL_ERROR:
          errorDescription = "Camera service fatal error.";
          break;
        default:
          errorDescription = "Unknown camera error";
      }
      this.dartMessenger.sendCameraErrorEvent(errorDescription);
    });
  }

  getDeviceOrientationManager(): DeviceOrientationManager {
    return this.cameraFeatures?.getSensorOrientation().getDeviceOrientationManager();
  }

  setFocusPoint(result: MethodResult, point: Point) {
    const focusPointFeature: FocusPointFeature = this.cameraFeatures.getFocusPoint();
    focusPointFeature.setValue(point);

    const focusPoint: camera.Point | null
      = (point.x == null || point.y == null) ? null : { x: point.x, y: point.y };
    try {
      this.mCurrentSession!.setFocusPoint(focusPoint);
      result.success(null);
    } catch (error) {
      result.error("setFocusPointFailed", "Could not set focus point.", null);
    }
  }

  getFocusMode(result: MethodResult) {
    let nowFocusMode: camera.FocusMode = camera.FocusMode.FOCUS_MODE_AUTO

    try {
      // 获取当前对焦模式
      nowFocusMode = this.mCurrentSession!.getFocusMode();
      if (nowFocusMode == camera.FocusMode.FOCUS_MODE_MANUAL) {
        nowFocusMode = camera.FocusMode.FOCUS_MODE_AUTO
      } else if (nowFocusMode == camera.FocusMode.FOCUS_MODE_CONTINUOUS_AUTO) {
        nowFocusMode = camera.FocusMode.FOCUS_MODE_AUTO
      }
    } catch (error) {
      result?.error("getFocusModeFailed", "Could not get focus point", null)
    }

    this.setFocusMode(result, nowFocusMode);
  }

  setFocusMode(result: MethodResult, newMode: camera.FocusMode) {
    if (!this.mCurrentSession!.isFocusModeSupported(newMode)) {
      result.error("setFocusModeFailed", "The focus mode is unsupported.", null);
      return;
    }
    const autoFocusFeature: AutoFocusFeature = this.cameraFeatures.getAutoFocus();
    autoFocusFeature.setValue(newMode);

    try {
      this.mCurrentSession!.setFocusMode(newMode)
      result?.success(null)
    } catch (error) {
      result?.success(null)
    }
  }

  // 设置曝光补偿
  setExposureOffset(result: MethodResult, offset: number) {
    const exposureOffsetFeature: ExposureOffsetFeature = this.cameraFeatures.getExposureOffset();
    exposureOffsetFeature.setValue(offset, this.mCurrentSession!);

    try {
      this.mCurrentSession!.setExposureBias(offset);
      result.success(exposureOffsetFeature.getValue());
    } catch (error) {
      result.error("setExposureOffsetFailed", "Could not set exposure offset.", null);
    }
  }

  public getMaxZoomLevel(): number {
    return this.cameraFeatures.getZoomLevel().getMaximumZoomLevel(this.mCurrentSession!);
  }

  public getMinZoomLevel(): number {
    return this.cameraFeatures.getZoomLevel().getMinimumZoomLevel(this.mCurrentSession!);
  }

  public setZoomLevel(result: MethodResult, zoom: number): void {
    const zoomLevel: ZoomLevelFeature = this.cameraFeatures.getZoomLevel();
    let maxZoom: number = zoomLevel.getMaximumZoomLevel(this.mCurrentSession!);
    let minZoom: number = zoomLevel.getMinimumZoomLevel(this.mCurrentSession!);

    if (zoom > maxZoom || zoom < minZoom) {
      result.error("ZOOM_ERROR",
        "Zoom level out of bounds (zoom level should be between " + minZoom + " and " + maxZoom + ").", null);
      return;
    }

    zoomLevel.setValue(zoom);
    try {
      this.mCurrentSession!.setZoomRatio(zoom);
    } catch (error) {
      result.error("setZoomLevelFailed", "Could not set exposure point.", null);
    }
  }

  public lockCaptureOrientation(orientation: DeviceOrientation): void {
    this.cameraFeatures.getSensorOrientation().lockCaptureOrientation(orientation);
  }

  public unlockCaptureOrientation(): void {
    this.cameraFeatures.getSensorOrientation().unlockCaptureOrientation();
  }

  // 暂停预览
  public async pausePreview(result: MethodResult) {
    try {
      await this.mPreviewOutput?.stop();
      await this.mPreviewOutput2?.stop();
    } catch (e) {
    }
    this.pausedPreview = true;
    result.success(null);
  }

  // 恢复预览
  public async resumePreview(result: MethodResult) {
    try {
      if (this.pausedPreview) {
        await this.mPreviewOutput?.start();
        await this.mPreviewOutput2?.start();
      }
    } catch (e) {
    }
    this.pausedPreview = false;
    result.success(null);
  }

  // 设置曝光区域中心点
  setExposurePoint(result: MethodResult, point: Point) {
    const exposurePointFeature: ExposurePointFeature = this.cameraFeatures.getExposurePoint();
    exposurePointFeature.setValue(point);

    const exposurePoint: camera.Point | null
      = (point.x == null || point.y == null) ? null : { x: point.x, y: point.y };

    try {
      this.mCurrentSession!.setMeteringPoint(exposurePoint);
      result.success(null);
    } catch (error) {
      result.error("setExposurePointFailed", "Could not set exposure point.", null);
    }
  }

  // 设置曝光模式。
  // 进行设置之前，需要先检查设备是否支持指定的曝光模式，可使用方法isExposureModeSupported。
  setExposureMode(result: MethodResult, newMode: camera.ExposureMode) {
    if (!CameraUtils.isExposureModeSupported(this.mCurrentSession!, newMode)) {
      result.error("setExposureModeFailed", "The exposure mode is unsupported.", null);
      return;
    }

    let modeExistence: boolean = false;
    Object.values(camera.ExposureMode).forEach(async (value) => {
      if (newMode == value) {
        modeExistence = true
      }
    })

    if (!modeExistence) {
      result.error("setExposureModeFailed", "The exposure mode is unsupported.", null);
      return;
    }

    const exposureLockFeature: ExposureLockFeature = this.cameraFeatures.getExposureLock();
    exposureLockFeature.setValue(newMode);

    try {
      this.mCurrentSession!.setExposureMode(newMode);
      result.success(null)
    } catch (error) {
      result.success(null)
    }
  }

  // 设置闪光灯模式。
  // 进行设置之前，需要先检查：
  // 设备是否支持闪光灯，可使用方法hasFlash。
  // 设备是否支持指定的闪光灯模式，可使用方法isFlashModeSupported。
  setFlashMode(result: MethodResult, newMode: camera.FlashMode) {
    if (!CameraUtils.hasFlash(this.mCurrentSession!)) {
      result.error("setFlashModeFailed", "The camera device does not have flash.", null);
      return;
    }

    if (!CameraUtils.isFlashModeSupported(this.mCurrentSession!, newMode)) {
      result.error("setFlashModeFailed", " The flash mode is unsupported.", null);
      return;
    }

    // Save the new flash mode setting.
    const flashFeature: FlashFeature = this.cameraFeatures.getFlash();
    flashFeature.setValue(newMode);

    try {
      this.mCurrentSession!.setFlashMode(newMode);
      result.success(null);
    } catch (error) {
      result.error("setFlashModeFailed", "The setFlashMode call failed", null);
    }
  }

  getMinExposureOffset() {
    return this.cameraFeatures.getExposureOffset().getMinExposureOffset(this.mCurrentSession!);
  }

  getMaxExposureOffset() {
    return this.cameraFeatures.getExposureOffset().getMaxExposureOffset(this.mCurrentSession!);
  }

  getExposureOffsetStepSize() {
    return this.cameraFeatures.getExposureOffset().getExposureOffsetStepSize(this.mCurrentSession!);
  }

  async takePicture(result: MethodResult) {
    if (this.cameraCaptureCallback.getCameraState() != CameraState.STATE_PREVIEW) {
      result.error("captureAlreadyActive", "Picture is currently already being captured", null);
      return;
    }
    this.takePictureResult = result;
    this.takePictureName = '/IMG_' + Date.now().toString() + '.jpg';
    this.runPictureAutoFocus();
  }

  /** Start capturing a picture, doing autofocus first. */
  private runPictureAutoFocus() {
    this.cameraCaptureCallback.setCameraState(CameraState.STATE_WAITING_FOCUS);
    this.lockAutoFocus();
  }

  async lockAutoFocus(): Promise<void> {
    if (this.mCurrentSession == null) {
      console.error(TAG, "[unlockAutoFocus] captureSession null, returning");
      return;
    }

    let captureLocation: camera.Location = {
      latitude: 0,
      longitude: 0,
      altitude: 0,
    };
    let settings: camera.PhotoCaptureSetting = {
      quality: camera.QualityLevel.QUALITY_LEVEL_HIGH,
      rotation: camera.ImageRotation.ROTATION_0,
      location: captureLocation,
      mirror: false,
    };

    this.cameraCaptureCallback.setCameraState(CameraState.STATE_CAPTURING);

    this.mPhotoOutPut?.capture(settings, (err: BusinessError) => {
      this.cameraCaptureCallback.setCameraState(CameraState.STATE_PREVIEW);
      if (err) {
        console.error(`Failed to capture the photo ${err.code}`);
        this.dartMessenger.sendCameraErrorEvent(err.message);
        return;
      }
    });
  }

  unlockAutoFocus(): void {
    if (this.mCurrentSession == null) {
      console.info("[unlockAutoFocus] captureSession null, returning");
      return;
    }
    try {

    } catch (e) {
      this.dartMessenger.sendCameraErrorEvent(e.message)
      return;
    }
  }

  startVideoRecording(result: MethodResult, imageStreamChannel: EventChannel | null) {
    this.prepareRecording(result);

    if (imageStreamChannel != null) {
      this.setStreamHandler(imageStreamChannel);
    }

    this.initialCameraFacing = this.cameraProperties.getLensFacing();
    this.recordingVideo = true;

    try {
      // 开始录制
      this.startCapture(true, imageStreamChannel != null);
      result.success(null);
    } catch (e) {
      this.recordingVideo = false;
      this.captureFile = null;
      result.error("videoRecordingFailed", e.getMessage(), null);
    }
  }

  async prepareRecording(result: MethodResult): Promise<void> {
    this.cameraFeatures.setAutoFocus(this.cameraFeatureFactory.createAutoFocusFeature(this.cameraProperties, true));
  }

  async stopVideoRecording(result: MethodResult) {
    if (!this.recordingVideo) {
      result.success(null);
      return;
    }
    this.cameraFeatures.setAutoFocus(this.cameraFeatureFactory.createAutoFocusFeature(this.cameraProperties, false));
    try {
      // 仅在started和paused状态下调用stop为合理状态切换
      if (this.mAvRecorder != undefined &&
        (this.mAvRecorder.state === 'started' || this.mAvRecorder.state === 'paused')) {
        // 停止录像
        await this.mAvRecorder?.stop();
        this.mAvRecorder?.release().then(() => {
          this.recordingVideo = false;
          // 停止录像输出流
          this.mVideoOutput?.stop();
          this.videoPath = this.captureFile?.path;
          fs.close(this.captureFile);
          result.success(this.videoPath);
          this.captureFile = null;
          this.isVideoMode = false;
          this.startPreview();
        });
      }
    } catch (e) {
      Log.d(TAG, "videoSession stop error")
    }
  }

  startPreview() {
    if (this.recordingVideo) {
      this.startPreviewWithVideo();
    } else {
      this.startRegularPreview();
    }
  }

  async startRegularPreview() {
    Log.i(TAG, "startPreview");
    this.createCaptureSession(false, false);
  }

  // 开启录像预览
  async startPreviewWithVideo() {
    const cameraManager = CameraUtils.getCameraManager(this.ability.context);
    const cameraOutputCapability =
      CameraUtils.getSupportedOutputCapability(this.cameraDevice!, camera.SceneMode.NORMAL_VIDEO,
        cameraManager);
    let previewProfile = cameraOutputCapability.previewProfiles.find((profile: camera.Profile) => {
      return profile.size.width === this.aVRecorderProfile.videoFrameWidth &&
        profile.size.height === this.aVRecorderProfile.videoFrameHeight;
    });
    this.mPreviewOutput = cameraManager.createPreviewOutput(previewProfile, this.flutterTexture.getSurfaceId()
      .toString());
    let videoProfilesArray: Array<camera.VideoProfile> = cameraOutputCapability.videoProfiles;
    let videoProfile: undefined | camera.VideoProfile = videoProfilesArray.find((profile: camera.VideoProfile) => {
      return profile.size.width === this.aVRecorderProfile.videoFrameWidth &&
        profile.size.height === this.aVRecorderProfile.videoFrameHeight;
    })

    let previewOutput = await this.createPreviewOutput(camera.SceneMode.NORMAL_VIDEO);
    let videoOutput = this.createVideoOutput();

    this.mCurrentSession = cameraManager.createSession(camera.SceneMode.NORMAL_VIDEO) as camera.VideoSession;
    this.mCurrentSession.beginConfig();
    this.mCurrentSession.addInput(this.mCameraInput);
    this.mCurrentSession.addOutput(previewOutput);
    this.mCurrentSession.addOutput(videoOutput);
    await this.mCurrentSession?.commitConfig();
    await this.mCurrentSession?.start();


    if (this.pausedPreview) {
      this.mPreviewOutput.stop();
    }
    if (this.recordingVideo && this.mAvRecorder != undefined && this.mAvRecorder.state === 'paused') {
      // 录像中且暂停状态
    } else {
      await this.mAvRecorder?.start();
    }
  }


  async pauseVideoRecording(result: MethodResult) {
    if (!this.recordingVideo) {
      result.success(null);
      return;
    }

    try {
      if (this.mAvRecorder != null && this.mAvRecorder.state === 'started') { // 仅在started状态下调用pause为合理状态切换
        await this.mAvRecorder.pause();
      }
    } catch (e) {
      Log.d(TAG, "pauseVideoRecording error")
      result.error("videoRecordingFailed", e.getMessage(), null);
      return;
    }
    result.success(null);
  }

  async resumeVideoRecording(result: MethodResult) {
    if (!this.recordingVideo) {
      result.success(null);
      return;
    }
    try {
      if (this.mAvRecorder != null && this.mAvRecorder.state === 'paused') { // 仅在paused状态下调用resume为合理状态切换
        await this.mAvRecorder.resume();
      } else {
        result.error(
          "videoRecordingFailed", "avRecorder state is not paused", null);
        return;
      }
    } catch (e) {
      result.error("videoRecordingFailed", e.getMessage(), null);
      return;
    }
    result.success(null);
  }

  startPreviewWithImageStream(imageStreamChannel: EventChannel) {
    this.setStreamHandler(imageStreamChannel);
    this.createCaptureSession(false, true);
    Log.i(TAG, "startPreviewWithImageStream");
  }

  async createCaptureSession(record: boolean, stream: boolean) {
    this.closeSession();
    let mode = record ? camera.SceneMode.NORMAL_VIDEO : camera.SceneMode.NORMAL_PHOTO;
    let cameraManager = CameraUtils.getCameraManager(this.ability.context);
    let captureSession = cameraManager.createSession(mode);
    let previewOutput = await this.createPreviewOutput(mode);
    await this.mCameraInput?.open();
    captureSession.beginConfig();
    captureSession.addInput(this.mCameraInput);
    captureSession.addOutput(previewOutput);
    if (stream) {
      let previewOutput2 = await this.createPreviewOutput(mode, stream);
      captureSession.addOutput(previewOutput2);
    }
    if (record) {
      let videoOutput = this.createVideoOutput();
      captureSession.addOutput(videoOutput);
      await captureSession.commitConfig();
      await captureSession.start();
      await videoOutput.start();
      this.mCurrentSession = (captureSession as camera.VideoSession);
    } else {
      let photoOutput = this.createPhotoOutput();
      captureSession.addOutput(photoOutput);
      await captureSession.commitConfig();
      await captureSession.start();
      this.mCurrentSession = (captureSession as camera.PhotoSession);
    }

    if (this.mCurrentSession && !this.mCurrentSession.getFlashMode()) {
      this.mCurrentSession.setFlashMode(camera.FlashMode.FLASH_MODE_AUTO)
    }
    if (this.pausedPreview) {
      await this.mPreviewOutput?.stop();
      await this.mPreviewOutput2?.stop();
    }
    if (record) {
      await this.mAvRecorder?.start();
    }
  }

  async closeSession() {
    if (this.mCurrentSession != null) {
      await this.mCurrentSession.release();
      this.mPreviewOutput = null;
      this.mPreviewOutput2 = null;
      this.mPhotoOutPut = null;
      this.mVideoOutput = null;
    }
  }

  async createPreviewOutput(mode: camera.SceneMode, stream?: boolean): Promise<camera.PreviewOutput> {
    const cameraManager = CameraUtils.getCameraManager(this.ability.context);
    const cameraOutputCapability =
      CameraUtils.getSupportedOutputCapability(this.cameraDevice!, mode, cameraManager)
    let captureSize: camera.Size = this.cameraFeatures.getResolution().getCaptureSize();
    let profile = cameraOutputCapability.previewProfiles.find((profile: camera.Profile) => {
      return profile.size.width === captureSize.width && profile.size.height === captureSize.height;
    });
    let previewOutput: camera.PreviewOutput;
    if (stream) {
      // 创建第二路预览流
      let imageReceiverSurfaceId: string = await this.imageStreamReader!.getReceivingSurfaceId();
      previewOutput = cameraManager.createPreviewOutput(profile, imageReceiverSurfaceId);
      this.mPreviewOutput2 = previewOutput;
    } else {
      // 创建第一路预览流
      previewOutput = cameraManager.createPreviewOutput(profile, this.flutterTexture.getSurfaceId().toString());
      this.mPreviewOutput = previewOutput;
    }
    return previewOutput;
  }

  createPhotoOutput(): camera.PhotoOutput {
    const cameraManager = CameraUtils.getCameraManager(this.ability.context);
    const cameraOutputCapability =
      CameraUtils.getSupportedOutputCapability(this.cameraDevice!, camera.SceneMode.NORMAL_PHOTO, cameraManager)
    let captureSize: camera.Size = this.cameraFeatures.getResolution().getCaptureSize();
    let profile = cameraOutputCapability.photoProfiles.find((profile: camera.Profile) => {
      return profile.size.width === captureSize.width && profile.size.height === captureSize.height;
    });
    const photoOutPut = cameraManager.createPhotoOutput(profile);
    photoOutPut.on('photoAssetAvailable', (err: BusinessError, photoAsset: photoAccessHelper.PhotoAsset): void => {
      if (err) {
        this.takePictureResult?.error(err.code.toString(), err.message, err.data);
        return;
      }
      this.mediaLibRequestBuffer(photoAsset);
    });
    this.mPhotoOutPut = photoOutPut;
    return photoOutPut;
  }

  createVideoOutput(): camera.VideoOutput {
    const cameraManager = CameraUtils.getCameraManager(this.ability.context);
    const cameraOutputCapability =
      CameraUtils.getSupportedOutputCapability(this.cameraDevice!, camera.SceneMode.NORMAL_VIDEO, cameraManager)
    let videoProfilesArray: Array<camera.VideoProfile> = cameraOutputCapability.videoProfiles;
    let videoProfile: undefined | camera.VideoProfile = videoProfilesArray.find((profile: camera.VideoProfile) => {
      return profile.size.width === this.aVRecorderProfile.videoFrameWidth &&
        profile.size.height === this.aVRecorderProfile.videoFrameHeight;
    })
    let videoOutput = cameraManager.createVideoOutput(videoProfile, this.mVideoId);
    this.mVideoOutput = videoOutput;
    return videoOutput;
  }

  mediaLibRequestBuffer(photoAsset: photoAccessHelper.PhotoAsset) {
    let requestOptions: photoAccessHelper.RequestOptions = {
      deliveryMode: photoAccessHelper.DeliveryMode.BALANCE_MODE,
    }
    let that = this;
    photoAccessHelper.MediaAssetManager.requestImageData(this.applicationContext, photoAsset,
      requestOptions, {
        onDataPrepared(data: ArrayBuffer) {
          that.convertBufferToFile(data);
        }
      });
  }

  convertBufferToFile(data: ArrayBuffer) {
    let photoUri: string = getContext(this).cacheDir + this.takePictureName;
    let file: fs.File = fs.openSync(photoUri, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE);
    fs.write(file.fd, data).then(() => {
      fs.closeSync(file);
      if (this.takePictureResult) {
        this.takePictureResult.success(photoUri)
        this.takePictureResult = undefined;
      }
    });
  }

  closeRenderer() {
    if (this.videoRenderer != null) {
      this.videoRenderer.close();
      this.videoRenderer = null;
    }
  }

  async startCapture(record: boolean, stream: boolean) {
    if (!this.pausedPreview) {
      this.mCurrentSession?.stop();
    }
    this.isVideoMode = true;
    media.createAVRecorder(async (error, recorder) => {
      if (recorder != null) {
        this.mAvRecorder = recorder;
        let videoUri: string = this.ability.context.cacheDir + '/REC' + Date.now().toString() + '.mp4';
        this.captureFile = fs.openSync(videoUri, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE);
        let fd = this.captureFile.fd;
        let displayRotation = display.getDefaultDisplaySync().rotation;
        let previewRotation: camera.ImageRotation | undefined =
          this.mPreviewOutput?.getPreviewRotation(displayRotation);
        // 当前录像配置
        let aVRecorderConfig: media.AVRecorderConfig = {
          audioSourceType: media.AudioSourceType.AUDIO_SOURCE_TYPE_MIC,
          videoSourceType: media.VideoSourceType.VIDEO_SOURCE_TYPE_SURFACE_YUV,
          profile: this.aVRecorderProfile,
          url: `fd://${fd}`,
          rotation: previewRotation,
        };
        await this.mAvRecorder.prepare(aVRecorderConfig).then(async () => {
          this.mVideoId = await this.mAvRecorder?.getInputSurface();
        });
        await this.createCaptureSession(record, stream);
      } else {
        Log.e(TAG, "startVideo createAVRecorder fail :" + error.message);
      }
    });
  }

  private setStreamHandler(imageStreamChannel: EventChannel): void {
    let that = this;
    let streamHandler: StreamHandler = {
      onListen(args: ESObject, imageStreamSink: EventSink): void {
        that.setImageStreamImageAvailableListener(imageStreamSink);
      },
      onCancel(args: ESObject): void {
        if (that.imageStreamReader == null) {
          return
        }
        that.imageStreamReader.removeListener()
      }
    }
    imageStreamChannel.setStreamHandler(streamHandler)
  }

  private setImageStreamImageAvailableListener(imageStreamSink: EventSink) {
    if (this.imageStreamReader == null) {
      return;
    }
    this.imageStreamReader.subscribeListener(this.captureProps, imageStreamSink);
  }

  // 关闭摄像头输入流
  private async stopAndReleaseCamera() {
    if (this.mCameraInput != null) {
      await this.releaseSession();
      this.dartMessenger.sendCameraClosingEvent();
      this.mCameraInput = null;
    } else {
      this.closeCaptureSession();
    }
  }

  async closeCaptureSession() {
    if (this.mCurrentSession != null) {
      Log.i(TAG, "closeCaptureSession");
      await this.mCurrentSession.stop();
      this.mCurrentSession = null;
    }
  }

  public setDescriptionWhileRecording(result: MethodResult, properties: CameraProperties) {
    result.error("error", "Camera switching is not supported while recording.", null);
    return;
  }

  dispose() {
    Log.i(TAG, "dispose");
    this.close();
    this.getDeviceOrientationManager().stop();
  }

  public async close() {
    Log.i(TAG, "close");

    await this.stopAndReleaseCamera();
    if (this.imageStreamReader != null) {
      try {
        this.imageStreamReader.close();
        this.imageStreamReader = null;
      } catch (e) {
      }
    }
    if (this.mAvRecorder != null) {
      try {
        this.mAvRecorder.reset();
        this.mAvRecorder.release();
        this.mAvRecorder = null;
      } catch (e) {
      }
    }
  }

  async releaseSession() {
    await this.mCurrentSession?.stop();
    await this.mCameraInput?.close();
    await this.mPreviewOutput?.release();
    await this.mPreviewOutput2?.release();
    await this.mPhotoOutPut?.release();
    await this.mCurrentSession?.release();
    this.mCurrentSession = null;
  }
}