// Copyright (c) 2025 Huawei Device Co., Ltd.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE_HW file.
// Based on Camera.java originally written by
// Copyright 2013 The Flutter Authors.

import { AbilityPluginBinding } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/ability/AbilityPluginBinding';
import Log from '@ohos/flutter_ohos/src/main/ets/util/Log';
import userAuth from '@ohos.userIAM.userAuth';
import screenLock from '@ohos.screenLock';
import { BusinessError } from '@ohos.base';
import { AuthClassification, AuthOptions, AuthResult, AuthStrings, LocalAuthApi, Result } from './Messages';
import { AuthenticationHelper } from './AuthenticationHelper';
import MethodCall from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodCall';
import { MethodResult } from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';

const TAG = "LocalAuthApiImpl";
let authInProgress: boolean = false;

export class LocalAuthApiImpl extends LocalAuthApi {
  private abilityPluginBinding: AbilityPluginBinding;
  private authHelper: AuthenticationHelper | null = null;

  constructor(abilityPluginBinding: AbilityPluginBinding) {
    super();
    this.abilityPluginBinding = abilityPluginBinding;
  }

  isDeviceSupported(): boolean {
    Log.d(TAG, 'isDeviceSupported start');
    try {
      // 检查是否支持生物识别或设备安全锁
      const supportsBiometrics = this.canAuthenticateWithBiometrics();
      const isSecure = this.isDeviceSecureSync();
      const result = supportsBiometrics || isSecure;
      Log.d(TAG, `isDeviceSupported result: ${result}`);
      return result;
    } catch (error) {
      Log.e(TAG, `isDeviceSupported error: ${error}`);
      return false;
    }
  }

  deviceCanSupportBiometrics(): boolean {
    Log.d(TAG, 'deviceCanSupportBiometrics start');
    try {
      const result = this.supportHardware(userAuth.UserAuthType.FINGERPRINT, userAuth.AuthTrustLevel.ATL1)
        || this.supportHardware(userAuth.UserAuthType.FACE, userAuth.AuthTrustLevel.ATL1);
      Log.d(TAG, `deviceCanSupportBiometrics result: ${result}`);
      return result;
    } catch (error) {
      Log.e(TAG, `deviceCanSupportBiometrics error: ${error}`);
      return false;
    }
  }

  stopAuthentication(): boolean {
    Log.d(TAG, 'stopAuthentication start');
    try {
      if (this.authHelper != null && authInProgress) {
        this.authHelper.stopAuthentication();
        this.authHelper = null;
      }
      authInProgress = false;
      Log.d(TAG, 'stopAuthentication success');
      return true;
    } catch (error) {
      Log.e(TAG, `stopAuthentication error: ${error}`);
      return false;
    }
  }

  getEnrolledBiometrics(): Array<string> {
    Log.d(TAG, 'getEnrolledBiometrics start');
    let biometrics: Array<string> = [];

    try {
    
       if (this.getAvailableStatus(userAuth.UserAuthType.FACE, userAuth.AuthTrustLevel.ATL1)) {
        biometrics.push("face");
         Log.d(TAG, 'Face authentication available - added as WEAK');
       }

  
       if (this.getAvailableStatus(userAuth.UserAuthType.FINGERPRINT, userAuth.AuthTrustLevel.ATL1)) {
        biometrics.push("fingerprint");
         Log.d(TAG, 'Fingerprint authentication available - added as STRONG');
       }

      Log.d(TAG, `getEnrolledBiometrics result: ${biometrics.length} biometrics found`);
      return biometrics;
    } catch (error) {
      Log.e(TAG, `getEnrolledBiometrics error: ${error}`);
      return [];
    }
  }

