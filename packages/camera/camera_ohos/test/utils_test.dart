// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:math';

import 'package:camera_ohos/src/messages.g.dart';
import 'package:camera_ohos/src/utils.dart';
import 'package:camera_platform_interface/camera_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Utility methods', () {
    test(
      'Should return CameraLensDirection when valid value is supplied when parsing camera lens direction',
      () {
        expect(
          cameraLensDirectionFromPlatform(PlatformCameraLensDirection.back),
          CameraLensDirection.back,
        );
        expect(
          cameraLensDirectionFromPlatform(PlatformCameraLensDirection.front),
          CameraLensDirection.front,
        );
        expect(
          cameraLensDirectionFromPlatform(PlatformCameraLensDirection.external),
          CameraLensDirection.external,
        );
      },
    );

    test('deviceOrientationFromPlatform() should convert correctly', () {
      expect(
        deviceOrientationFromPlatform(PlatformDeviceOrientation.portraitUp),
        DeviceOrientation.portraitUp,
      );
      expect(
        deviceOrientationFromPlatform(PlatformDeviceOrientation.portraitDown),
        DeviceOrientation.portraitDown,
      );
      expect(
        deviceOrientationFromPlatform(PlatformDeviceOrientation.landscapeRight),
        DeviceOrientation.landscapeRight,
      );
      expect(
        deviceOrientationFromPlatform(PlatformDeviceOrientation.landscapeLeft),
        DeviceOrientation.landscapeLeft,
      );
    });

    test('deviceOrientationToPlatform() should convert correctly', () {
      expect(
        deviceOrientationToPlatform(DeviceOrientation.portraitUp),
        PlatformDeviceOrientation.portraitUp,
      );
      expect(
        deviceOrientationToPlatform(DeviceOrientation.portraitDown),
        PlatformDeviceOrientation.portraitDown,
      );
      expect(
        deviceOrientationToPlatform(DeviceOrientation.landscapeRight),
        PlatformDeviceOrientation.landscapeRight,
      );
      expect(
        deviceOrientationToPlatform(DeviceOrientation.landscapeLeft),
        PlatformDeviceOrientation.landscapeLeft,
      );
    });

    test('exposureModeFromPlatform() should convert correctly', () {
      expect(
        exposureModeFromPlatform(PlatformExposureMode.auto),
        ExposureMode.auto,
      );
      expect(
        exposureModeFromPlatform(PlatformExposureMode.locked),
        ExposureMode.locked,
      );
    });

    test('exposureModeToPlatform() should convert correctly', () {
      expect(
        exposureModeToPlatform(ExposureMode.auto),
        PlatformExposureMode.auto,
      );
      expect(
        exposureModeToPlatform(ExposureMode.locked),
        PlatformExposureMode.locked,
      );
    });

    test('focusModeFromPlatform() should convert correctly', () {
      expect(focusModeFromPlatform(PlatformFocusMode.auto), FocusMode.auto);
      expect(focusModeFromPlatform(PlatformFocusMode.locked), FocusMode.locked);
    });

    test('focusModeToPlatform() should convert correctly', () {
      expect(focusModeToPlatform(FocusMode.auto), PlatformFocusMode.auto);
      expect(focusModeToPlatform(FocusMode.locked), PlatformFocusMode.locked);
    });

    test('resolutionPresetToPlatform() should convert correctly', () {
      expect(
        resolutionPresetToPlatform(ResolutionPreset.low),
        PlatformResolutionPreset.low,
      );
      expect(
        resolutionPresetToPlatform(ResolutionPreset.medium),
        PlatformResolutionPreset.medium,
      );
      expect(
        resolutionPresetToPlatform(ResolutionPreset.high),
        PlatformResolutionPreset.high,
      );
      expect(
        resolutionPresetToPlatform(ResolutionPreset.veryHigh),
        PlatformResolutionPreset.veryHigh,
      );
      expect(
        resolutionPresetToPlatform(ResolutionPreset.ultraHigh),
        PlatformResolutionPreset.ultraHigh,
      );
      expect(
        resolutionPresetToPlatform(ResolutionPreset.max),
        PlatformResolutionPreset.max,
      );
      expect(resolutionPresetToPlatform(null), PlatformResolutionPreset.high);
    });

    test('mediaSettingsToPlatform() should convert correctly', () {
      final PlatformMediaSettings settings = mediaSettingsToPlatform(
        const MediaSettings(
          resolutionPreset: ResolutionPreset.low,
          fps: 15,
          videoBitrate: 200000,
          audioBitrate: 32000,
          enableAudio: true,
        ),
      );

      expect(settings.resolutionPreset, PlatformResolutionPreset.low);
      expect(settings.fps, 15);
      expect(settings.videoBitrate, 200000);
      expect(settings.audioBitrate, 32000);
      expect(settings.enableAudio, true);
    });

    test('mediaSettingsToPlatform() should use defaults for null settings', () {
      final PlatformMediaSettings settings = mediaSettingsToPlatform(null);

      expect(settings.resolutionPreset, PlatformResolutionPreset.high);
      expect(settings.fps, isNull);
      expect(settings.videoBitrate, isNull);
      expect(settings.audioBitrate, isNull);
      expect(settings.enableAudio, false);
    });

    test('imageFormatGroupToPlatform() should convert correctly', () {
      expect(
        imageFormatGroupToPlatform(ImageFormatGroup.unknown),
        PlatformImageFormatGroup.yuv420,
      );
      expect(
        imageFormatGroupToPlatform(ImageFormatGroup.yuv420),
        PlatformImageFormatGroup.yuv420,
      );
      expect(
        imageFormatGroupToPlatform(ImageFormatGroup.bgra8888),
        PlatformImageFormatGroup.yuv420,
      );
      expect(
        imageFormatGroupToPlatform(ImageFormatGroup.jpeg),
        PlatformImageFormatGroup.jpeg,
      );
      expect(
        imageFormatGroupToPlatform(ImageFormatGroup.nv21),
        PlatformImageFormatGroup.nv21,
      );
    });

    test('flashModeToPlatform() should convert correctly', () {
      expect(flashModeToPlatform(FlashMode.auto), PlatformFlashMode.auto);
      expect(flashModeToPlatform(FlashMode.off), PlatformFlashMode.off);
      expect(flashModeToPlatform(FlashMode.always), PlatformFlashMode.always);
      expect(flashModeToPlatform(FlashMode.torch), PlatformFlashMode.torch);
    });

    test('pointToPlatform() should convert correctly', () {
      final PlatformPoint? point = pointToPlatform(
        const Point<double>(0.4, 0.5),
      );

      expect(point, isNotNull);
      expect(point!.x, 0.4);
      expect(point.y, 0.5);
      expect(pointToPlatform(null), isNull);
    });
  });
}
