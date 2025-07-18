// Copyright (c) 2025 Huawei Device Co., Ltd.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE_HW file.
// Based on Camera.java originally written by
// Copyright 2013 The Flutter Authors.
import StandardMessageCodec from '@ohos/flutter_ohos/src/main/ets/plugin/common/StandardMessageCodec';
import BasicMessageChannel, { Reply } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BasicMessageChannel';
import { BinaryMessenger,TaskQueue } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BinaryMessenger';
import MessageCodec from '@ohos/flutter_ohos/src/main/ets/plugin/common/MessageCodec';
import { ByteBuffer } from '@ohos/flutter_ohos/src/main/ets/util/ByteBuffer';


/** Error class for passing custom error details to Flutter via a thrown PlatformException. */
export class FlutterError implements Error {

  /** The error code. */
  public code: string;

  /** The error name. */
  public name: string;

  /** The error message. */
  public message: string;
  /** The error stack. */
  public stack?: string;

  constructor(code: string, name: string,  message: string, stack: string) 
  {
    this.code = code;
    this.name = name;
    this.message = message;
    this.stack = stack;
  }
}

function wrapError(error: Error): Array<Object> {
  let errorList: Array<Object> = new Array<Object>(3);
  if (error instanceof FlutterError) {
    let err: FlutterError = error as FlutterError;
    errorList[0] = err.code;
    errorList[1] = err.name;
    errorList[2] = err.message;
  } else {
    errorList[0] = error.toString();
    errorList[1] = error.name;
    errorList[2] = "Cause: " + error.message + ", Stacktrace: " + error.stack;
  }
  return errorList;
}

/* Possible outcomes of an authentication attempt.*/
export enum AuthResult {
  /* The user authenticated successfully.*/
  SUCCESS,
  /* The user failed to successfully authenticate.*/
  FAILURE,
  /* An authentication was already in progress.*/
  ERROR_ALREADY_IN_PROGRESS,
  /* There is no foreground activity.*/
  ERROR_NO_ACTIVITY,
  /* The foreground activity is not a FragmentActivity.*/
  ERROR_NOT_FRAGMENT_ACTIVITY,
  /* The authentication system was not available.*/
  ERROR_NOT_AVAILABLE,
  /* No biometrics are enrolled.*/
  ERROR_NOT_ENROLLED,
  /* The user is locked out temporarily due to too many failed attempts.*/
  ERROR_LOCKED_OUT_TEMPORARILY,
  /*
  *  The user is locked out until they log in another way due to too many
  *  failed attempts.
  */
  ERROR_LOCKED_OUT_PERMANENTLY
}

/* Pigeon equivalent of the subset of BiometricType used by Android.*/
export enum AuthClassification {
  WEAK,
  STRONG
}

/*
*  Pigeon version of AndroidAuthStrings, plus the authorization reason.
* 
*  See auth_messages_android.dart for details.
* 
*  Generated class from Pigeon that represents data sent in messages.
*/
export class AuthStrings {
  private reason: string;

  getReason(): string {
    return this.reason;
  }

  private biometricHint: string;

  getBiometricHint(): string {
    return this.biometricHint;
  }

  private biometricNotRecognized: string;

  getBiometricNotRecognized(): string {
    return this.biometricNotRecognized;
  }

  private biometricRequiredTitle: string;

  getBiometricRequiredTitle(): string {
    return this.biometricRequiredTitle;
  }

  private cancelButton: string;

  getCancelButton(): string {
    return this.cancelButton;
  }

  private deviceCredentialsRequiredTitle: string;

  getDeviceCredentialsRequiredTitle(): string {
    return this.deviceCredentialsRequiredTitle;
  }

  private deviceCredentialsSetupDescription: string;

  getDeviceCredentialsSetupDescription(): string {
    return this.deviceCredentialsSetupDescription;
  }

  private goToSettingsButton: string;

  getGoToSettingsButton(): string {
    return this.goToSettingsButton;
  }

  private goToSettingsDescription: string;

  getGoToSettingsDescription(): string {
    return this.goToSettingsDescription;
  }

  private signInTitle: string;

  getSignInTitle(): string {
    return this.signInTitle;
  }

