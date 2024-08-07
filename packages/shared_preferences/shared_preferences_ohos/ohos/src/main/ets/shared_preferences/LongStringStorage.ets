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
import { BusinessError } from '@ohos.base';
import fs from '@ohos.file.fs';
import Log from '@ohos/flutter_ohos/src/main/ets/util/Log';

const PREFERENCES_LONG_STRING_DIR = 'preferences_long_string';
const TAG = "SharedPreferencesOhosPlugin";

export class LongStringStorage {
  /**
   * The root directory for file storage.
   */
  static rootDirectory: string;
  /**
   * Flag to determine whether to throw an error on failure.
   */
  static needThrowError = false;

  static inUse = false;

  /**
   * Initializes the root directory for file storage.
   *
   * @param {Context} context - The application context.
   */
  static async init(context: Context): Promise<void> {
    LongStringStorage.rootDirectory = `${context.filesDir}/${PREFERENCES_LONG_STRING_DIR}`;
    let exists: boolean = await fs.access(LongStringStorage.rootDirectory, fs.AccessModeType.EXIST);
    if (!exists) {
      return;
    }

    let files = await fs.listFile(LongStringStorage.rootDirectory);
    LongStringStorage.inUse = files.length > 0
  }

  /**
   * Stores a long string in a specified file.
   *
   * @param {string} fileName - The name of the file.
   * @param {string} longString - The string to be stored.
   * @returns {Promise<string | null>} A promise that resolves with the file path if successful, or null if an error occurs.
   * @throws {Error} Throws an error if writing to the file fails and LongStringStorage.needThrowError is true.
   */
  static async put(fileName: string, longString: string): Promise<string | null> {
    LongStringStorage.inUse = true;
    await LongStringStorage.createStorageDirectory();
    const filePath = `${LongStringStorage.rootDirectory}/${fileName}`;
    await LongStringStorage.delete(filePath);
    try {
      const file = fs.openSync(filePath, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE);
      await new Promise<void>((resolve, reject) => {
        fs.write(file.fd, longString, (err: BusinessError, writeLen: number) => {
          fs.closeSync(file);
          if (err) {
            let errorInfo = `Failed to write data to file. Error: ${err.message}, Code: ${err.code}`;
            Log.e(TAG, errorInfo);
            if (LongStringStorage.needThrowError) {
              throw new Error(errorInfo);
            } else {
              reject(err);
            }
          } else {
            Log.i(TAG, `Data successfully written to file. Size: ${writeLen}`);
            resolve();
          }
        });
      });
      return filePath;
    } catch (err) {
      let errorInfo = `Failed to store long string in file ${fileName}: ${err.message}`;
      Log.e(TAG, errorInfo);
      if (LongStringStorage.needThrowError) {
        throw new Error(errorInfo);
      }
      return null;
    }
  }

  /**
   * Retrieves the content of a specified file.
   *
   * @param {string} filePath - The path of the file.
   * @returns {Promise<string | undefined>} A promise that resolves with the file content or undefined if an error occurs.
   * @throws {Error} Throws an error if reading from the file fails and LongStringStorage.needThrowError is true.
   */
  static async get(filePath: string): Promise<string | undefined> {
    let exists: boolean = await fs.access(filePath, fs.AccessModeType.EXIST);
    if (!exists) {
      return undefined;
    }
    try {
      const content = await fs.readText(filePath);
      Log.i(TAG, `Successfully read text: ${content}`);
      return content;
    } catch (err) {
      let errorInfo = `Failed to read text from file. Error: ${err.message}, Code: ${err.code}`;
      Log.e(TAG, errorInfo);
      if (LongStringStorage.needThrowError) {
        throw new Error(errorInfo);
      } else {
        return undefined;
      }
    }
  }

  /**
   * Creates the root directory for file storage if it doesn't exist.
   *
   * @returns {Promise<void>} A promise that resolves when the directory is created or already exists.
   * @throws {Error} Throws an error if creating the directory fails and LongStringStorage.needThrowError is true.
   */
  static async createStorageDirectory(): Promise<void> {
    if (LongStringStorage.rootDirectory == null) {
      let errorInfo = 'Root directory does not exist. Please check if the context is correctly associated with the engine.';
      Log.e(TAG, errorInfo);
      if (LongStringStorage.needThrowError) {
        throw new Error(errorInfo);
      }
    }
    let exists: boolean = await fs.access(LongStringStorage.rootDirectory, fs.AccessModeType.EXIST);
    if (exists) {
      return;
    }
    try {
      await fs.mkdir(LongStringStorage.rootDirectory, true);
      Log.i(TAG, "Directory successfully created");
    } catch (err) {
      let errorInfo = `Failed to create directory. Error: ${err.message}, Code: ${err.code}`;
      Log.e(TAG, errorInfo);
      if (LongStringStorage.needThrowError) {
        throw new Error(errorInfo);
      }
    }
  }

  /**
   * Deletes a specified file from storage.
   *
   * @param {string} filePath - The path of the file to be deleted.
   * @returns {Promise<boolean>} A promise that resolves with true if the file was deleted, or false if the file does not exist or an error occurs.
   * @throws {Error} Throws an error if deleting the file fails and LongStringStorage.needThrowError is true.
   */
  static async delete(filePath: string): Promise<boolean> {
    let exists: boolean = await fs.access(filePath, fs.AccessModeType.EXIST);
    if (!exists) {
      Log.w(TAG, `Failed to delete. The file does not exist: ${filePath}`);
      return false;
    }

    return fs.unlink(filePath).then(() => {
      Log.i(TAG, `Successfully removed file: ${filePath}`);
      return true;
    }).catch((err: BusinessError) => {
      let errorInfo = `Failed to remove file. Error: ${err.message}, Code: ${err.code}`;
      Log.e(TAG, errorInfo);
      if (LongStringStorage.needThrowError) {
        throw new Error(errorInfo);
      } else {
        return false;
      }
    });
  }
}
