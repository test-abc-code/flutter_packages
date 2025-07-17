// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';
import 'package:local_auth_platform_interface/local_auth_platform_interface.dart';

import 'src/auth_messages_ohos.dart';
import 'src/messages.g.dart';

export 'package:local_auth_ohos/src/auth_messages_ohos.dart';
export 'package:local_auth_platform_interface/types/auth_messages.dart';
export 'package:local_auth_platform_interface/types/auth_options.dart';
export 'package:local_auth_platform_interface/types/biometric_type.dart';

/// The implementation of [LocalAuthPlatform] for Ohos.
class LocalAuthOhos extends LocalAuthPlatform {
  /// Creates a new plugin implementation instance.
  LocalAuthOhos({
    @visibleForTesting LocalAuthApi? api,
  }) : _api = api ?? LocalAuthApi();

  /// Registers this class as the default instance of [LocalAuthPlatform].
  static void registerWith() {
    LocalAuthPlatform.instance = LocalAuthOhos();
  }

  final LocalAuthApi _api;

  @override
  Future<bool> authenticate({
    required String localizedReason,
    required Iterable<AuthMessages> authMessages,
    AuthenticationOptions options = const AuthenticationOptions(),
  }) async {
    assert(localizedReason.isNotEmpty);
    final AuthResult result = await _api.authenticate(
        AuthOptions(
            biometricOnly: options.biometricOnly,
            sensitiveTransaction: options.sensitiveTransaction,
            sticky: options.stickyAuth,
            useErrorDialgs: options.useErrorDialogs),
        _pigeonStringsFromAuthMessages(localizedReason, authMessages));
    // TODO(stuartmorgan): Replace this with structured errors, coordinated
    // across all platform implementations, per
    // https://github.com/flutter/flutter/blob/master/docs/ecosystem/contributing/README.md#platform-exception-handling
    // The PlatformExceptions thrown here are for compatibiilty with the
    // previous Java implementation.
    switch (result) {
      case AuthResult.success:
        return true;
      case AuthResult.failure:
        return false;
      case AuthResult.errorAlreadyInProgress:
        throw PlatformException(
            code: 'auth_in_progress', message: 'Authentication in progress');
      case AuthResult.errorNoActivity:
        throw PlatformException(
            code: 'no_activity',
            message: 'local_auth plugin requires a foreground activity');
      case AuthResult.errorNotFragmentActivity:
        throw PlatformException(
            code: 'no_fragment_activity',
            message:
                'local_auth plugin requires activity to be a FragmentActivity.');
      case AuthResult.errorNotAvailable:
        throw PlatformException(
            code: 'NotAvailable',
            message: 'Security credentials not available.');
      case AuthResult.errorNotEnrolled:
        throw PlatformException(
            code: 'NotEnrolled',
            message: 'No Biometrics enrolled on this device.');
      case AuthResult.errorLockedOutTemporarily:
        throw PlatformException(
            code: 'LockedOut',
            message: 'The operation was canceled because the API is locked out '
                'due to too many attempts. This occurs after 5 failed '
                'attempts, and lasts for 30 seconds.');
      case AuthResult.errorLockedOutPermanently:
        throw PlatformException(
            code: 'PermanentlyLockedOut',
            message: 'The operation was canceled because ERROR_LOCKOUT '
                'occurred too many times. Biometric authentication is disabled '
                'until the user unlocks with strong authentication '
                '(PIN/Pattern/Password)');
    }
  }

  @override
  Future<bool> deviceSupportsBiometrics() async {
    return _api.deviceCanSupportBiometrics();
  }

  // @override
  // Future<List<BiometricType>> getEnrolledBiometrics() async {
  //   final List<int?> result = await _api.getEnrolledBiometrics();
  //   return result
  //       .where((value) => value != null)  // 过滤掉 null 值
  //       .map((int? value) {  // 参数类型改为 int?
  //         switch (value!) {  // 使用 ! 断言非空
  //           case 0:
  //             return BiometricType.weak;
  //           case 1:
  //             return BiometricType.strong;
  //         }
  //       })
  //       .toList();
  // }

  //   @override
  // Future<List<BiometricType>> getEnrolledBiometrics() async {
  //   final List<int?> result = await _api.getEnrolledBiometrics();
  //   return result.whereType<int>().map((int value) {
  //     switch (value) {
  //       case 0:
  //         return BiometricType.weak;
  //       case 1:
  //         return BiometricType.strong;
  //       default:
  //         throw PlatformException(
  //           code: 'unknown_biometric_type',
  //           message: 'Unknown biometric type: $value',
  //         );
  //     }
  //   }).toList();
  // }

    @override
  Future<List<BiometricType>> getEnrolledBiometrics() async {
    final List<String?> result = (await _api.getEnrolledBiometrics()) ??
        <String?>[];
    final List<BiometricType> biometrics = <BiometricType>[];
    for (final String? value in result) {
      if (value != null) {
        switch (value) {
          case 'face':
            biometrics.add(BiometricType.face);
            break;
          case 'fingerprint':
            biometrics.add(BiometricType.fingerprint);
            break;
        }
      }
    }
    return biometrics;
  }


  @override
  Future<bool> isDeviceSupported() async => _api.isDeviceSupported();

  @override
  Future<bool> stopAuthentication() async => _api.stopAuthentication();

  AuthStrings _pigeonStringsFromAuthMessages(
      String localizedReason, Iterable<AuthMessages> messagesList) {
    OhosAuthMessages? messages;
    for (final AuthMessages entry in messagesList) {
      if (entry is OhosAuthMessages) {
        messages = entry;
      }
    }
    return AuthStrings(
        reason: localizedReason,
        biometricHint: messages?.biometricHint ?? ohosBiometricHint,
        biometricNotRecognized:
            messages?.biometricNotRecognized ?? ohosBiometricNotRecognized,
        biometricRequiredTitle:
            messages?.biometricRequiredTitle ?? ohosBiometricRequiredTitle,
        cancelButton: messages?.cancelButton ?? ohosCancelButton,
        deviceCredentialsRequiredTitle:
            messages?.deviceCredentialsRequiredTitle ??
                ohosDeviceCredentialsRequiredTitle,
        deviceCredentialsSetupDescription:
            messages?.deviceCredentialsSetupDescription ??
                ohosDeviceCredentialsSetupDescription,
        goToSettingsButton: messages?.goToSettingsButton ?? goToSettings,
        goToSettingsDescription:
            messages?.goToSettingsDescription ?? ohosGoToSettingsDescription,
        signInTitle: messages?.signInTitle ?? ohosSignInTitle);
  }
}