  constructor(reason: string, biometricHint: string, biometricNotRecognized: string, biometricRequiredTitle: string, cancelButton: string, deviceCredentialsRequiredTitle: string, deviceCredentialsSetupDescription: string, goToSettingsButton: string, goToSettingsDescription: string, signInTitle: string) {
    this.reason = reason;
    this.biometricHint = biometricHint;
    this.biometricNotRecognized = biometricNotRecognized;
    this.biometricRequiredTitle = biometricRequiredTitle;
    this.cancelButton = cancelButton;
    this.deviceCredentialsRequiredTitle = deviceCredentialsRequiredTitle;
    this.deviceCredentialsSetupDescription = deviceCredentialsSetupDescription;
    this.goToSettingsButton = goToSettingsButton;
    this.goToSettingsDescription = goToSettingsDescription;
    this.signInTitle = signInTitle;
  }

  toList(): Object[] {
    let arr: Object[] = new Array();
    arr.push(this.reason);
    arr.push(this.biometricHint);
    arr.push(this.biometricNotRecognized);
    arr.push(this.biometricRequiredTitle);
    arr.push(this.cancelButton);
    arr.push(this.deviceCredentialsRequiredTitle);
    arr.push(this.deviceCredentialsSetupDescription);
    arr.push(this.goToSettingsButton);
    arr.push(this.goToSettingsDescription);
    arr.push(this.signInTitle);
    return arr;
  }

  static fromList(arr: Object[]): AuthStrings {
    let instance: AuthStrings = new AuthStrings(arr[0] as string, arr[1] as string, arr[2] as string, arr[3] as string, arr[4] as string, arr[5] as string, arr[6] as string, arr[7] as string, arr[8] as string, arr[9] as string);
    return instance;
  }
}

/* Generated class from Pigeon that represents data sent in messages.*/
export class AuthOptions {
  private biometricOnly: boolean;

  getBiometricOnly(): boolean {
    return this.biometricOnly;
  }

  private sensitiveTransaction: boolean;

  getSensitiveTransaction(): boolean {
    return this.sensitiveTransaction;
  }

  private sticky: boolean;

  getSticky(): boolean {
    return this.sticky;
  }

  private useErrorDialgs: boolean;

  getUseErrorDialgs(): boolean {
    return this.useErrorDialgs;
  }

  constructor(biometricOnly: boolean, sensitiveTransaction: boolean, sticky: boolean, useErrorDialgs: boolean) {
    this.biometricOnly = biometricOnly;
    this.sensitiveTransaction = sensitiveTransaction;
    this.sticky = sticky;
    this.useErrorDialgs = useErrorDialgs;
  }

  toList(): Object[] {
    let arr: Object[] = new Array();
    arr.push(this.biometricOnly);
    arr.push(this.sensitiveTransaction);
    arr.push(this.sticky);
    arr.push(this.useErrorDialgs);
    return arr;
  }

  static fromList(arr: Object[]): AuthOptions {
    let instance: AuthOptions = new AuthOptions(arr[0] as boolean, arr[1] as boolean, arr[2] as boolean, arr[3] as boolean);
    return instance;
  }
}

export interface Result<T> {
  success( result: T ): void;

  error( error: Error): void;
}

class LocalAuthApiCodec extends StandardMessageCodec {
  static INSTANCE: LocalAuthApiCodec = new LocalAuthApiCodec();

  getByte(n: number): number {
    let byteArray = new Uint8Array(1);
    byteArray[0] = n;
    return byteArray[0] as number;
  }

  readValueOfType(type: number, buffer: ByteBuffer): ESObject {
    switch (type) {
      case this.getByte(128):
        return AuthOptions.fromList(super.readValue(buffer));
      case this.getByte(129):
        return AuthStrings.fromList(super.readValue(buffer));
      default:
        return super.readValueOfType(type, buffer);
    }
  }

  writeValue(stream: ByteBuffer, value: ESObject): ESObject {
    if (value instanceof AuthOptions) {
      stream.writeUint8(this.getByte(128));
      this.writeValue(stream, (value as AuthOptions).toList());
    } else if (value instanceof AuthStrings) {
      stream.writeUint8(this.getByte(129));
      this.writeValue(stream, (value as AuthStrings).toList());
    } else {
      super.writeValue(stream, value);
    }
  }
}

