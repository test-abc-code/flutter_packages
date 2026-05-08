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

import fs from '@ohos.file.fs';
import picker from '@ohos.file.picker';
import Log from '@ohos/flutter_ohos/src/main/ets/util/Log';
import { Result, FileTypes, FileResponse, FileSelectorApiCodec, wrapError } from './GeneratedFileSelectorApi'
import { BinaryMessenger } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BinaryMessenger';
import MessageCodec from '@ohos/flutter_ohos/src/main/ets/plugin/common/MessageCodec';
import BasicMessageChannel, { Reply } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BasicMessageChannel';
import { AbilityPluginBinding } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/ability/AbilityPluginBinding';
import common from '@ohos.app.ability.common';
import { photoPickerSelect, documentPickerSelect, filePicker, pickPhotoViewMimeType } from './FIleSelectorUtil'
import ArrayList from '@ohos.util.ArrayList';
import List from '@ohos.util.List';

const TAG = "FileSelectorApiImpl";
const DOCUMENT = "Document";
const TEXT_MIME_TYPE = "text/*";
const MIME_TYPE = "*/*";
const PICTURE = "Picture";
const TEXT = "Text";
export class FileSelectorApiImpl {

  binding: AbilityPluginBinding;

  constructor(binding: AbilityPluginBinding) {
    this.binding = binding;
  }

  openFileWithExtensions(initialDirectory: string, allowedTypes: FileTypes, result: Result<FileResponse>): void {
    Log.d(TAG, 'openFile mimeTypes:' + allowedTypes.mimeTypes
      + ' extensions:' + allowedTypes.extensions + ' dir:' + initialDirectory);

    // mimeTypes 为（image/*、video/*、*/*）执行PhotoViewPicker
    const photoMime: picker.PhotoViewMIMETypes | null = pickPhotoViewMimeType(allowedTypes.mimeTypes);
    if (photoMime !== null) {
      let photoOptions = new picker.PhotoSelectOptions();
      photoOptions.MIMEType = photoMime;
      photoOptions.maxSelectNumber = 1;
      photoPickerSelect(photoOptions, this.getContext()).then((res: picker.PhotoSelectResult) => {
        Log.i(TAG, 'PhotoViewPicker.select successfully, uri: ' + JSON.stringify(res));
        if (res == null || res.photoUris == null || res.photoUris.length === 0) {
          result.error(new Error('User cancelled or PhotoViewPicker returned empty result'));
          return;
        }
        FileSelectorApiImpl.toFileResponse(res.photoUris[0], photoMime, PICTURE)
          .then((file) => result.success(file))
          .catch((err: ESObject) => {
            Log.e(TAG, 'PhotoViewPicker toFileResponse failed: ' + err);
            result.error(err);
          });
      }).catch((err: ESObject) => {
        Log.e(TAG, 'PhotoViewPicker.select failed: ' + err);
        result.error(new Error('Failed to read file, err: ' + err));
      });
      return;
    }

    // 否则执行 DocumentViewPicker（filePicker 内部会同时处理 extensions + mimeTypes 反向映射）
    filePicker(initialDirectory, allowedTypes, 1).then(async (filePickerResult: ESObject) => {
      if (filePickerResult != undefined) {
        let fileUris = await this.getUrisForPaths(filePickerResult);
        let uri: string = fileUris[0];
        Log.i(TAG,'documentPickerSelect select file successfully, documentPicker uri: ' + uri);
        FileSelectorApiImpl.toFileResponse(uri, MIME_TYPE, uri.substring(uri.lastIndexOf("/") + 1))
          .then((file) => {
            result.success(file);
          }).catch((err: ESObject) => {
          Log.e(TAG, 'documentPickerSelect select file failed with err: ' + err);
          result.error(err);
        });
      } else {
        Log.e(TAG, 'documentPickerSelect select file failed with errCode: ' + filePickerResult);
        result.error(new Error("Failed to select file with errCode: " + filePickerResult))
      }
    });
  }

