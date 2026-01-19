// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/services.dart';
import 'package:local_auth_platform_interface/local_auth_platform_interface.dart';

import 'types/auth_messages_ohos.dart';

export 'package:local_auth_ohos/types/auth_messages_ohos.dart';
export 'package:local_auth_platform_interface/types/auth_messages.dart';
export 'package:local_auth_platform_interface/types/auth_options.dart';
export 'package:local_auth_platform_interface/types/biometric_type.dart';

const MethodChannel _channel =
    MethodChannel('plugins.flutter.io/local_auth_ohos');

/// The implementation of [LocalAuthPlatform] for Ohos.
class LocalAuthOhos extends LocalAuthPlatform {
  /// Registers this class as the default instance of [LocalAuthPlatform].
  static void registerWith() {
    LocalAuthPlatform.instance = LocalAuthOhos();
  }

  @override
  Future<bool> authenticate({
    required String localizedReason,
    required Iterable<AuthMessages> authMessages,
    AuthenticationOptions options = const AuthenticationOptions(),
  }) async {
    assert(localizedReason.isNotEmpty);
    final Map<String, Object> args = <String, Object>{
      'localizedReason': localizedReason,
      // useErrorDialogs is ignored in local_auth 3.0+
      'stickyAuth': options.stickyAuth,
      'sensitiveTransaction': options.sensitiveTransaction,
      'biometricOnly': options.biometricOnly,
    };
    args.addAll(const OhosAuthMessages().args);
    for (final AuthMessages messages in authMessages) {
      if (messages is OhosAuthMessages) {
        args.addAll(messages.args);
      }
    }

    try {
      final bool? result = await _channel.invokeMethod<bool>('authenticate', args);
      return result ?? false;
    } on PlatformException catch (e) {
      throw _mapPlatformExceptionToLocalAuthException(e);
    }
  }

  @override
  Future<bool> deviceSupportsBiometrics() async {
    return (await _channel.invokeMethod<bool>('deviceSupportsBiometrics')) ??
        false;
  }

  @override
  Future<List<BiometricType>> getEnrolledBiometrics() async {
    final List<String> result = (await _channel.invokeListMethod<String>(
          'getEnrolledBiometrics',
        )) ??
        <String>[];
    final List<BiometricType> biometrics = <BiometricType>[];
    for (final String value in result) {
      switch (value) {
        case 'face':
          biometrics.add(BiometricType.face);
        case 'fingerprint':
          biometrics.add(BiometricType.fingerprint);
      }
    }
    return biometrics;
  }

  @override
  Future<bool> isDeviceSupported() async =>
      (await _channel.invokeMethod<bool>('isDeviceSupported')) ?? false;

  @override
  Future<bool> stopAuthentication() async =>
      await _channel.invokeMethod<bool>('stopAuthentication') ?? false;

  /// Maps OHOS platform exceptions to LocalAuthException.
  LocalAuthException _mapPlatformExceptionToLocalAuthException(
    PlatformException e,
  ) {
    switch (e.code) {
      case 'auth_in_progress':
        return const LocalAuthException(
          code: LocalAuthExceptionCode.authInProgress,
        );
      case 'no_ability':
        return const LocalAuthException(
          code: LocalAuthExceptionCode.uiUnavailable,
          description: 'No Activity available.',
        );
      case 'NotAvailable':
        return const LocalAuthException(
          code: LocalAuthExceptionCode.noCredentialsSet,
          description: 'Required security features not enabled',
        );
      case '12500001': // CANCELED
        return const LocalAuthException(
          code: LocalAuthExceptionCode.userCanceled,
        );
      case '12500002': // TIMEOUT
        return const LocalAuthException(
          code: LocalAuthExceptionCode.timeout,
        );
      case '12500003': // GENERAL_ERROR
        return LocalAuthException(
          code: LocalAuthExceptionCode.unknownError,
          description: e.message,
        );
      case '12500004': // TYPE_NOT_SUPPORT
        return const LocalAuthException(
          code: LocalAuthExceptionCode.noBiometricHardware,
        );
      case '12500006': // BUSY
        return const LocalAuthException(
          code: LocalAuthExceptionCode.biometricHardwareTemporarilyUnavailable,
          description: 'The device is busy',
        );
      case '12500009': // LOCKED
        return const LocalAuthException(
          code: LocalAuthExceptionCode.temporaryLockout,
          description: 'Locked out due to too many attempts',
        );
      case '12500010': // NOT_ENROLLED
        return const LocalAuthException(
          code: LocalAuthExceptionCode.noBiometricsEnrolled,
        );
      case '12500011': // CANCELED_FROM_WIDGET
        return const LocalAuthException(
          code: LocalAuthExceptionCode.userCanceled,
        );
      default:
        return LocalAuthException(
          code: LocalAuthExceptionCode.unknownError,
          description: e.message,
          details: e.details,
        );
    }
  }
}