/* Generated abstract class from Pigeon that represents a handler of messages from Flutter.*/
export abstract class LocalAuthApi {
  /* Returns true if this device supports authentication.*/
  abstract isDeviceSupported(): boolean;
  /*
  *  Returns true if this device can support biometric authentication, whether
  *  any biometrics are enrolled or not.
  */
  abstract deviceCanSupportBiometrics(): boolean;
  /*
  *  Cancels any in-progress authentication.
  * 
  *  Returns true only if authentication was in progress, and was successfully
  *  cancelled.
  */
  abstract stopAuthentication(): boolean;
  /*
  *  Returns the biometric types that are enrolled, and can thus be used
  *  without additional setup.
  */
  abstract getEnrolledBiometrics(): Array<string>;
  /*
  *  Attempts to authenticate the user with the provided [options], and using
  *  [strings] for any UI.
  */
  abstract authenticate(options: AuthOptions , strings: AuthStrings , result: Result<AuthResult>): void;
  /** The codec used by LocalAuthApi. */
  static getCodec(): MessageCodec<Object>{
    return LocalAuthApiCodec.INSTANCE;
  }
  /*Sets up an instance of `LocalAuthApi` to handle messages through the `binaryMessenger`.*/
  static setup(binaryMessenger: BinaryMessenger, api: LocalAuthApi | null): void {
    {
      let channel: BasicMessageChannel<Object> =
          new BasicMessageChannel(
              binaryMessenger, "dev.flutter.pigeon.local_auth_ohos.LocalAuthApi.isDeviceSupported", LocalAuthApi.getCodec());
      if (api != null) {
        channel.setMessageHandler({
            onMessage(message: Object ,reply: Reply<Object> ) {
              let res: Array<Object> = [];
              try {
                let output: boolean = api!.isDeviceSupported();
                res.push(output);
              }catch (error) {
                let wrappedError: Array<Object> = wrapError(error);
                res = wrappedError;
              }
              reply.reply(res);
            } });
      } else {
        channel.setMessageHandler(null);
      }
    }
    {
      let channel: BasicMessageChannel<Object> =
          new BasicMessageChannel(
              binaryMessenger, "dev.flutter.pigeon.local_auth_ohos.LocalAuthApi.deviceCanSupportBiometrics", LocalAuthApi.getCodec());
      if (api != null) {
        channel.setMessageHandler({
            onMessage(message: Object ,reply: Reply<Object> ) {
              let res: Array<Object> = [];
              try {
                let output: boolean = api!.deviceCanSupportBiometrics();
                res.push(output);
              }catch (error) {
                let wrappedError: Array<Object> = wrapError(error);
                res = wrappedError;
              }
              reply.reply(res);
            } });
      } else {
        channel.setMessageHandler(null);
      }
    }
    {
      let channel: BasicMessageChannel<Object> =
          new BasicMessageChannel(
              binaryMessenger, "dev.flutter.pigeon.local_auth_ohos.LocalAuthApi.stopAuthentication", LocalAuthApi.getCodec());
      if (api != null) {
        channel.setMessageHandler({
            onMessage(message: Object ,reply: Reply<Object> ) {
              let res: Array<Object> = [];
              try {
                let output: boolean = api!.stopAuthentication();
                res.push(output);
              }catch (error) {
                let wrappedError: Array<Object> = wrapError(error);
                res = wrappedError;
              }
              reply.reply(res);
            } });
      } else {
        channel.setMessageHandler(null);
      }
    }
    {
      let channel: BasicMessageChannel<Object> =
          new BasicMessageChannel(
              binaryMessenger, "dev.flutter.pigeon.local_auth_ohos.LocalAuthApi.getEnrolledBiometrics", LocalAuthApi.getCodec());
      if (api != null) {
        channel.setMessageHandler({
            onMessage(message: Object ,reply: Reply<Object> ) {
              let res: Array<Object> = [];
              try {
                let output: Array<string> = api!.getEnrolledBiometrics();
                res.push(output);
              }catch (error) {
                let wrappedError: Array<Object> = wrapError(error);
                res = wrappedError;
              }
              reply.reply(res);
            } });
      } else {
        channel.setMessageHandler(null);
      }
    }
    {
      let channel: BasicMessageChannel<Object> =
          new BasicMessageChannel(
              binaryMessenger, "dev.flutter.pigeon.local_auth_ohos.LocalAuthApi.authenticate", LocalAuthApi.getCodec());
      if (api != null) {
        channel.setMessageHandler({
            onMessage(message: Object ,reply: Reply<Object> ) {
              let args: Array<Object> = message as Array<Object>;
              class ResultImp implements Result<AuthResult>{
                    success(result: AuthResult): void {
                      let res: Array<Object> = [];
                      res.push(result);
                      reply.reply(res);
                    }

                    error(error: Error): void {
                      let wrappedError: Array<Object> = wrapError(error);
                      reply.reply(wrappedError);
                    }
              }
              let resultCallback: Result<AuthResult> = new ResultImp();

              api!.authenticate(args[0] as AuthOptions, args[1] as AuthStrings, resultCallback);
            } });
      } else {
        channel.setMessageHandler(null);
      }
    }
  }
}