  openFilesWithExtensions(initialDirectory: string, allowedTypes: FileTypes, result: Result<Array<FileResponse>>): void {
    Log.d(TAG, 'openFiles mimeTypes:' + allowedTypes.mimeTypes
      + ' extensions:' + allowedTypes.extensions + ' dir:' + initialDirectory);

     // mimeTypes 为（image/*、video/*、*/*）执行PhotoViewPicker
    const photoMime: picker.PhotoViewMIMETypes | null = pickPhotoViewMimeType(allowedTypes.mimeTypes);
    if (photoMime !== null) {
      let photoOptions = new picker.PhotoSelectOptions();
      photoOptions.MIMEType = photoMime;
      photoOptions.maxSelectNumber = 9;
      photoPickerSelect(photoOptions, this.getContext()).then((res: picker.PhotoSelectResult) => {
        Log.i(TAG, 'PhotoViewPicker.select successfully, uris: ' + JSON.stringify(res));
        if (res == null || res.photoUris == null || res.photoUris.length === 0) {
          result.success([]);
          return;
        }
        FileSelectorApiImpl.toFileListResponse(res.photoUris, photoMime)
          .then((files) => result.success(files))
          .catch((err: ESObject) => {
            Log.e(TAG, 'PhotoViewPicker toFileListResponse failed: ' + err);
            result.error(err);
          });
      }).catch((err: ESObject) => {
        Log.e(TAG, 'PhotoViewPicker.select failed: ' + err);
        result.error(new Error('Failed to read files, err: ' + err));
      });
      return;
    }

    //否则执行 DocumentViewPicker（filePicker 内部会同时处理 extensions + mimeTypes 反向映射）
    filePicker(initialDirectory, allowedTypes).then((filePickerResult: ESObject) => {
      if (filePickerResult != undefined) {
        Log.i(TAG,'documentPickerSelect select files successfully, documentPicker uris: ' + filePickerResult);
        FileSelectorApiImpl.toFileListResponse(filePickerResult, MIME_TYPE)
          .then((file) => {
            result.success(file);
          }).catch((err: ESObject) => {
          Log.e(TAG, 'documentPickerSelect select files failed with err: ' + err);
          result.error(err);
        });
      } else {
        Log.e(TAG, 'documentPickerSelect select files failed with errCode: ' + filePickerResult);
        result.error(new Error("Failed to select files with errCode: " + filePickerResult))
      }
    });
  }

  openFile(initialDirectory: string, allowedTypes: FileTypes, result: Result<FileResponse>): void {
    if (allowedTypes.getMimeTypes().length == 0) {
      allowedTypes.setMimeTypes(tryConvertExtensionsToMimetypes(allowedTypes.getExtensions()));
    }
    Log.d(TAG, 'openFile types:' + allowedTypes.mimeTypes + ' dir:' + initialDirectory)
    for (let type of allowedTypes.getMimeTypes()) {
      Log.d(TAG, 'openFile type:' + type)
      switch (type) {
        case picker.PhotoViewMIMETypes.IMAGE_TYPE:
        case picker.PhotoViewMIMETypes.VIDEO_TYPE:
        case picker.PhotoViewMIMETypes.IMAGE_VIDEO_TYPE:
          try {
            let PhotoSelectOptions = new picker.PhotoSelectOptions();
            PhotoSelectOptions.MIMEType = type;
            PhotoSelectOptions.maxSelectNumber = 1;
            photoPickerSelect(PhotoSelectOptions, this.getContext()).then((PhotoSelectResult: picker.PhotoSelectResult) => {
              console.info('PhotoViewPicker.select successfully, PhotoSelectResult uri: ' + JSON.stringify(PhotoSelectResult));
              let res: picker.PhotoSelectResult = PhotoSelectResult;
              FileSelectorApiImpl.toFileResponse(res.photoUris[0] , type, PICTURE)
                .then((file) => {
                  result.success(file);
              }).catch((err: ESObject) => {
                  Log.e(TAG, 'PhotoViewPicker.select failed with err: ' + err);
                  result.error(err);
              });
            }).catch((err: ESObject) => {
              Log.e(TAG, 'PhotoViewPicker.select failed with err: ' + err);
              result.error(new Error("Failed to read file, err: " + err));
            });
          } catch (err) {
            console.error('PhotoViewPicker failed with err: ' + err);
            result.error(new Error("Failed to read file: " + initialDirectory));
          }
          break;
        case DOCUMENT:
          try {
            let documentSelectOptions = new picker.DocumentSelectOptions();
            documentSelectOptions.maxSelectNumber = 1;
            documentPickerSelect(documentSelectOptions, this.getContext()).then((documentPickerResult: ESObject) => {
              if (Number.isNaN(Number(documentPickerResult))) {
                let uri: string = documentPickerResult[0];
                Log.i(TAG,'documentPickerSelect select successfully, documentPicker uri: ' + uri);
                FileSelectorApiImpl.toFileResponse(uri, TEXT_MIME_TYPE, TEXT)
                  .then((file) => {
                    result.success(file);
                  }).catch((err: ESObject) => {
                  Log.e(TAG, 'documentPickerSelect select failed with err: ' + err);
                  result.error(err);
                });
              } else {
                Log.e(TAG, 'documentPickerSelect select failed with errCode: ' + documentPickerResult);
                result.error(new Error("Failed to select file with errCode: " + documentPickerResult))
              }
            });
          } catch (err) {
            Log.e(TAG, 'documentPickerSelect select failed with err: ' + err);
            result.error(new Error("Failed to read file: " + initialDirectory));
          }
          break;
        default :
          break;
      }
    }
  }