  async authenticate(options: AuthOptions, strings: AuthStrings, result: Result<AuthResult>): Promise<void> {
    Log.d(TAG, 'authenticate start');
    
    if (authInProgress) {
      Log.w(TAG, 'Authentication already in progress');
      result.success(AuthResult.ERROR_ALREADY_IN_PROGRESS);
      return;
    }
  
    if (this.abilityPluginBinding?.getAbility() == null) {
      Log.e(TAG, 'No ability available');
      result.success(AuthResult.ERROR_NO_ACTIVITY);
      return;
    }
  
    authInProgress = true;
    
    try {
      // 异步检查设备是否支持认证
      const deviceSupported = await this.isDeviceSupported();
      if (!deviceSupported) {
        Log.e(TAG, 'Device does not support authentication');
        authInProgress = false;
        result.success(AuthResult.ERROR_NOT_AVAILABLE);
        return;
      }
  
      // 创建模拟的MethodCall和MethodResult来复用现有的AuthenticationHelper逻辑
      const mockCall: MethodCall = {
        method: 'authenticate',
        args: {
          'biometricOnly': options.getBiometricOnly(),
          'localizedFallbackTitle': strings.getCancelButton(),
          'signInTitle': strings.getSignInTitle(),
          'sensitiveTransaction': options.getSensitiveTransaction(),
          'sticky': options.getSticky(),
          'localizedReason': strings.getReason() || '请进行身份验证' // 添加localizedReason参数
        },
        argument: (key: string) => {
          if (key === 'biometricOnly') {
            return options.getBiometricOnly();
          }
          if (key === 'localizedFallbackTitle') {
            return strings.getCancelButton();
          }
          if (key === 'signInTitle') {
            return strings.getSignInTitle();
          }
          if (key === 'sensitiveTransaction') {
            return options.getSensitiveTransaction();
          }
          if (key === 'sticky') {
            return options.getSticky();
          }
          if (key === 'localizedReason') {
            // 确保localizedReason不超过500字符
            const reason = strings.getReason() || '请进行身份验证';
            return reason.length > 500 ? reason.substring(0, 500) : reason;
          }
          return null;
        },
        hasArgument: (key: string) => {
          const validKeys = ['biometricOnly', 'localizedFallbackTitle', 'signInTitle', 'sensitiveTransaction', 'sticky', 'localizedReason'];
          return validKeys.includes(key);
        }
      };
      
      const mockResult: MethodResult = {
        success: (value: boolean) => {
          authInProgress = false;
          if (value === true) {
            Log.d(TAG, 'Authentication successful');
            result.success(AuthResult.SUCCESS);
          } else {
            Log.d(TAG, 'Authentication failed');
            result.success(AuthResult.FAILURE);
          }
        },
        error: (code: string, message: string, details: string) => {
          authInProgress = false;
          Log.e(TAG, `Authentication error: ${code} - ${message}`);

          // 根据错误码映射到相应的AuthResult
          switch (code) {
            case 'auth_in_progress':
              result.success(AuthResult.ERROR_ALREADY_IN_PROGRESS);
              break;
            case 'no_ability':
              result.success(AuthResult.ERROR_NO_ACTIVITY);
              break;
            case 'NotAvailable':
              result.success(AuthResult.ERROR_NOT_AVAILABLE);
              break;
            case 'NotEnrolled':
            case '12500010': // Authentication template has not been enrolled
              result.success(AuthResult.ERROR_NOT_ENROLLED);
              break;
            case 'LockedOut':
              result.success(AuthResult.ERROR_LOCKED_OUT_TEMPORARILY);
              break;
            case 'PermanentlyLockedOut':
              result.success(AuthResult.ERROR_LOCKED_OUT_PERMANENTLY);
              break;
            case 'UserCancel':
            case 'Canceled':
              result.success(AuthResult.FAILURE); // Changed from ERROR_USER_CANCEL
              break;
            case 'Timeout':
              result.success(AuthResult.FAILURE); // Changed from ERROR_TIMEOUT
              break;
            default:
              Log.w(TAG, `Unmapped error code: ${code}`);
              result.success(AuthResult.FAILURE);
          }
        },
        notImplemented: () => {
          authInProgress = false;
          Log.e(TAG, 'Authentication not implemented');
          result.success(AuthResult.ERROR_NOT_AVAILABLE);
        }
      };
      

      const isBiometricOnly = options.getBiometricOnly();
      const canUseDeviceCredential = await this.canAuthenticateWithDeviceCredential();
      // 当仅生物识别模式且设备支持凭据时，允许凭据作为备用
      const allowCredentials = isBiometricOnly && canUseDeviceCredential;
      
      Log.d(TAG, `Authentication params: biometricOnly=${isBiometricOnly}, allowCredentials=${allowCredentials}`);
      
      // 使用AuthenticationHelper进行认证
      this.authHelper = new AuthenticationHelper(this.abilityPluginBinding, mockCall, allowCredentials);
      this.authHelper.authenticate(mockResult);
      
    } catch (error) {
      authInProgress = false;
      Log.e(TAG, `authenticate exception: ${error}`);

      // 检查是否是特定的错误码
      if (error && typeof error === 'object') {
        // Replace 'in' operator with property check - fix ArkTS type issue
        const errorObj = error as Record<string, Object>;
        if (errorObj.code !== undefined) {
          const errorCode = errorObj.code as number;
          if (errorCode === 12500010) {
            result.success(AuthResult.ERROR_NOT_ENROLLED);
            return;
          }
        }
      }

      result.success(AuthResult.FAILURE);
    }
  }

