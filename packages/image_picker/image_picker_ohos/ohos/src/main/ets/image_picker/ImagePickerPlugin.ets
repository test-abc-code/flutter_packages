/*
 * Copyright (c) 2023 Hunan OpenValley Digital Industry Development Co., Ltd.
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
import { AbilityLifecycleCallback, common } from '@kit.AbilityKit';
import {
  AbilityAware,
  AbilityPluginBinding,
  BinaryMessenger,
  FlutterPlugin,
  FlutterPluginBinding,
  Log
} from '@ohos/flutter_ohos';

import ImagePickerDelegate, { CameraDevice } from './ImagePickerDelegate';
import {
  GeneralOptions,
  ImagePickerApi,
  ImageSelectionOptions,
  SourceSpecification,
  Result,
  SourceType,
  MediaSelectionOptions,
  CacheRetrievalResult,
  VideoSelectionOptions,
  SourceCamera,
  FlutterError
} from './Messages';
import ImagePickerCache from './ImagePickerCache';
import ExifDataCopier from './ExifDataCopier';
import ImageResizer from './ImageResizer';
import ArrayList from '@ohos.util.ArrayList';

const TAG: string = "ImagePickerPlugin";

//export default class ImagePickerPlugin implements FlutterPlugin, AbilityAware, ImagePickerApi {
export default class ImagePickerPlugin implements FlutterPlugin, AbilityAware {
  private static TAG = "ImagePickerPlugin";
  private pluginBinding: FlutterPluginBinding | null = null;
  private state: AbilityState | null = null;

  getUniqueClassName(): string {
    return ImagePickerPlugin.TAG;
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    this.pluginBinding = binding;
  }

  onDetachedFromEngine(binding: FlutterPluginBinding): void {
    this.pluginBinding = null;
  }

  onAttachedToAbility(binding: AbilityPluginBinding): void {
    Log.i(TAG, "onAttachedToAbility");
    if (!this.pluginBinding) {
      return
    }
    this.setup(this.pluginBinding.getBinaryMessenger(), binding.getAbilityContext(), binding);
  }

  onDetachedFromAbility(): void {
    if (this.state != null) {
      this.state.release();
      this.state = null;
    }
  }

  setup(messenger: BinaryMessenger, context: common.UIAbilityContext, binding: AbilityPluginBinding): void {
    this.state = new AbilityState(context, null, messenger, this as ESObject, binding);
  }

  constructor(delegate?: ImagePickerDelegate, context?: common.UIAbilityContext) {
    if (delegate != null && context != null) {
      this.state = new AbilityState(context, delegate);
    }
  }

  async pickImages(source: SourceSpecification, options: ImageSelectionOptions, generalOptions: GeneralOptions, result: Result<ArrayList<string>>): Promise<void> {
    let delegate: ImagePickerDelegate | null = this.getImagePickerDelegate();
    if (delegate == null) {
      let temp: Error =
      result.error(new FlutterError("no_ability", "image_picker plugin requires a foreground ability", null));
      return;
    }

    this.setCameraDevice(delegate, source);
    if (generalOptions.getAllowMultiple()) {
      delegate.chooseMultiImagesFromGallery(options, generalOptions.getUsePhotoPicker(), result);
    } else {
      switch (source.getType()) {
        case SourceType.GALLERY: {
          await delegate.chooseImageFromGallery(options, generalOptions.getUsePhotoPicker(), result);
          break;
        }
        case SourceType.CAMERA: {
          delegate.takeImageWithCamera(options, result);
        }
      }
    }
  }

  pickVideos(source: SourceSpecification, options: VideoSelectionOptions, generalOptions: GeneralOptions, result: Result<ArrayList<string>>): void {
    let delegate: ImagePickerDelegate | null = this.getImagePickerDelegate();
    if (delegate == null) {
      result.error(new FlutterError("no_ability", "image_pickerplugin requires a foreground ability", null));
      return;
    }

    this.setCameraDevice(delegate, source);
    if (generalOptions.getAllowMultiple()) {
      result.error(new FlutterError("no_ability", "image_pickerplugin requires a foreground ability", null));
    } else {
      switch (source.getType()) {
        case SourceType.GALLERY: {
          delegate.chooseVideoFromGallery(options, generalOptions.getUsePhotoPicker(), result);
          break;
        }
        case SourceType.CAMERA: {
          delegate.takeVideoWithCamera(options, result);
        }
      }
    }
  }

  pickMedia(mediaSelectionOptions: MediaSelectionOptions, generalOptions: GeneralOptions, result: Result<ArrayList<string>>): void {
    let delegate: ImagePickerDelegate | null = this.getImagePickerDelegate();
    if (delegate == null) {
      result.error(new FlutterError("no_ability", "image_pickerplugin requires a foreground ability", null));
      return;
    }
    delegate.chooseMediaFromGallery(mediaSelectionOptions, generalOptions, result);
  }

  async retrieveLostResults(): Promise<CacheRetrievalResult | null> {
    let delegate = this.getImagePickerDelegate();
    if (delegate == null) {
      throw new FlutterError("no_ability", "image_picker plugin requires a foreground ability", null);
    }
    return await delegate.retrieveLostImage().then((result) => {
      return result;
    });
  }

  getAbilityState(): AbilityState | null {
    return this.state;
  }

  static constructorDelegate(context: common.UIAbilityContext): ImagePickerDelegate {
    let cache: ImagePickerCache = new ImagePickerCache(context);
    let exifDataCopier: ExifDataCopier = new ExifDataCopier();
    let imageResizer: ImageResizer = new ImageResizer(context, exifDataCopier);
    return new ImagePickerDelegate(context, imageResizer, cache);
  }

  getImagePickerDelegate(): ImagePickerDelegate | null {
    if (this.state == null || this.state.getAbilityContext() == null) {
      return null;
    }
    return this.state.getDelegate();
  }

  setCameraDevice(delegate: ImagePickerDelegate, source: SourceSpecification) {
    let camera: SourceCamera = source.getCamera();
    if (camera != null) {
      let device: CameraDevice;
      switch (camera) {
        case SourceCamera.FRONT: {
          device = CameraDevice.FRONT;
          break;
        }
        case SourceCamera.REAR: {
          device = CameraDevice.REAR;
          break;
        }
      }
      delegate.setCameraDevice(device);
    }
  }
}

class AbilityState {
  private context: common.UIAbilityContext | null = null;
  private abilityBinding: AbilityPluginBinding | null = null;
  private messenger: BinaryMessenger | null = null;
  private delegate: ImagePickerDelegate | null = null;
  private abilityLifecycleCallback: AbilityLifecycleCallback;

  constructor(context: common.UIAbilityContext, delegate?: ImagePickerDelegate | null, messenger?: BinaryMessenger, handler?: ImagePickerApi, abilityBinding?: AbilityPluginBinding) {
    this.context = context;
    this.abilityBinding = abilityBinding ?? null;
    this.messenger = messenger ?? null;
    this.delegate = delegate ?? null;

    this.abilityLifecycleCallback = {
      onAbilityCreate(ability) {
        console.log('AbilityLifecycleCallback onAbilityCreate.');
      },
      onWindowStageCreate(ability, windowStage) {
        console.log('AbilityLifecycleCallback onWindowStageCreate.');
      },
      onWindowStageActive(ability, windowStage) {
        console.log('AbilityLifecycleCallback onWindowStageActive.');
      },
      onWindowStageInactive(ability, windowStage) {
        console.log('AbilityLifecycleCallback onWindowStageInactive.');
      },
      onWindowStageDestroy(ability, windowStage) {
        console.log('AbilityLifecycleCallback onWindowStageDestroy.');
      },
      onAbilityDestroy(ability) {
        console.log('AbilityLifecycleCallback onAbilityDestroy.');
      },
      onAbilityForeground(ability) {
        console.log('AbilityLifecycleCallback onAbilityForeground.');
      },
      onAbilityBackground(ability) {
        console.log('AbilityLifecycleCallback onAbilityBackground.');
      },
      onAbilityContinue(ability) {
        console.log('AbilityLifecycleCallback onAbilityContinue.');
      }
    };

    this.delegate = ImagePickerPlugin.constructorDelegate(this.context);
    ImagePickerApi.setup(messenger as BinaryMessenger, handler);
  }

  release(): void {
    if (this.abilityBinding != null) {
      this.abilityBinding = null;
    }

    ImagePickerApi.setup(null, null);

    this.context = null;
    this.delegate = null;
  }

  getAbilityContext(): common.UIAbilityContext | null {
    return this.context;
  }

  getDelegate(): ImagePickerDelegate | null {
    return this.delegate;
  }
}