  getContext(): common.UIAbilityContext {
    return this.binding.getAbility().context;
  }

  openFiles(initialDirectory: string, allowedTypes: FileTypes, result: Result<Array<FileResponse>>): void {
    if (allowedTypes.getMimeTypes().length == 0) {
      allowedTypes.setMimeTypes(tryConvertExtensionsToMimetypes(allowedTypes.getExtensions()));
    }
    for (let type of allowedTypes.getMimeTypes()) {
      Log.d(TAG, 'openFiles type:' + type)
      switch (type) {
        case picker.PhotoViewMIMETypes.IMAGE_TYPE:
        case picker.PhotoViewMIMETypes.VIDEO_TYPE:
        case picker.PhotoViewMIMETypes.IMAGE_VIDEO_TYPE:
          try {
            let PhotoSelectOptions = new picker.PhotoSelectOptions();
            PhotoSelectOptions.MIMEType = type;
            PhotoSelectOptions.maxSelectNumber = 5;
            photoPickerSelect(PhotoSelectOptions, this.getContext()).then((PhotoSelectResult: picker.PhotoSelectResult) => {
              Log.i(TAG, 'PhotoViewPicker.select successfully, PhotoSelectResult uri: ' + JSON.stringify(PhotoSelectResult));
              const res: picker.PhotoSelectResult = PhotoSelectResult; //<picker.PhotoSelectResult>(PhotoSelectResult);
              FileSelectorApiImpl.toFileListResponse(res.photoUris, type)
                .then((files) => {
                  Log.i(TAG, 'PhotoViewPicker.select successfully, uri: ' + JSON.stringify(PhotoSelectResult));
                  result.success(files);
                }).catch((err: ESObject) => {
                  Log.e(TAG, 'PhotoViewPicker.select failed with err: ' + err);
                  result.error(err);
              });
            }).catch((err: ESObject) => {
              Log.e(TAG, 'PhotoViewPicker.select failed with err: ' + err);
              result.error(new Error("Failed to read file, err: " + err));
            });
          } catch (err) {
            Log.e(TAG, 'PhotoViewPicker failed with err: ' + err);
            result.error(new Error("Failed to read file: " + initialDirectory));
          }
          break;
        case DOCUMENT:
          try {
            let documentSelectOptions = new picker.DocumentSelectOptions();
            documentSelectOptions.maxSelectNumber = 5;
            documentPickerSelect(documentSelectOptions, this.getContext()).then((documentPickerResult: ESObject) => {
              if (Number.isNaN(Number(documentPickerResult))) {
                let pickerResult = documentPickerResult as Array<string>;
                Log.i(TAG,'documentPickerSelect select successfully, documentPicker uris: ' + pickerResult.toString());
                FileSelectorApiImpl.toFileListResponse(pickerResult, TEXT_MIME_TYPE)
                  .then((files) => {
                    result.success(files);
                  }).catch((err: ESObject) => {
                  Log.e(TAG, 'documentPickerSelect select failed with err: ' + err);
                  result.error(err);
                });
              } else {
                Log.e(TAG, 'documentPickerSelect select failed with errCode: ' + documentPickerResult);
                result.error(new Error("Failed to select file with errCode: " + documentPickerResult))
              }
            });
          } catch (err) {
            Log.e(TAG, 'documentPickerSelect select failed with err: ' + err);
            result.error(new Error("Failed to read file: " + initialDirectory));
          }
          break;
        default :
          break;
      }
    }
  }