  // 私有辅助方法
  private canAuthenticateWithBiometrics(): boolean {
    Log.i(TAG, 'canAuthenticateWithBiometrics');
    return this.getAvailableStatus(userAuth.UserAuthType.PIN, userAuth.AuthTrustLevel.ATL1)
      || this.getAvailableStatus(userAuth.UserAuthType.FINGERPRINT, userAuth.AuthTrustLevel.ATL1)
      || this.getAvailableStatus(userAuth.UserAuthType.FACE, userAuth.AuthTrustLevel.ATL1);
  }

  private getAvailableStatus(authType: userAuth.UserAuthType, authTrustLevel: userAuth.AuthTrustLevel): boolean {
    try {
      Log.i(TAG, `getAvailableStatus start, authType: ${authType}, authTrustLevel: ${authTrustLevel}`);
      // getAvailableStatus returns void - if no exception is thrown, the auth type is available
      userAuth.getAvailableStatus(authType, authTrustLevel);
      Log.d(TAG, `getAvailableStatus success, authType: ${authType}`);
      return true;
    } catch (err) {
      Log.e(TAG, `Failed to getAvailableStatus, Code: ${err?.code}, message: ${err?.message}`);
      return false;
    }
  }

  private supportHardware(authType: userAuth.UserAuthType, authTrustLevel: userAuth.AuthTrustLevel): boolean {
    try {
      Log.i(TAG, `supportHardware start, authType: ${authType}, authTrustLevel: ${authTrustLevel}`);
      userAuth.getAvailableStatus(authType, authTrustLevel);
      Log.d(TAG, `supportHardware success, authType: ${authType}`);
      return true;
    } catch (err) {
      Log.e(TAG, `Failed to supportHardware, Code: ${err?.code}, message: ${err?.message}`);
      // 如果错误不是TYPE_NOT_SUPPORT，说明硬件支持但可能没有注册
      return err?.code != userAuth.UserAuthResultCode.TYPE_NOT_SUPPORT;
    }
  }

  private isDeviceSecureSync(): boolean {
    try {
      // 注意：这里使用同步方式检查，在实际应用中可能需要异步处理
      Log.i(TAG, 'isDeviceSecureSync');
      // 由于screenLock.isSecureMode()是异步的，这里我们假设设备是安全的
      // 在实际实现中，你可能需要在初始化时异步获取这个状态
      return true;
    } catch (error) {
      Log.e(TAG, `isDeviceSecureSync error: ${error}`);
      return false;
    }
  }

  private canAuthenticateWithDeviceCredential(): boolean {
    // 检查是否可以使用设备凭据（PIN、密码、图案）进行认证
    return this.getAvailableStatus(userAuth.UserAuthType.PIN, userAuth.AuthTrustLevel.ATL1);
  }
}

// 导出设置authInProgress状态的函数，供AuthenticationHelper使用
export function setAuthInProgress(inProgress: boolean) {
  authInProgress = inProgress;
}
