// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:async';
import 'dart:math';

import 'package:async/async.dart';
import 'package:camera_ohos/src/messages.g.dart';
import 'package:camera_ohos/src/ohos_camera.dart';
import 'package:camera_ohos/src/utils.dart';
import 'package:camera_platform_interface/camera_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'ohos_camera_test.mocks.dart';

@GenerateNiceMocks(<MockSpec<dynamic>>[MockSpec<CameraApi>()])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('registers instance', () async {
    OhosCamera.registerWith();
    expect(CameraPlatform.instance, isA<OhosCamera>());
  });

  test('registration does not set message handlers', () async {
    OhosCamera.registerWith();

    final ByteData? response = await TestDefaultBinaryMessengerBinding
        .instance
        .defaultBinaryMessenger
        .handlePlatformMessage(
          OhosCamera.deviceEventChannelName,
          const StandardMethodCodec().encodeMethodCall(
            const MethodCall('orientation_changed', <String, Object>{
              'orientation': 'portraitDown',
            }),
          ),
          (ByteData? data) {},
        );
    expect(response, null);
  });

  group('Creation, Initialization & Disposal Tests', () {
    late MockCameraApi mockCameraApi;

    setUp(() {
      mockCameraApi = MockCameraApi();
    });

    test('Should send creation data and receive back a camera id', () async {
      final OhosCamera camera = OhosCamera(hostApi: mockCameraApi);
      when(
        mockCameraApi.create(
          'Test',
          argThat(
            predicate(
              (PlatformMediaSettings settings) =>
                  settings.resolutionPreset == PlatformResolutionPreset.high &&
                  !settings.enableAudio,
            ),
          ),
        ),
      ).thenAnswer((_) async => 1);

      final int cameraId = await camera.createCamera(
        const CameraDescription(
          name: 'Test',
          lensDirection: CameraLensDirection.back,
          sensorOrientation: 0,
        ),
        ResolutionPreset.high,
      );

      expect(cameraId, 1);
    });

    test(
      'Should send creation data and receive back a camera id using createCameraWithSettings',
      () async {
        final OhosCamera camera = OhosCamera(hostApi: mockCameraApi);
        when(
          mockCameraApi.create(
            'Test',
            argThat(
              predicate(
                (PlatformMediaSettings settings) =>
                    settings.resolutionPreset == PlatformResolutionPreset.low &&
                    !settings.enableAudio &&
                    settings.fps == 15 &&
                    settings.videoBitrate == 200000 &&
                    settings.audioBitrate == 32000,
              ),
            ),
          ),
        ).thenAnswer((_) async => 1);

        final int cameraId = await camera.createCameraWithSettings(
          const CameraDescription(
            name: 'Test',
            lensDirection: CameraLensDirection.back,
            sensorOrientation: 0,
          ),
          const MediaSettings(
            resolutionPreset: ResolutionPreset.low,
            fps: 15,
            videoBitrate: 200000,
            audioBitrate: 32000,
          ),
        );

        expect(cameraId, 1);
      },
    );

    test(
      'Should throw CameraException when create throws a PlatformException',
      () {
        final OhosCamera camera = OhosCamera(hostApi: mockCameraApi);
        when(
          mockCameraApi.create(
            'Test',
            argThat(
              predicate(
                (PlatformMediaSettings settings) =>
                    settings.resolutionPreset ==
                        PlatformResolutionPreset.high &&
                    !settings.enableAudio,
              ),
            ),
          ),
        ).thenThrow(
          PlatformException(
            code: 'TESTING_ERROR_CODE',
            message: 'Mock error message used during testing.',
          ),
        );

        expect(
          () => camera.createCamera(
            const CameraDescription(
              name: 'Test',
              lensDirection: CameraLensDirection.back,
              sensorOrientation: 0,
            ),
            ResolutionPreset.high,
          ),
          throwsA(
            isA<CameraException>()
                .having(
                  (CameraException e) => e.code,
                  'code',
                  'TESTING_ERROR_CODE',
                )
                .having(
                  (CameraException e) => e.description,
                  'description',
                  'Mock error message used during testing.',
                ),
          ),
        );
      },
    );

    test(
      'Should throw CameraException when initialize throws a PlatformException',
      () {
        final OhosCamera camera = OhosCamera(hostApi: mockCameraApi);
        when(
          mockCameraApi.initialize(PlatformImageFormatGroup.yuv420),
        ).thenThrow(
          PlatformException(
            code: 'TESTING_ERROR_CODE',
            message: 'Mock error message used during testing.',
          ),
        );

        expect(
          () => camera.initializeCamera(0),
          throwsA(
            isA<CameraException>()
                .having(
                  (CameraException e) => e.code,
                  'code',
                  'TESTING_ERROR_CODE',
                )
                .having(
                  (CameraException e) => e.description,
                  'description',
                  'Mock error message used during testing.',
                ),
          ),
        );
      },
    );

    test('Should complete initialize with camera error event', () {
      final OhosCamera camera = OhosCamera(hostApi: mockCameraApi);

      final Future<void> initializeFuture = camera.initializeCamera(0);
      camera.cameraEventStreamController.add(
        const CameraErrorEvent(0, 'Error Description'),
      );

      expect(
        initializeFuture,
        throwsA(
          isA<CameraException>()
              .having((CameraException e) => e.code, 'code', 'CameraError')
              .having(
                (CameraException e) => e.description,
                'description',
                'Error Description',
              ),
        ),
      );
    });

    test('Should send initialization data', () async {
      final OhosCamera camera = OhosCamera(hostApi: mockCameraApi);
      when(
        mockCameraApi.create(
          'Test',
          argThat(
            predicate(
              (PlatformMediaSettings settings) =>
                  settings.resolutionPreset == PlatformResolutionPreset.high &&
                  !settings.enableAudio,
            ),
          ),
        ),
      ).thenAnswer((_) async => 1);

      final int cameraId = await camera.createCamera(
        const CameraDescription(
          name: 'Test',
          lensDirection: CameraLensDirection.back,
          sensorOrientation: 0,
        ),
        ResolutionPreset.high,
      );

      final Future<void> initializeFuture = camera.initializeCamera(cameraId);
      camera.cameraEventStreamController.add(
        CameraInitializedEvent(
          cameraId,
          1920,
          1080,
          ExposureMode.auto,
          true,
          FocusMode.auto,
          true,
        ),
      );
      await initializeFuture;

      expect(cameraId, 1);
      verify(
        mockCameraApi.initialize(PlatformImageFormatGroup.yuv420),
      ).called(1);
    });

    test('Should send a disposal call on dispose', () async {
      final OhosCamera camera = OhosCamera(hostApi: mockCameraApi);
      when(
        mockCameraApi.create(
          'Test',
          argThat(
            predicate(
              (PlatformMediaSettings settings) =>
                  settings.resolutionPreset == PlatformResolutionPreset.high &&
                  !settings.enableAudio,
            ),
          ),
        ),
      ).thenAnswer((_) async => 1);
      final int cameraId = await camera.createCamera(
        const CameraDescription(
          name: 'Test',
          lensDirection: CameraLensDirection.back,
          sensorOrientation: 0,
        ),
        ResolutionPreset.high,
      );
      final Future<void> initializeFuture = camera.initializeCamera(cameraId);
      camera.cameraEventStreamController.add(
        CameraInitializedEvent(
          cameraId,
          1920,
          1080,
          ExposureMode.auto,
          true,
          FocusMode.auto,
          true,
        ),
      );
      await initializeFuture;

      await camera.dispose(cameraId);

      expect(cameraId, 1);
      verify(mockCameraApi.dispose()).called(1);
      expect(camera.hostCameraHandlers.containsKey(cameraId), isFalse);
    });
  });

  group('Event Tests', () {
    late OhosCamera camera;
    late int cameraId;
    late MockCameraApi mockCameraApi;

    setUp(() async {
      mockCameraApi = MockCameraApi();
      camera = OhosCamera(hostApi: mockCameraApi);
      cameraId = await camera.createCamera(
        const CameraDescription(
          name: 'Test',
          lensDirection: CameraLensDirection.back,
          sensorOrientation: 0,
        ),
        ResolutionPreset.high,
      );
      final Future<void> initializeFuture = camera.initializeCamera(cameraId);
      camera.cameraEventStreamController.add(
        CameraInitializedEvent(
          cameraId,
          1920,
          1080,
          ExposureMode.auto,
          true,
          FocusMode.auto,
          true,
        ),
      );
      await initializeFuture;
    });

    test('Should receive initialized event', () async {
      final Stream<CameraInitializedEvent> eventStream = camera
          .onCameraInitialized(cameraId);
      final StreamQueue<CameraInitializedEvent> streamQueue =
          StreamQueue<CameraInitializedEvent>(eventStream);

      final PlatformSize previewSize = PlatformSize(width: 3840, height: 2160);
      final CameraInitializedEvent event = CameraInitializedEvent(
        cameraId,
        previewSize.width,
        previewSize.height,
        ExposureMode.auto,
        true,
        FocusMode.auto,
        true,
      );
      camera.hostCameraHandlers[cameraId]!.initialized(
        PlatformCameraState(
          previewSize: previewSize,
          exposureMode: PlatformExposureMode.auto,
          focusMode: PlatformFocusMode.auto,
          exposurePointSupported: true,
          focusPointSupported: true,
        ),
      );

      expect(await streamQueue.next, event);

      await streamQueue.cancel();
    });

    test('Should receive camera closing events', () async {
      final Stream<CameraClosingEvent> eventStream = camera.onCameraClosing(
        cameraId,
      );
      final StreamQueue<CameraClosingEvent> streamQueue =
          StreamQueue<CameraClosingEvent>(eventStream);

      final CameraClosingEvent event = CameraClosingEvent(cameraId);
      for (int i = 0; i < 3; i++) {
        camera.hostCameraHandlers[cameraId]!.closed();
      }

      expect(await streamQueue.next, event);
      expect(await streamQueue.next, event);
      expect(await streamQueue.next, event);

      await streamQueue.cancel();
    });

    test('Should receive camera error events', () async {
      final Stream<CameraErrorEvent> errorStream = camera.onCameraError(
        cameraId,
      );
      final StreamQueue<CameraErrorEvent> streamQueue =
          StreamQueue<CameraErrorEvent>(errorStream);

      final CameraErrorEvent event = CameraErrorEvent(
        cameraId,
        'Error Description',
      );
      for (int i = 0; i < 3; i++) {
        camera.hostCameraHandlers[cameraId]!.error('Error Description');
      }

      expect(await streamQueue.next, event);
      expect(await streamQueue.next, event);
      expect(await streamQueue.next, event);

      await streamQueue.cancel();
    });

    test('Should receive device orientation change events', () async {
      final Stream<DeviceOrientationChangedEvent> eventStream = camera
          .onDeviceOrientationChanged();
      final StreamQueue<DeviceOrientationChangedEvent> streamQueue =
          StreamQueue<DeviceOrientationChangedEvent>(eventStream);

      const DeviceOrientationChangedEvent event = DeviceOrientationChangedEvent(
        DeviceOrientation.portraitUp,
      );
      for (int i = 0; i < 3; i++) {
        camera.hostHandler.deviceOrientationChanged(
          PlatformDeviceOrientation.portraitUp,
        );
      }

      expect(await streamQueue.next, event);
      expect(await streamQueue.next, event);
      expect(await streamQueue.next, event);

      await streamQueue.cancel();
    });

    test('Should receive OHOS camera switched events', () async {
      final StreamQueue<String> streamQueue = StreamQueue<String>(
        camera.onCameraSwitched(cameraId),
      );

      camera.hostCameraHandlers[cameraId]!.cameraSwitched('rearCamera');

      expect(await streamQueue.next, 'rearCamera');

      await streamQueue.cancel();
    });
  });

  group('Function Tests', () {
    late OhosCamera camera;
    late int cameraId;
    late MockCameraApi mockCameraApi;

    setUp(() async {
      mockCameraApi = MockCameraApi();
      camera = OhosCamera(hostApi: mockCameraApi);
      cameraId = await camera.createCamera(
        const CameraDescription(
          name: 'Test',
          lensDirection: CameraLensDirection.back,
          sensorOrientation: 0,
        ),
        ResolutionPreset.high,
      );
      final Future<void> initializeFuture = camera.initializeCamera(cameraId);
      camera.cameraEventStreamController.add(
        CameraInitializedEvent(
          cameraId,
          1920,
          1080,
          ExposureMode.auto,
          true,
          FocusMode.auto,
          true,
        ),
      );
      await initializeFuture;
    });

    test(
      'Should fetch CameraDescription instances for available cameras',
      () async {
        final List<PlatformCameraDescription?> returnData =
            <PlatformCameraDescription?>[
              PlatformCameraDescription(
                name: 'Test 1',
                lensDirection: PlatformCameraLensDirection.front,
                sensorOrientation: 1,
              ),
              PlatformCameraDescription(
                name: 'Test 2',
                lensDirection: PlatformCameraLensDirection.back,
                sensorOrientation: 2,
              ),
            ];
        when(
          mockCameraApi.getAvailableCameras(),
        ).thenAnswer((_) async => returnData);

        final List<CameraDescription> cameras = await camera.availableCameras();

        expect(cameras.length, returnData.length);
        for (int i = 0; i < returnData.length; i++) {
          final PlatformCameraDescription platformCameraDescription =
              returnData[i]!;
          final CameraDescription cameraDescription = CameraDescription(
            name: platformCameraDescription.name,
            lensDirection: cameraLensDirectionFromPlatform(
              platformCameraDescription.lensDirection,
            ),
            sensorOrientation: platformCameraDescription.sensorOrientation,
          );
          expect(cameras[i], cameraDescription);
        }
      },
    );

    test('Should ignore null camera descriptions from the host API', () async {
      when(mockCameraApi.getAvailableCameras()).thenAnswer(
        (_) async => <PlatformCameraDescription?>[
          null,
          PlatformCameraDescription(
            name: 'Test 1',
            lensDirection: PlatformCameraLensDirection.front,
            sensorOrientation: 1,
          ),
        ],
      );

      final List<CameraDescription> cameras = await camera.availableCameras();

      expect(cameras, hasLength(1));
      expect(cameras.single.name, 'Test 1');
    });

    test(
      'Should throw CameraException when availableCameras throws a PlatformException',
      () {
        when(mockCameraApi.getAvailableCameras()).thenThrow(
          PlatformException(
            code: 'TESTING_ERROR_CODE',
            message: 'Mock error message used during testing.',
          ),
        );

        expect(
          camera.availableCameras,
          throwsA(
            isA<CameraException>()
                .having(
                  (CameraException e) => e.code,
                  'code',
                  'TESTING_ERROR_CODE',
                )
                .having(
                  (CameraException e) => e.description,
                  'description',
                  'Mock error message used during testing.',
                ),
          ),
        );
      },
    );

    test('Should take a picture and return an XFile instance', () async {
      when(
        mockCameraApi.takePicture(),
      ).thenAnswer((_) async => '/test/path.jpg');

      final XFile file = await camera.takePicture(cameraId);

      expect(file.path, '/test/path.jpg');
    });

    test(
      'Should complete prepareForVideoRecording without host calls',
      () async {
        await camera.prepareForVideoRecording();
      },
    );

    test('Should start recording a video', () async {
      await camera.startVideoRecording(cameraId);

      verify(mockCameraApi.startVideoRecording(false)).called(1);
    });

    test(
      'Should pass enableStream if callback is passed when starting recording a video',
      () async {
        await camera.startVideoCapturing(
          VideoCaptureOptions(
            cameraId,
            streamCallback: (CameraImageData imageData) {},
          ),
        );

        verify(mockCameraApi.startVideoRecording(true)).called(1);
      },
    );

    test('Should stop a video recording and return the file', () async {
      when(
        mockCameraApi.stopVideoRecording(),
      ).thenAnswer((_) async => '/test/path.mp4');

      final XFile file = await camera.stopVideoRecording(cameraId);

      expect(file.path, '/test/path.mp4');
    });

    test('Should pause a video recording', () async {
      await camera.pauseVideoRecording(cameraId);

      verify(mockCameraApi.pauseVideoRecording()).called(1);
    });

    test('Should resume a video recording', () async {
      await camera.resumeVideoRecording(cameraId);

      verify(mockCameraApi.resumeVideoRecording()).called(1);
    });

    test('Should set the description while recording', () async {
      const CameraDescription camera2Description = CameraDescription(
        name: 'Test2',
        lensDirection: CameraLensDirection.front,
        sensorOrientation: 0,
      );

      await camera.setDescriptionWhileRecording(camera2Description);

      verify(
        mockCameraApi.setDescriptionWhileRecording(camera2Description.name),
      ).called(1);
    });

    test('Should set the flash mode', () async {
      await camera.setFlashMode(cameraId, FlashMode.torch);
      await camera.setFlashMode(cameraId, FlashMode.always);
      await camera.setFlashMode(cameraId, FlashMode.auto);
      await camera.setFlashMode(cameraId, FlashMode.off);

      verify(mockCameraApi.setFlashMode(PlatformFlashMode.torch)).called(1);
      verify(mockCameraApi.setFlashMode(PlatformFlashMode.always)).called(1);
      verify(mockCameraApi.setFlashMode(PlatformFlashMode.auto)).called(1);
      verify(mockCameraApi.setFlashMode(PlatformFlashMode.off)).called(1);
    });

    test('Should set the exposure mode', () async {
      await camera.setExposureMode(cameraId, ExposureMode.auto);
      await camera.setExposureMode(cameraId, ExposureMode.locked);

      verify(
        mockCameraApi.setExposureMode(PlatformExposureMode.auto),
      ).called(1);
      verify(
        mockCameraApi.setExposureMode(PlatformExposureMode.locked),
      ).called(1);
    });

    test('Should set the exposure point', () async {
      await camera.setExposurePoint(cameraId, const Point<double>(0.4, 0.5));
      await camera.setExposurePoint(cameraId, null);

      verify(
        mockCameraApi.setExposurePoint(
          argThat(
            predicate(
              (PlatformPoint point) => point.x == 0.4 && point.y == 0.5,
            ),
          ),
        ),
      ).called(1);
      verify(mockCameraApi.setExposurePoint(null)).called(1);
    });

    test('Should get the min exposure offset', () async {
      when(mockCameraApi.getMinExposureOffset()).thenAnswer((_) async => 2.0);

      final double minExposureOffset = await camera.getMinExposureOffset(
        cameraId,
      );

      expect(minExposureOffset, 2.0);
    });

    test('Should get the max exposure offset', () async {
      when(mockCameraApi.getMaxExposureOffset()).thenAnswer((_) async => 2.0);

      final double maxExposureOffset = await camera.getMaxExposureOffset(
        cameraId,
      );

      expect(maxExposureOffset, 2.0);
    });

    test('Should get the exposure offset step size', () async {
      when(
        mockCameraApi.getExposureOffsetStepSize(),
      ).thenAnswer((_) async => 0.25);

      final double stepSize = await camera.getExposureOffsetStepSize(cameraId);

      expect(stepSize, 0.25);
    });

    test('Should set the exposure offset', () async {
      when(mockCameraApi.setExposureOffset(0.5)).thenAnswer((_) async => 0.6);

      final double actualOffset = await camera.setExposureOffset(cameraId, 0.5);

      expect(actualOffset, 0.6);
    });

    test('Should set the focus mode', () async {
      await camera.setFocusMode(cameraId, FocusMode.auto);
      await camera.setFocusMode(cameraId, FocusMode.locked);

      verify(mockCameraApi.setFocusMode(PlatformFocusMode.auto)).called(1);
      verify(mockCameraApi.setFocusMode(PlatformFocusMode.locked)).called(1);
    });

    test('Should set the focus point', () async {
      await camera.setFocusPoint(cameraId, const Point<double>(0.4, 0.5));
      await camera.setFocusPoint(cameraId, null);

      verify(
        mockCameraApi.setFocusPoint(
          argThat(
            predicate(
              (PlatformPoint point) => point.x == 0.4 && point.y == 0.5,
            ),
          ),
        ),
      ).called(1);
      verify(mockCameraApi.setFocusPoint(null)).called(1);
    });

    test('Should build a texture widget as preview widget', () async {
      final Widget widget = camera.buildPreview(cameraId);

      expect(widget is Texture, isTrue);
      expect((widget as Texture).textureId, cameraId);
    });

    test('Should get the max zoom level', () async {
      when(mockCameraApi.getMaxZoomLevel()).thenAnswer((_) async => 10.0);

      final double maxZoomLevel = await camera.getMaxZoomLevel(cameraId);

      expect(maxZoomLevel, 10.0);
    });

    test('Should get the min zoom level', () async {
      when(mockCameraApi.getMinZoomLevel()).thenAnswer((_) async => 1.0);

      final double minZoomLevel = await camera.getMinZoomLevel(cameraId);

      expect(minZoomLevel, 1.0);
    });

    test('Should set the zoom level', () async {
      await camera.setZoomLevel(cameraId, 2.0);

      verify(mockCameraApi.setZoomLevel(2.0)).called(1);
    });

    test(
      'Should throw CameraException when illegal zoom level is supplied',
      () async {
        when(mockCameraApi.setZoomLevel(-1.0)).thenThrow(
          PlatformException(code: 'ZOOM_ERROR', message: 'Illegal zoom error'),
        );

        expect(
          () => camera.setZoomLevel(cameraId, -1.0),
          throwsA(
            isA<CameraException>()
                .having((CameraException e) => e.code, 'code', 'ZOOM_ERROR')
                .having(
                  (CameraException e) => e.description,
                  'description',
                  'Illegal zoom error',
                ),
          ),
        );
      },
    );

    test('Should lock the capture orientation', () async {
      await camera.lockCaptureOrientation(
        cameraId,
        DeviceOrientation.portraitUp,
      );

      verify(
        mockCameraApi.lockCaptureOrientation(
          PlatformDeviceOrientation.portraitUp,
        ),
      ).called(1);
    });

    test('Should unlock the capture orientation', () async {
      await camera.unlockCaptureOrientation(cameraId);

      verify(mockCameraApi.unlockCaptureOrientation()).called(1);
    });

    test('Should pause the camera preview', () async {
      await camera.pausePreview(cameraId);

      verify(mockCameraApi.pausePreview()).called(1);
    });

    test('Should resume the camera preview', () async {
      await camera.resumePreview(cameraId);

      verify(mockCameraApi.resumePreview()).called(1);
    });

    test('Should report support for image streaming', () async {
      expect(camera.supportsImageStreaming(), true);
    });

    test('Should start streaming', () async {
      final StreamSubscription<CameraImageData> subscription = camera
          .onStreamedFrameAvailable(cameraId)
          .listen((CameraImageData imageData) {});

      verify(mockCameraApi.startImageStream()).called(1);

      await subscription.cancel();
    });

    test('Should stop streaming', () async {
      final StreamSubscription<CameraImageData> subscription = camera
          .onStreamedFrameAvailable(cameraId)
          .listen((CameraImageData imageData) {});
      await subscription.cancel();

      verify(mockCameraApi.startImageStream()).called(1);
      verify(mockCameraApi.stopImageStream()).called(1);
    });
  });
}