  getDirectoryPath(initialDirectory: string, result: Result<string>): void {
    throw new Error('Method not implemented.')
  }

  async getUrisForPaths(paths: List<string>): Promise<Array<string>> {
    Log.i(TAG, "getUrisForPaths");
    let uris = new Array<string>();
    let folder: string = this.getContext().cacheDir;
    if (!fs.accessSync(folder)) {
      fs.mkdirSync(folder);
    }
    paths.forEach((path: string): void => {
      let oldFile: fs.File | null = null;
      try {
        oldFile = fs.openSync(path);
        let newFile: string = folder + '/' + oldFile.name;
        fs.copyFileSync(oldFile.fd, newFile);
        uris.push(newFile);
      } catch (err) {
        Log.e(TAG, 'Failed to getUrisForPaths for ' + path + ': ' + JSON.stringify(err));
      } finally {
        if (oldFile != null) {
          try {
            fs.closeSync(oldFile);
          } catch (closeErr) {
            Log.e(TAG, 'closeSync failed for ' + path + ': ' + JSON.stringify(closeErr));
          }
        }
      }
    });
    return uris;
  }

  static getCodec(): MessageCodec<ESObject> {
    return FileSelectorApiCodec.INSTANCE;
  }

  setup(binaryMessenger: BinaryMessenger, abilityPluginBinding: AbilityPluginBinding): void {
    let api = this;
    {
      this.binding = abilityPluginBinding;
      const channel: BasicMessageChannel<ESObject> = new BasicMessageChannel<ESObject>(
        binaryMessenger, "dev.flutter.pigeon.FileSelectorApi.openFile", FileSelectorApiImpl.getCodec());
      channel.setMessageHandler({
        onMessage(msg: ESObject, reply: Reply<ESObject>): void {
          Log.d(TAG, 'onMessage reply:' + reply)
          const wrapped: Array<ESObject> = new Array<ESObject>();
          const args: Array<ESObject> = msg as Array<ESObject>;
          const initialDirectoryArg = args[0] as string;
          const allowedTypesArg = args[1] as FileTypes;
          const resultCallback: Result<FileResponse> = new ResultBuilder((result: FileResponse): void => {
            wrapped.push(result);
            reply.reply(wrapped);
          },(error: Error): void => {
            const wrappedError: ArrayList<ESObject> = msg.wrapError(error);
            reply.reply(wrappedError);
          })
          api.openFileWithExtensions(initialDirectoryArg, allowedTypesArg, resultCallback);
        }
      });
    }
    {
      this.binding = abilityPluginBinding;
      const channel: BasicMessageChannel<ESObject>  = new BasicMessageChannel<ESObject>(
        binaryMessenger, "dev.flutter.pigeon.FileSelectorApi.openFiles", FileSelectorApiImpl.getCodec());
      channel.setMessageHandler({
        onMessage(msg: ESObject, reply: Reply<ESObject>): void {
          Log.d(TAG, 'onMessage reply:' + reply)
          const wrapped: Array<ESObject> = new Array<ESObject>();
          const args: Array<ESObject> = msg as Array<ESObject>;
          const initialDirectoryArg = args[0] as string;
          const allowedTypesArg = args[1] as FileTypes;
          const resultCallback: Result<Array<FileResponse>> = new ResultsBuilder((result: Array<FileResponse>): void => {
            wrapped.push(result);
            reply.reply(wrapped);
          },(error: Error): void => {
            const wrappedError: ArrayList<ESObject> = msg.wrapError(error);
            reply.reply(wrappedError);
          })
          api.openFilesWithExtensions(initialDirectoryArg, allowedTypesArg, resultCallback);
        }
      });
    }
  }

