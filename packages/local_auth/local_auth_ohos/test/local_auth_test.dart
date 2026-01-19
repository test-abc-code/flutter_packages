// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_auth_ohos/local_auth_ohos.dart';
import 'package:local_auth_platform_interface/local_auth_platform_interface.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LocalAuthOhos', () {
    const MethodChannel channel = MethodChannel(
      'plugins.flutter.io/local_auth_ohos',
    );

    final List<MethodCall> log = <MethodCall>[];
    late LocalAuthOhos localAuthentication;

    setUp(() {
      _ambiguate(TestDefaultBinaryMessengerBinding.instance)!
          .defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) {
        log.add(methodCall);
        switch (methodCall.method) {
          case 'getEnrolledBiometrics':
            return Future<List<String>>.value(<String>['face', 'fingerprint']);
          default:
            return Future<dynamic>.value(true);
        }
      });
      localAuthentication = LocalAuthOhos();
      log.clear();
    });

    test('deviceSupportsBiometrics calls platform', () async {
      final bool result = await localAuthentication.deviceSupportsBiometrics();

      expect(
        log,
        <Matcher>[
          isMethodCall('deviceSupportsBiometrics', arguments: null),
        ],
      );
      expect(result, true);
    });

    test('getEnrolledBiometrics calls platform', () async {
      final List<BiometricType> result =
          await localAuthentication.getEnrolledBiometrics();

      expect(
        log,
        <Matcher>[
          isMethodCall('getEnrolledBiometrics', arguments: null),
        ],
      );
      expect(result, <BiometricType>[
        BiometricType.face,
        BiometricType.fingerprint,
      ]);
    });

    test('isDeviceSupported calls platform', () async {
      await localAuthentication.isDeviceSupported();
      expect(
        log,
        <Matcher>[
          isMethodCall('isDeviceSupported', arguments: null),
        ],
      );
    });

    test('stopAuthentication calls platform', () async {
      await localAuthentication.stopAuthentication();
      expect(
        log,
        <Matcher>[
          isMethodCall('stopAuthentication', arguments: null),
        ],
      );
    });

    group('authenticate', () {
      test('authenticate with default options', () async {
        await localAuthentication.authenticate(
          authMessages: <AuthMessages>[const OhosAuthMessages()],
          localizedReason: 'Needs secure',
          options: const AuthenticationOptions(biometricOnly: true),
        );
        expect(
          log,
          <Matcher>[
            isMethodCall('authenticate',
                arguments: <String, dynamic>{
                  'localizedReason': 'Needs secure',
                  'stickyAuth': false,
                  'sensitiveTransaction': true,
                  'biometricOnly': true,
                }..addAll(const OhosAuthMessages().args)),
          ],
        );
      });

      test('authenticate with custom options', () async {
        await localAuthentication.authenticate(
          authMessages: <AuthMessages>[const OhosAuthMessages()],
          localizedReason: 'Insecure',
          options: const AuthenticationOptions(
            sensitiveTransaction: false,
            biometricOnly: true,
            stickyAuth: true,
          ),
        );
        expect(
          log,
          <Matcher>[
            isMethodCall('authenticate',
                arguments: <String, dynamic>{
                  'localizedReason': 'Insecure',
                  'stickyAuth': true,
                  'sensitiveTransaction': false,
                  'biometricOnly': true,
                }..addAll(const OhosAuthMessages().args)),
          ],
        );
      });

      test('authenticate throws LocalAuthException on platform error', () async {
        _ambiguate(TestDefaultBinaryMessengerBinding.instance)!
            .defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (MethodCall methodCall) {
          throw PlatformException(code: '12500002', message: 'Timeout');
        });

        expect(
          () => localAuthentication.authenticate(
            authMessages: <AuthMessages>[const OhosAuthMessages()],
            localizedReason: 'test',
          ),
          throwsA(isA<LocalAuthException>()
              .having((e) => e.code, 'code', LocalAuthExceptionCode.timeout)),
        );
      });

      test('authenticate maps user canceled error correctly', () async {
        _ambiguate(TestDefaultBinaryMessengerBinding.instance)!
            .defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (MethodCall methodCall) {
          throw PlatformException(code: '12500001', message: 'Canceled');
        });

        expect(
          () => localAuthentication.authenticate(
            authMessages: <AuthMessages>[const OhosAuthMessages()],
            localizedReason: 'test',
          ),
          throwsA(isA<LocalAuthException>()
              .having((e) => e.code, 'code', LocalAuthExceptionCode.userCanceled)),
        );
      });

      test('authenticate maps not enrolled error correctly', () async {
        _ambiguate(TestDefaultBinaryMessengerBinding.instance)!
            .defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (MethodCall methodCall) {
          throw PlatformException(code: '12500010', message: 'Not enrolled');
        });

        expect(
          () => localAuthentication.authenticate(
            authMessages: <AuthMessages>[const OhosAuthMessages()],
            localizedReason: 'test',
          ),
          throwsA(isA<LocalAuthException>()
              .having((e) => e.code, 'code', LocalAuthExceptionCode.noBiometricsEnrolled)),
        );
      });
    });
  });
}

/// This allows a value of type T or T? to be treated as a value of type T?.
///
/// We use this so that APIs that have become non-nullable can still be used
/// with `!` and `?` on the stable branch.
T? _ambiguate<T>(T? value) => value;
