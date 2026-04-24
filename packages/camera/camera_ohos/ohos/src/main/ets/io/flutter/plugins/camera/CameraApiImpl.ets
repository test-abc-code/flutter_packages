/*
 * Copyright (c) 2025 Hunan OpenValley Digital Industry Development Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *  http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { BinaryMessenger, MethodResult } from '@ohos/flutter_ohos';
import MethodChannel, { MethodResult as FlutterMethodResult } from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';
import Any from '@ohos/flutter_ohos/src/main/ets/plugin/common/Any';
import { CameraApi, PlatformCameraDescription, PlatformCameraLensDirection, PlatformMediaSettings, PlatformImageFormatGroup, PlatformDeviceOrientation, PlatformFlashMode, PlatformExposureMode, PlatformFocusMode, PlatformPoint, Result, CameraEventApi } from './Messages';
import { CameraUtils } from './CameraUtils';
import { FlashMode } from './features/flash/FlashMode';
import { ExposureMode } from './features/exposurelock/ExposureMode';
import { FocusMode } from './features/autofocus/FocusMode';
import { Point } from './features/Point';
import { Camera } from './Camera';
import { CameraPermissions } from './CameraPermissions';
import { DartMessenger } from './DartMessenger';
import { CameraProperties } from './CameraProperties';
import { CameraPropertiesImpl } from './CameraPropertiesImpl';
import { CameraFeatureFactoryImpl } from './features/CameraFeatureFactoryImpl';
import { ResolutionPreset, ResolutionPreset_valueOf } from './types/ResolutionPreset';
import { DeviceOrientation } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/systemchannels/PlatformChannel';
import { EventChannel, Log, TextureRegistry } from '@ohos/flutter_ohos';
import { SurfaceTextureEntry } from '@ohos/flutter_ohos/src/main/ets/view/TextureRegistry';
import { HashMap } from '@kit.ArkTS';
import { BusinessError } from '@kit.BasicServicesKit';
import camera from '@ohos.multimedia.camera';
import UIAbility from '@ohos.app.ability.UIAbility';
import common from '@ohos.app.ability.common';

const TAG: string = "CameraApiImpl";

const enum STATUS {
  DEFAULT,
  CREATE_ING,
  INITIALIZE_ING,
}

enum CAMERA {
  Back = 'back',
  Front = 'front',
  External = 'external',
}

// 定义参数对象接口
interface InitializeParams {
  imageFormatGroup: PlatformImageFormatGroup;
}

interface OrientationParams {
  orientation: string;
}

interface FlashModeParams {
  mode: string;
}

interface ExposureModeParams {
  mode: string;
}

interface ExposurePointParams {
  x: number;
  y: number;
}

interface VideoRecordingParams {
  enableStream: boolean;
}

interface ZoomParams {
  zoom: number;
}

interface ExposureOffsetParams {
  offset: number;
}

interface FocusModeParams {
  mode: string;
}

interface FocusPointParams {
  x?: number;
  y?: number;
  reset?: boolean;
}

interface CameraNameParams {
  cameraName: string;
}

interface DisposeParams {
  cameraId: number;
}

// 定义接口来解决类型问题
interface CallArgument {
  argument(key: string): string | number | boolean | null;
}

interface ResultCallback {
  success(cameraId: number): void;
  error(errorCode: string, errorMessage: string, errorDetails: Object): void;
}

interface ExceptionResultCallback {
  error(errorCode: string, errorMessage: string, errorDetails: Object): void;
}
// Add MethodResult interface for object literals
// Rename to avoid conflict with imported MethodResult
interface CameraMethodResult {
  success: (value: Any) => void;
  error: (errorCode: string, errorMessage: string, errorDetails: Any) => void;
  notImplemented: () => void;
}

export class CameraApiImpl extends CameraApi {
  getMinExposureOffset(): number {
    try {
      if (this.camera == null) {
        return 0.0;
      }
      return this.camera!.getMinExposureOffset();
    } catch (error) {
      console.error('getMinExposureOffset error:', error);
      return 0.0;
    }
  }

  getMaxExposureOffset(): number {
    try {
      if (this.camera == null) {
        return 0.0;
      }
      return this.camera!.getMaxExposureOffset();
    } catch (error) {
      console.error('getMaxExposureOffset error:', error);
      return 0.0;
    }
  }

  getExposureOffsetStepSize(): number {
    try {
      if (this.camera == null) {
        return 0.0;
      }
      return this.camera!.getExposureOffsetStepSize();
    } catch (error) {
      console.error('getExposureOffsetStepSize error:', error);
      return 0.0;
    }
  }
  // Fix method signature to match CameraApi interface
  // Pigeon host API 签名为同步 void，无法通过 Result 直接回传错误，
  // 因此底层 error/notImplemented/异常统一通过 DartMessenger.sendCameraErrorEvent
  // 上报给 Dart 端的 onCameraError 流，避免错误被静默吞掉。
  pausePreview(): void {
    if (this.camera == null) {
      Log.e(TAG, 'pausePreview: camera is null');
      return;
    }
    const cameraRef: Camera = this.camera;
    try {
      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          Log.i(TAG, 'pausePreview success');
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          Log.e(TAG, `pausePreview error: ${errorCode}: ${errorMessage}`);
          cameraRef.dartMessenger.sendCameraErrorEvent(
            `PAUSE_PREVIEW_ERROR: ${errorCode}: ${errorMessage}`);
        },
        notImplemented: () => {
          Log.e(TAG, 'pausePreview not implemented');
          cameraRef.dartMessenger.sendCameraErrorEvent(
            'PAUSE_PREVIEW_ERROR: not implemented');
        }
      };
      cameraRef.pausePreview(methodResult);
    } catch (error) {
      const message: string = (error as Error).message ?? String(error);
      Log.e(TAG, 'PAUSE_PREVIEW_ERROR: ' + message);
      try {
        cameraRef.dartMessenger.sendCameraErrorEvent('PAUSE_PREVIEW_ERROR: ' + message);
      } catch (sendErr) {
        Log.e(TAG, 'pausePreview: failed to send error event - ' + sendErr);
      }
    }
  }

  // Fix method signature to match CameraApi interface
  resumePreview(): void {
    if (this.camera == null) {
      Log.e(TAG, 'resumePreview: camera is null');
      return;
    }
    const cameraRef: Camera = this.camera;
    try {
      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          Log.i(TAG, 'resumePreview success');
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          Log.e(TAG, `resumePreview error: ${errorCode}: ${errorMessage}`);
          cameraRef.dartMessenger.sendCameraErrorEvent(
            `RESUME_PREVIEW_ERROR: ${errorCode}: ${errorMessage}`);
        },
        notImplemented: () => {
          Log.e(TAG, 'resumePreview not implemented');
          cameraRef.dartMessenger.sendCameraErrorEvent(
            'RESUME_PREVIEW_ERROR: not implemented');
        }
      };
      cameraRef.resumePreview(methodResult);
    } catch (error) {
      const message: string = (error as Error).message ?? String(error);
      Log.e(TAG, 'RESUME_PREVIEW_ERROR: ' + message);
      try {
        cameraRef.dartMessenger.sendCameraErrorEvent('RESUME_PREVIEW_ERROR: ' + message);
      } catch (sendErr) {
        Log.e(TAG, 'resumePreview: failed to send error event - ' + sendErr);
      }
    }
  }
  // resumePreview(): void {
  //   throw new Error('Method not implemented.');
  // }
  // 与 Android/iOS 保持一致，直接返回原始浮点变焦能力，不再做 Math.floor 截断，
  // 避免设备真实最大变焦（如 5.5x）被强制下取整为 5.0 而限制 UI 滑块上限。
  getMaxZoomLevel(): number {
    try {
      if (this.camera == null) {
        return 1.0;
      }
      return this.camera!.getMaxZoomLevel();
    } catch (error) {
      Log.e(TAG, 'getMaxZoomLevel error: ' + ((error as Error).message ?? String(error)));
      return 1.0;
    }
  }

  getMinZoomLevel(): number {
    try {
      if (this.camera == null) {
        return 1.0;
      }
      return this.camera!.getMinZoomLevel();
    } catch (error) {
      Log.e(TAG, 'getMinZoomLevel error: ' + ((error as Error).message ?? String(error)));
      return 1.0;
    }
  }

  setFocusPoint(point: PlatformPoint, result: Result<void>): void {
    try {
      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          result.success(undefined);
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          result.error(new Error(`${errorCode}: ${errorMessage}`));
        },
        notImplemented: () => {
          result.error(new Error('FOCUS_POINT_ERROR: Method not implemented'));
        }
      };
      this.camera!.setFocusPoint(methodResult, new Point(point.getX(), point.getY()));
    } catch (error) {
      result.error(new Error('FOCUS_POINT_ERROR: Failed to set focus point'));
    }
  }

  // Pigeon host API 签名为同步 Promise<void>，但 Pigeon 框架在 Messages.ets 的
  // dispatch 中不会 await 该 Promise，reject 出来的错误会以
  // "Unhandled promise rejection" 丢失。改为同步实现并通过
  // DartMessenger.sendCameraErrorEvent 把错误上报给 Dart onCameraError 流。
  setDescriptionWhileRecording(description: string): Promise<void> {
    if (this.camera == null) {
      Log.e(TAG, 'setDescriptionWhileRecording: camera is null');
      return Promise.resolve();
    }
    const cameraRef: Camera = this.camera;
    try {
      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          Log.i(TAG, 'setDescriptionWhileRecording success');
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          Log.e(TAG, `setDescriptionWhileRecording error: ${errorCode}: ${errorMessage}`);
          cameraRef.dartMessenger.sendCameraErrorEvent(
            `DESCRIPTION_WHILE_RECORDING_ERROR: ${errorCode}: ${errorMessage}`);
        },
        notImplemented: () => {
          Log.e(TAG, 'setDescriptionWhileRecording not implemented');
          cameraRef.dartMessenger.sendCameraErrorEvent(
            'DESCRIPTION_WHILE_RECORDING_ERROR: not implemented');
        }
      };
      const cameraProperties: CameraProperties =
        new CameraPropertiesImpl(description, CameraUtils.getCameraManager(this.context));
      cameraRef.setDescriptionWhileRecording(methodResult, cameraProperties);
    } catch (error) {
      const message: string = (error as Error).message ?? String(error);
      Log.e(TAG, 'DESCRIPTION_WHILE_RECORDING_ERROR: ' + message);
      try {
        cameraRef.dartMessenger.sendCameraErrorEvent(
          'DESCRIPTION_WHILE_RECORDING_ERROR: ' + message);
      } catch (sendErr) {
        Log.e(TAG, 'setDescriptionWhileRecording: failed to send error event - ' + sendErr);
      }
    }
    return Promise.resolve();
  }
  private methodChannel: MethodChannel;
  private binaryMessenger: BinaryMessenger;
  private context: common.Context;
  private ability: UIAbility;
  private textureRegistry: TextureRegistry;
  private imageStreamChannel: EventChannel;

  // 从 MethodCallHandlerImpl 移植的属性
  private cameraPermissions: CameraPermissions;
  private camera: Camera | null = null;
  private flutterTexture: SurfaceTextureEntry | null = null;
  private textureId: number = -1;
  private curStatus: STATUS = STATUS.DEFAULT;
  private currentImageFormat: string = 'jpeg';
  private currentResolutionPreset: ResolutionPreset = ResolutionPreset.medium;
  private currentEnableAudio: boolean = false;
  private cameraIdPositionMap: Map<string, camera.CameraPosition> = new Map();

  constructor(ability: UIAbility, binaryMessenger: BinaryMessenger, textureRegistry: TextureRegistry) {
    super();
    this.ability = ability;
    this.context = ability.context;
    this.binaryMessenger = binaryMessenger;
    this.textureRegistry = textureRegistry;
    this.methodChannel = new MethodChannel(binaryMessenger, 'plugins.flutter.io/camera_ohos');
    this.imageStreamChannel = new EventChannel(binaryMessenger, 'plugins.flutter.io/camera_ohos/imageStream');
    this.cameraPermissions = new CameraPermissions();

    // 确保状态正确初始化
    this.curStatus = STATUS.DEFAULT;
    this.textureId = -1;
    this.camera = null;
    this.flutterTexture = null;
  }

  // 添加正确的 create 方法实现以匹配 CameraApi 接口
  // 在 create 方法中增强错误处理
  create(cameraName: string, mediaSettings: PlatformMediaSettings, result: Result<number>): void {
    try {

      console.log('mediaSettings:', JSON.stringify(mediaSettings));

      if (this.curStatus != STATUS.DEFAULT) {
        result.success(-1);
        return;
      }
      this.curStatus = STATUS.CREATE_ING;

      if (this.camera) {
        this.camera.releaseCamera();
      }
      if (this.textureId > -1) {
        this.unregisterTexture(this.textureId);
      }

      // 检查权限
      this.cameraPermissions.requestPermissions(
        this.context,
        mediaSettings.getEnableAudio(),
        (errCode: string | null, errDesc: string | null) => {

          if (errCode == null) {
            try {

              this.registerCameraTexture();


              // 创建相机实例
              class CallArgumentImpl implements CallArgument {
                argument(key: string): string | number | boolean | null {
                  switch (key) {
                    case 'cameraName': return cameraName;
                    case 'resolutionPreset': return mediaSettings.getResolutionPreset();
                    case 'enableAudio': return mediaSettings.getEnableAudio();
                    default: return null;
                  }
                }
              }
              const call: CallArgument = new CallArgumentImpl();



              this.instantiateCamera(call, result);
            } catch (e) {

              this.curStatus = STATUS.DEFAULT;
              result.error(new Error(`CREATE_ERROR: ${(e as Error).message}`));
            }
          } else {

            this.curStatus = STATUS.DEFAULT;
            result.error(new Error(`${errCode}: ${errDesc}`));
          }
        }
      );
    } catch (error) {

      this.curStatus = STATUS.DEFAULT;
      result.error(new Error(`CREATE_ERROR: ${(error as Error).message}`));
    }
  }


  getAvailableCameras(): PlatformCameraDescription[] {
    try {
      try {
        const cameraManager = CameraUtils.getCameraManager(this.context);
        const devices = cameraManager.getSupportedCameras();
        for (const d of devices) {
          this.cameraIdPositionMap.set(d.cameraId, d.cameraPosition);
        }
      } catch (e) {
        Log.w(TAG, 'getAvailableCameras: failed to update cameraIdPositionMap: ' + e.message);
      }
      const cameras = CameraUtils.getAvailableCameras(this.context);
      return cameras.map(cameraMap => {
        const name = cameraMap.get('name') as string || '';
        const lensFacing = cameraMap.get('lensFacing')
        let lensDirection:PlatformCameraLensDirection = PlatformCameraLensDirection.back
        if (lensFacing === CAMERA.Back) {
          lensDirection = PlatformCameraLensDirection.back;
        } else if (lensFacing === CAMERA.Front) {
          lensDirection = PlatformCameraLensDirection.front;
        } else if (lensFacing === CAMERA.External) {
          lensDirection = PlatformCameraLensDirection.external;
        }
        const sensorOrientation = cameraMap.get('sensorOrientation') as number || 0;

        return new PlatformCameraDescription(name, lensDirection, sensorOrientation);
      });
    } catch (error) {
      console.error('getAvailableCameras error:', error);
      return [];
    }
  }

  private resolveCurrentCameraId(requestedCameraId: string): string {
    let currentDevices: camera.CameraDevice[] = [];
    try {
      const cameraManager = CameraUtils.getCameraManager(this.context);
      currentDevices = cameraManager.getSupportedCameras();
    } catch (e) {
      Log.w(TAG, 'resolveCurrentCameraId: getSupportedCameras failed: ' + e.message);
      return requestedCameraId;
    }
    if (currentDevices.some((d: camera.CameraDevice) => d.cameraId === requestedCameraId)) {
      return requestedCameraId;
    }
    const desiredPosition = this.cameraIdPositionMap.get(requestedCameraId);
    if (desiredPosition === undefined) {
      Log.w(TAG, `resolveCurrentCameraId: unknown camera ID '${requestedCameraId}', using as-is`);
      return requestedCameraId;
    }
    const matchingDevice = currentDevices.find((d: camera.CameraDevice) => d.cameraPosition === desiredPosition);
    if (matchingDevice) {
      Log.i(TAG, `resolveCurrentCameraId: resolved stale ID '${requestedCameraId}' (position=${desiredPosition}) → '${matchingDevice.cameraId}'`);
      return matchingDevice.cameraId;
    }
    Log.w(TAG, `resolveCurrentCameraId: no camera found for position ${desiredPosition}, using original ID '${requestedCameraId}'`);
    return requestedCameraId;
  }

  // 在 initialize 方法中增强错误处理
  // 注意：Pigeon 生成的 host API 接口签名为同步 void，但 Camera.open 内部为异步 Promise。
  // 为避免吞掉异步初始化错误，这里通过 .then/.catch 链显式处理 Promise，
  // 并在失败时通过 DartMessenger.sendCameraErrorEvent 通知 Dart 端，
  // 触发 onCameraError 流，使 Dart 侧的 initializeCamera Completer 能以错误结束。
  initialize(imageFormat: PlatformImageFormatGroup): void {
    this.curStatus = STATUS.INITIALIZE_ING;
    if (this.camera == null) {
      this.curStatus = STATUS.DEFAULT;
      Log.e(TAG, 'initialize: camera is null, did you call create() first?');
      return;
    }
    const imageFormatString = PlatformImageFormatGroup[imageFormat];
    this.currentImageFormat = imageFormatString;
    const cameraRef: Camera = this.camera;
    try {
      cameraRef.open(imageFormatString)
        .then((): void => {
          this.curStatus = STATUS.DEFAULT;
          Log.i(TAG, 'initialize: camera.open completed');
        })
        .catch((err: Error): void => {
          this.curStatus = STATUS.DEFAULT;
          const message: string = err && err.message ? err.message : String(err);
          Log.e(TAG, 'initialize: camera.open failed - ' + message);
          // Camera.open 内部失败路径自身会发送 sendCameraErrorEvent，
          // 这里再兜底一次，确保 Dart 端 onCameraError 一定能收到通知。
          try {
            cameraRef.dartMessenger.sendCameraErrorEvent('INITIALIZE_ERROR: ' + message);
          } catch (sendErr) {
            Log.e(TAG, 'initialize: failed to send camera error event - ' + sendErr);
          }
        });
    } catch (e) {
      // 同步异常路径
      this.curStatus = STATUS.DEFAULT;
      const message: string = (e as Error).message ?? String(e);
      Log.e(TAG, 'initialize: synchronous error - ' + message);
      try {
        cameraRef.dartMessenger.sendCameraErrorEvent('INITIALIZE_ERROR: ' + message);
      } catch (sendErr) {
        Log.e(TAG, 'initialize: failed to send camera error event - ' + sendErr);
      }
    }
  }

  // 在 dispose 方法中改进错误处理
  dispose(): void {
    try {
      // 先停止相机
      if (this.camera) {
        try {
          this.camera.close();
        } catch (closeError) {
          console.error(`Failed to close camera: ${closeError}`);
        }
        try {
          this.camera?.dispose();
          this.camera = null;

        } catch (disposeError) {
          console.error(`Failed to dispose camera: ${disposeError}`);
        }
      }
      // 释放纹理
      if (this.textureId > -1) {
        try {
          this.unregisterTexture(this.textureId);
        } catch (textureError) {
          console.error(`Failed to unregister texture: ${textureError}`);
        }
      }
    } catch (error) {
      console.error(`DISPOSE_ERROR: ${(error as Error).message}`);
    }
  }

  lockCaptureOrientation(orientation: PlatformDeviceOrientation): void {
    try {
      const deviceOrientation = CameraUtils.deserializeDeviceOrientation(PlatformDeviceOrientation[orientation]);
      this.camera!.lockCaptureOrientation(deviceOrientation);
      console.log('lockCaptureOrientation success');
    } catch (error) {
      console.error('lockCaptureOrientation error:', error);
    }
  }

  unlockCaptureOrientation(): void {
    try {
      this.camera!.unlockCaptureOrientation();
      console.log('unlockCaptureOrientation success');
    } catch (error) {
      console.error('unlockCaptureOrientation error:', error);
    }
  }

  takePicture(result: Result<string>): void {
    try {
      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          result.success(value as string);
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          result.error(new Error(`${errorCode}: ${errorMessage}`));
        },
        notImplemented: () => {
          result.error(new Error('TAKE_PICTURE_ERROR: Method not implemented'));
        }
      };
      this.camera!.takePicture(methodResult);
    } catch (error) {
      result.error(new Error('TAKE_PICTURE_ERROR: Failed to take picture'));
    }
  }

  startVideoRecording(enableStream: boolean): void {
    try {
      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          console.log('startVideoRecording success:', value);
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          console.error('startVideoRecording error:', errorCode, errorMessage);
        },
        notImplemented: () => {
          console.error('startVideoRecording not implemented');
        }
      };
      this.camera!.startVideoRecording(methodResult, enableStream ? this.imageStreamChannel : null);
    } catch (error) {
      console.error('startVideoRecording error:', error);
    }
  }

  stopVideoRecording(result: Result<string>): void {
    try {
      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          console.log('stopVideoRecording success:', value);
          result.success(value);
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          console.error('stopVideoRecording error:', errorCode, errorMessage);
          result.error(new Error(`${errorCode}: ${errorMessage}`));
        },
        notImplemented: () => {
          console.error('stopVideoRecording not implemented');
          result.error(new Error('STOP_VIDEO_RECORDING_ERROR: Method not implemented'));
        }
      };
      this.camera!.stopVideoRecording(methodResult);
    } catch (error) {
      console.error('stopVideoRecording error:', error);
      result.error(new Error('STOP_VIDEO_RECORDING_ERROR: Failed to stop video recording'));
    }
  }

  pauseVideoRecording(): void {
    try {
      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          console.log('pauseVideoRecording success:', value);
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          console.error('pauseVideoRecording error:', errorCode, errorMessage);
        },
        notImplemented: () => {
          console.error('pauseVideoRecording not implemented');
        }
      };
      this.camera!.pauseVideoRecording(methodResult);
    } catch (error) {
      console.error('pauseVideoRecording error:', error);
    }
  }

  resumeVideoRecording(): void {
    try {
      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          console.log('resumeVideoRecording success:', value);
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          console.error('resumeVideoRecording error:', errorCode, errorMessage);
        },
        notImplemented: () => {
          console.error('resumeVideoRecording not implemented');
        }
      };
      this.camera!.resumeVideoRecording(methodResult);
    } catch (error) {
      console.error('resumeVideoRecording error:', error);
    }
  }

  // Pigeon host API 签名为同步 void，异常通过 DartMessenger.sendCameraErrorEvent
  // 上报给 Dart 端 onCameraError 流，便于上层感知图像流启停失败。
  startImageStream(): void {
    if (this.camera == null) {
      Log.e(TAG, 'startImageStream: camera is null');
      return;
    }
    const cameraRef: Camera = this.camera;
    try {
      cameraRef.startPreviewWithImageStream(this.imageStreamChannel);
      Log.i(TAG, 'startImageStream success');
    } catch (error) {
      const message: string = (error as Error).message ?? String(error);
      Log.e(TAG, 'startImageStream error: ' + message);
      try {
        cameraRef.dartMessenger.sendCameraErrorEvent('START_IMAGE_STREAM_ERROR: ' + message);
      } catch (sendErr) {
        Log.e(TAG, 'startImageStream: failed to send error event - ' + sendErr);
      }
    }
  }

  stopImageStream(): void {
    if (this.camera == null) {
      Log.e(TAG, 'stopImageStream: camera is null');
      return;
    }
    const cameraRef: Camera = this.camera;
    try {
      cameraRef.startPreview();
      Log.i(TAG, 'stopImageStream success');
    } catch (error) {
      const message: string = (error as Error).message ?? String(error);
      Log.e(TAG, 'stopImageStream error: ' + message);
      try {
        cameraRef.dartMessenger.sendCameraErrorEvent('STOP_IMAGE_STREAM_ERROR: ' + message);
      } catch (sendErr) {
        Log.e(TAG, 'stopImageStream: failed to send error event - ' + sendErr);
      }
    }
  }

  setFlashMode(flashMode: PlatformFlashMode, result: Result<void>): void {
    try {
      const flashModeString = PlatformFlashMode[flashMode];
      const mode = FlashMode.getValueForString(flashModeString);
      if (mode == null) {
        result.error(new Error(`FLASH_MODE_ERROR: Unknown flash mode ${flashModeString}`));
        return;
      }

      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          result.success(undefined);
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          result.error(new Error(`${errorCode}: ${errorMessage}`));
        },
        notImplemented: () => {
          result.error(new Error('FLASH_MODE_ERROR: Method not implemented'));
        }
      };
      this.camera!.setFlashMode(methodResult, mode);
    } catch (error) {
      result.error(new Error('FLASH_MODE_ERROR: Failed to set flash mode'));
    }
  }

  setExposureMode(exposureMode: PlatformExposureMode, result: Result<void>): void {
    try {
      const exposureModeString = PlatformExposureMode[exposureMode];
      const mode = ExposureMode.getValueForString(exposureModeString);
      if (mode == null) {
        result.error(new Error(`EXPOSURE_MODE_ERROR: Unknown exposure mode ${exposureModeString}`));
        return;
      }

      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          result.success(undefined);
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          result.error(new Error(`${errorCode}: ${errorMessage}`));
        },
        notImplemented: () => {
          result.error(new Error('EXPOSURE_MODE_ERROR: Method not implemented'));
        }
      };
      this.camera!.setExposureMode(methodResult, mode);
    } catch (error) {
      result.error(new Error('EXPOSURE_MODE_ERROR: Failed to set exposure mode'));
    }
  }

  setExposurePoint(point: PlatformPoint, result: Result<void>): void {
    try {
      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          result.success(undefined);
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          result.error(new Error(`${errorCode}: ${errorMessage}`));
        },
        notImplemented: () => {
          result.error(new Error('EXPOSURE_POINT_ERROR: Method not implemented'));
        }
      };
      this.camera!.setExposurePoint(methodResult, new Point(point.getX(), point.getY()));
    } catch (error) {
      result.error(new Error('EXPOSURE_POINT_ERROR: Failed to set exposure point'));
    }
  }

  setExposureOffset(offset: number, result: Result<number>): void {
    try {
      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          result.success(value as number);
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          result.error(new Error(`${errorCode}: ${errorMessage}`));
        },
        notImplemented: () => {
          result.error(new Error('EXPOSURE_OFFSET_ERROR: Method not implemented'));
        }
      };
      this.camera!.setExposureOffset(methodResult, offset);
    } catch (error) {
      result.error(new Error('EXPOSURE_OFFSET_ERROR: Failed to set exposure offset'));
    }
  }

  // Pigeon host API 签名为同步 void，错误统一通过 DartMessenger.sendCameraErrorEvent
  // 上报给 Dart 端 onCameraError 流，避免错误被静默吞掉。
  setFocusMode(focusMode: PlatformFocusMode): void {
    if (this.camera == null) {
      Log.e(TAG, 'setFocusMode: camera is null');
      return;
    }
    const cameraRef: Camera = this.camera;
    try {
      const focusModeString = PlatformFocusMode[focusMode];
      const mode = FocusMode.getValueForString(focusModeString);
      if (mode == null) {
        const errMsg = `FOCUS_MODE_ERROR: Unknown focus mode ${focusModeString}`;
        Log.e(TAG, errMsg);
        cameraRef.dartMessenger.sendCameraErrorEvent(errMsg);
        return;
      }

      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          Log.i(TAG, 'setFocusMode success');
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          Log.e(TAG, `setFocusMode error: ${errorCode}: ${errorMessage}`);
          cameraRef.dartMessenger.sendCameraErrorEvent(
            `FOCUS_MODE_ERROR: ${errorCode}: ${errorMessage}`);
        },
        notImplemented: () => {
          Log.e(TAG, 'setFocusMode not implemented');
          cameraRef.dartMessenger.sendCameraErrorEvent('FOCUS_MODE_ERROR: not implemented');
        }
      };
      cameraRef.setFocusMode(methodResult, mode);
    } catch (error) {
      const message: string = (error as Error).message ?? String(error);
      Log.e(TAG, 'FOCUS_MODE_ERROR: ' + message);
      try {
        cameraRef.dartMessenger.sendCameraErrorEvent('FOCUS_MODE_ERROR: ' + message);
      } catch (sendErr) {
        Log.e(TAG, 'setFocusMode: failed to send error event - ' + sendErr);
      }
    }
  }

  setZoomLevel(zoom: number, result: Result<void>): void {
    try {
      if (this.camera == null) {
        result.error(new Error('ZOOM_ERROR: Camera not initialized'));
        return;
      }

      const methodResult: CameraMethodResult = {
        success: (value: Any) => {
          result.success(undefined);
        },
        error: (errorCode: string, errorMessage: string, errorDetails: Any) => {
          result.error(new Error(`${errorCode}: ${errorMessage}`));
        },
        notImplemented: () => {
          result.error(new Error('ZOOM_ERROR: Method not implemented'));
        }
      };
      this.camera.setZoomLevel(methodResult, zoom);
    } catch (error) {
      result.error(new Error('ZOOM_ERROR: Failed to set zoom level'));
    }
  }


  // 从 MethodCallHandlerImpl 移植的私有方法
  private registerCameraTexture(): void {
    this.textureId = this.textureRegistry.getTextureId();
    this.flutterTexture = this.textureRegistry.registerTexture(this.textureId);
  }

  private unregisterTexture(textureId: number): void {
    this.textureRegistry!.unregisterTexture(textureId);
    this.textureId = -1;
  }


  private instantiateCamera(call: CallArgument, result: Result<number>): void {
    let cameraName: string = call.argument('cameraName') as string;
    const resolutionPreset: ResolutionPreset = call.argument('resolutionPreset') as ResolutionPreset;
    let enableAudio: boolean = call.argument('enableAudio') as boolean;

    this.currentResolutionPreset = resolutionPreset;
    this.currentEnableAudio = enableAudio;
    cameraName = this.resolveCurrentCameraId(cameraName);
    const dartMessenger: DartMessenger =
      new DartMessenger(this.binaryMessenger, this.textureId);
    const cameraProperties: CameraProperties =
      new CameraPropertiesImpl(cameraName, CameraUtils.getCameraManager(this.context));

    this.camera =
      new Camera(
        this.ability,
        this.flutterTexture!,
        new CameraFeatureFactoryImpl(),
        dartMessenger,
        cameraProperties,
        resolutionPreset,
        enableAudio,
        this.cameraPermissions,
        this.textureRegistry);

    this.camera.onAutoSwitchToRearCamera = (): void => {
      this.switchToRearCamera().catch((e: Error): void =>
        Log.e(TAG, 'Auto switch to rear camera failed: ' + e.message));
    };

    const reply: HashMap<String, Object> = new HashMap();
    reply.set('cameraId', this.textureId);
    result.success(this.textureId);
  }


  private handleException(error: BusinessError, result: ExceptionResultCallback): void {
    if (Object.values(camera.CameraErrorCode).includes(error.code)) {
      const errorDetails: Record<string, string> = {};
      result.error("CameraError", error.message, errorDetails);
      return;
    }
    // 对于未知错误，也要抛出以确保错误不被静默处理
    const errorDetails: Record<string, string> = {};
    result.error('CAMERA_ERROR', error.message || 'Unknown error', errorDetails);
    // 同时抛出错误以保持与 MethodCallHandlerImpl 的一致性
    throw error as Error;
  }

  // 停止监听方法
  stopListening(): void {
    this.methodChannel.setMethodCallHandler(null);
  }

  prepareForVideoRecording(): void {
    console.log('prepareForVideoRecording success');
  }

  private async switchToRearCamera(): Promise<void> {
    const cameraManager = CameraUtils.getCameraManager(this.context);
    let allCameraDevices: camera.CameraDevice[];
    try {
      allCameraDevices = cameraManager.getSupportedCameras();
    } catch (e) {
      Log.e(TAG, 'switchToRearCamera: getSupportedCameras failed: ' + e.message);
      return;
    }

    const backCamera = allCameraDevices.find(
      (d: camera.CameraDevice) => d.cameraPosition === camera.CameraPosition.CAMERA_POSITION_BACK
    );
    if (!backCamera) {
      Log.w(TAG, 'switchToRearCamera: no rear camera found');
      return;
    }

    if (this.camera != null) {
      try {
        this.camera.onAutoSwitchToRearCamera = null; // 避免循环触发
        this.camera.close();
      } catch (e) {
        Log.e(TAG, 'switchToRearCamera: close current camera failed: ' + e.message);
      }
    }

    if (!this.flutterTexture) {
      Log.e(TAG, 'switchToRearCamera: flutterTexture is null, cannot proceed');
      return;
    }

    const dartMessenger = new DartMessenger(this.binaryMessenger, this.textureId);
    let cameraProperties: CameraProperties;
    try {
      cameraProperties = new CameraPropertiesImpl(backCamera.cameraId, cameraManager);
    } catch (e) {
      Log.e(TAG, 'switchToRearCamera: create CameraPropertiesImpl failed: ' + e.message);
      return;
    }

    this.camera = new Camera(
      this.ability,
      this.flutterTexture,
      new CameraFeatureFactoryImpl(),
      dartMessenger,
      cameraProperties,
      this.currentResolutionPreset,
      this.currentEnableAudio,
      this.cameraPermissions,
      this.textureRegistry
    );
    this.camera.onAutoSwitchToRearCamera = (): void => {
      this.switchToRearCamera().catch((e: Error): void =>
        Log.e(TAG, 'Auto switch to rear camera failed: ' + e.message));
    };

    try {
      await this.camera.open(this.currentImageFormat);
    } catch (e) {
      Log.e(TAG, 'switchToRearCamera: open rear camera failed: ' + e.message);
      return;
    }

    try {
      const cameraEventApi = new CameraEventApi(this.binaryMessenger);
      cameraEventApi.cameraSwitched('CAMERA_AUTO_SWITCHED_TO_REAR', { reply: () => {} });
    } catch (e) {
      Log.e(TAG, 'switchToRearCamera: send CAMERA_AUTO_SWITCHED_TO_REAR event failed: ' + e.message);
    }
  }
}