  static async toFileResponse(uri: string, type: string, name: string): Promise<FileResponse> {
    let file: fs.File | null = null;
    let stream: fs.Stream | null = null;
    try {
      file = fs.openSync(uri);
      stream = fs.fdopenStreamSync(file.fd, "r");
      let stat = fs.statSync(file.fd);
      let size: number = stat.size;
      let buffer = new ArrayBuffer(size);
      stream.readSync(buffer, { offset: 0, length: size });
      let byteArray = new Uint8Array(buffer);
      let response = new FileResponse(uri, type, name, size, byteArray);
      return new Promise<FileResponse>((resolve) => { resolve(response); });
    } finally {
      FileSelectorApiImpl.closeQuietly(stream, file, uri);
    }
  }

  static async toFileListResponse(uris: string[], type: string): Promise<Array<FileResponse>> {
    let files = new Array<FileResponse>();
    for (let i = 0; i < uris.length; i++) {
      let file: fs.File | null = null;
      let stream: fs.Stream | null = null;
      try {
        file = fs.openSync(uris[i]);
        stream = fs.fdopenStreamSync(file.fd, "r");
        let stat = fs.statSync(file.fd);
        let size: number = stat.size;
        let buffer = new ArrayBuffer(size);
        stream.readSync(buffer, { offset: 0, length: size });
        let byteArray = new Uint8Array(buffer);
        let response = new FileResponse(uris[i], type, uris[i].substring(uris[i].lastIndexOf("/") + 1), size, byteArray);
        files.push(response);
      } catch (err) {
        Log.e(TAG, 'toFileListResponse failed for ' + uris[i] + ': ' + JSON.stringify(err));
      } finally {
        FileSelectorApiImpl.closeQuietly(stream, file, uris[i]);
      }
    }

    return new Promise((resolve, reject) => {
      if (files.length > 0) {
        resolve(files);
      } else {
        reject(new Error('Read file list failed'))
      }
    })
  }

  /**
   * 静默关闭 stream + file，避免遮蔽外层真正的业务错误。
   * stream 必须先于 file 关闭：底层 stream 会复用 file 的 fd。
   */
  private static closeQuietly(stream: fs.Stream | null, file: fs.File | null, uri: string): void {
    if (stream != null) {
      try {
        stream.closeSync();
      } catch (e) {
        Log.e(TAG, 'stream close failed for ' + uri + ': ' + JSON.stringify(e));
      }
    }
    if (file != null) {
      try {
        fs.closeSync(file);
      } catch (e) {
        Log.e(TAG, 'file close failed for ' + uri + ': ' + JSON.stringify(e));
      }
    }
  }
}

function tryConvertExtensionsToMimetypes(list: Array<string>): Array<string> | null {
  if (list == undefined || list.length == 0) {
    Log.w(TAG, 'list is empty')
    return null;
  }
  let mimeTypes = new Array<string>()
  for (let str of list) {
    switch (str) {
      case 'png':
      case 'jpg':
      case 'jpeg':
        if (mimeTypes.indexOf(picker.PhotoViewMIMETypes.IMAGE_TYPE) == -1) {
          mimeTypes.push(picker.PhotoViewMIMETypes.IMAGE_TYPE)
        }
        break;
      case 'txt':
      case 'json':
      default :
        if (mimeTypes.indexOf(DOCUMENT) == -1) {
          mimeTypes.push(DOCUMENT);
        }
        break;
    }
  }
  return mimeTypes;
}

class ResultBuilder{
  success : (result: FileResponse)=>void
  error: (error: Error) =>void

  constructor(success:ESObject , error:ESObject) {
    this.success = success
    this.error = error
  }
}
class ResultsBuilder{
  success : (result: Array<FileResponse>)=>void
  error: (error: Error) =>void

  constructor(success:ESObject , error:ESObject) {
    this.success = success
    this.error = error
  }
}