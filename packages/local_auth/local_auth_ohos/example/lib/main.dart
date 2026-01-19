// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

// ignore_for_file: public_member_api_docs, avoid_print

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:local_auth_ohos/local_auth_ohos.dart';
import 'package:local_auth_platform_interface/local_auth_platform_interface.dart';

void main() {
  // 确保 OHOS 插件已注册
  LocalAuthOhos.registerWith();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  _SupportState _supportState = _SupportState.unknown;
  bool? _deviceSupportsBiometrics;
  List<BiometricType>? _enrolledBiometrics;
  String _authorized = 'Not Authorized';
  bool _isAuthenticating = false;

  @override
  void initState() {
    super.initState();
    print('Initializing local_auth_ohos example...');
    print('Platform instance: ${LocalAuthPlatform.instance.runtimeType}');

    LocalAuthPlatform.instance.isDeviceSupported().then(
          (bool isSupported) {
            print('Device supported: $isSupported');
            setState(() => _supportState = isSupported
                ? _SupportState.supported
                : _SupportState.unsupported);
          },
        ).catchError((error) {
          print('Error checking device support: $error');
          setState(() => _supportState = _SupportState.unsupported);
        });
  }

  Future<void> _checkBiometrics() async {
    late bool deviceSupportsBiometrics;
    try {
      print('Calling deviceSupportsBiometrics...');
      deviceSupportsBiometrics =
          await LocalAuthPlatform.instance.deviceSupportsBiometrics();
      print('deviceSupportsBiometrics result: $deviceSupportsBiometrics');
    } on LocalAuthException catch (e) {
      deviceSupportsBiometrics = false;
      print('LocalAuthException: ${e.code.name} - ${e.description}');
    } catch (e, stackTrace) {
      deviceSupportsBiometrics = false;
      print('Unexpected error checking biometrics: $e');
      print('Stack trace: $stackTrace');
    }
    if (!mounted) {
      return;
    }

    setState(() {
      _deviceSupportsBiometrics = deviceSupportsBiometrics;
    });
  }

  Future<void> _getEnrolledBiometrics() async {
    late List<BiometricType> availableBiometrics;
    try {
      print('Calling getEnrolledBiometrics...');
      availableBiometrics =
          await LocalAuthPlatform.instance.getEnrolledBiometrics();
      print('Enrolled biometrics: $availableBiometrics');
    } on LocalAuthException catch (e) {
      availableBiometrics = <BiometricType>[];
      print('LocalAuthException: ${e.code.name} - ${e.description}');
    } catch (e, stackTrace) {
      availableBiometrics = <BiometricType>[];
      print('Unexpected error getting enrolled biometrics: $e');
      print('Stack trace: $stackTrace');
    }
    if (!mounted) {
      return;
    }

    setState(() {
      _enrolledBiometrics = availableBiometrics;
    });
  }

  Future<void> _authenticate() async {
    bool authenticated = false;
    try {
      setState(() {
        _isAuthenticating = true;
        _authorized = 'Authenticating';
      });
      print('Calling authenticate...');
      authenticated = await LocalAuthPlatform.instance.authenticate(
        localizedReason: 'Let OS determine authentication method',
        authMessages: <AuthMessages>[const OhosAuthMessages()],
        options: const AuthenticationOptions(
          stickyAuth: true,
        ),
      );
      print('Authentication result: $authenticated');
      setState(() {
        _isAuthenticating = false;
      });
    } on LocalAuthException catch (e) {
      print('LocalAuthException: ${e.code.name} - ${e.description}');
      setState(() {
        _isAuthenticating = false;
        _authorized = 'Error - ${e.code.name}: ${e.description ?? "Unknown error"}';
      });
      return;
    } catch (e, stackTrace) {
      print('Unexpected authentication error: $e');
      print('Stack trace: $stackTrace');
      setState(() {
        _isAuthenticating = false;
        _authorized = 'Unexpected error: $e';
      });
      return;
    }
    if (!mounted) {
      return;
    }

    setState(
        () => _authorized = authenticated ? 'Authorized' : 'Not Authorized');
  }

  Future<void> _authenticateWithBiometrics() async {
    bool authenticated = false;
    try {
      setState(() {
        _isAuthenticating = true;
        _authorized = 'Authenticating';
      });
      print('Calling authenticate with biometrics only...');
      authenticated = await LocalAuthPlatform.instance.authenticate(
        localizedReason:
            'Scan your fingerprint (or face or whatever) to authenticate',
        authMessages: <AuthMessages>[const OhosAuthMessages()],
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
      print('Biometric authentication result: $authenticated');
      setState(() {
        _isAuthenticating = false;
      });
    } on LocalAuthException catch (e) {
      print('LocalAuthException: ${e.code.name} - ${e.description}');
      setState(() {
        _isAuthenticating = false;
        _authorized = 'Error - ${e.code.name}: ${e.description ?? "Unknown error"}';
      });
      return;
    } catch (e, stackTrace) {
      print('Unexpected biometric authentication error: $e');
      print('Stack trace: $stackTrace');
      setState(() {
        _isAuthenticating = false;
        _authorized = 'Unexpected error: $e';
      });
      return;
    }
    if (!mounted) {
      return;
    }

    final String message = authenticated ? 'Authorized' : 'Not Authorized';
    setState(() {
      _authorized = message;
    });
  }

  Future<void> _cancelAuthentication() async {
    await LocalAuthPlatform.instance.stopAuthentication();
    setState(() => _isAuthenticating = false);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Plugin example app'),
        ),
        body: ListView(
          padding: const EdgeInsets.only(top: 30),
          children: <Widget>[
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                if (_supportState == _SupportState.unknown)
                  const CircularProgressIndicator()
                else if (_supportState == _SupportState.supported)
                  const Text('This device is supported')
                else
                  const Text('This device is not supported'),
                const Divider(height: 100),
                Text(
                    'Device supports biometrics: $_deviceSupportsBiometrics\n'),
                ElevatedButton(
                  onPressed: _checkBiometrics,
                  child: const Text('Check biometrics'),
                ),
                const Divider(height: 100),
                Text('Enrolled biometrics: $_enrolledBiometrics\n'),
                ElevatedButton(
                  onPressed: _getEnrolledBiometrics,
                  child: const Text('Get enrolled biometrics'),
                ),
                const Divider(height: 100),
                Text('Current State: $_authorized\n'),
                if (_isAuthenticating)
                  ElevatedButton(
                    onPressed: _cancelAuthentication,
                    // TODO(goderbauer): Make this const when this package requires Flutter 3.8 or later.
                    // ignore: prefer_const_constructors
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const <Widget>[
                        Text('Cancel Authentication'),
                        Icon(Icons.cancel),
                      ],
                    ),
                  )
                else
                  Column(
                    children: <Widget>[
                      ElevatedButton(
                        onPressed: _authenticate,
                        // TODO(goderbauer): Make this const when this package requires Flutter 3.8 or later.
                        // ignore: prefer_const_constructors
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const <Widget>[
                            Text('Authenticate'),
                            Icon(Icons.perm_device_information),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: _authenticateWithBiometrics,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(_isAuthenticating
                                ? 'Cancel'
                                : 'Authenticate: biometrics only'),
                            const Icon(Icons.fingerprint),
                          ],
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

enum _SupportState {
  unknown,
  supported,
  unsupported,
}
