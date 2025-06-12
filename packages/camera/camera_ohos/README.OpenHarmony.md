> Template version: v0.0.1

<p align="center">
  <h1 align="center"> <code>camera_ohos</code> </h1>
</p>





This project is based on [camera_android 0.10.8+8](https://pub.dev/packages/camera_android/versions/0.10.8+8) 

## 1. Installation and Usage

### 1.1 Installation

Go to the project directory and add the following dependencies in pubspec.yaml

<!-- tabs:start -->

#### pubspec.yaml

```yaml
...

dependencies:
  file_picker_ohos:
    git: 
      url: https://gitcode.com/openharmony-tpc/flutter_packages.git
      path: packages/camera/camera_ohos

...
```

Execute Command

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 Usage

For use cases [ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/camera/camera_ohos/example/lib/main.dart)

## 2. Constraints

### 2.1 Compatibility

This document is verified based on the following versions:

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;
2. Flutter: 3.22.1-ohos-1.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

### 2.2 **Permission Requirements**

####  2.2.1 **Add permissions to the module.json5 file in the entry directory.**

Open  `entry/src/main/module.json5` and add the following information:

```diff
"requestPermissions": [
      {
        "name": "ohos.permission.CAMERA",
        "reason": "$string:reason",
        "usedScene": {
          "abilities": [
            "FormAbility"
          ],
          "when": "inuse"
        }
      },
      {
        "name": "ohos.permission.MICROPHONE",
        "reason": "$string:reason",
        "usedScene": {
          "abilities": [
            "FormAbility"
          ],
          "when": "inuse"
        }
      },
    ]
```

#### 2.2.2 **Add the reason for applying for the preceding permission to the entry directory.**

Open  `entry/src/main/resources/base/element/string.json` and add the following information:

```diff
{
  "string": [
    {
      "name": "reason",
      "value": "example"
    }
  ]
}
```



## 3. API

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

| Name                                                         | return value                                          | Description                                                  | Type     | ohos Support |
| ------------------------------------------------------------ | ----------------------------------------------------- | ------------------------------------------------------------ | -------- | ------------ |
| availableCameras()                                           | Future<List<[CameraDescription](#CameraDescription)>> | Completes with a list of available cameras.                  | function | yes          |
| createCamera(<br />[CameraDescription](#CameraDescription) cameraDescription,<br /> [ResolutionPreset](#ResolutionPreset) resolutionPreset,<br />{bool enableAudio = false}) | Future<int>                                           | Creates an uninitialized camera instance and returns the cameraId. | function | yes          |
| initializeCamera                                             |                                                       | Initializes the camera on the device.                        | function | yes          |
| dispose                                                      |                                                       | Releases the resources of this camera.                       | function | yes          |
| lockCaptureOrientation                                       |                                                       | Locks the capture orientation.                               | function | yes          |
| unlockCaptureOrientation                                     |                                                       | Unlocks the capture orientation.                             | function | yes          |
| takePicture                                                  |                                                       | Captures an image and returns the file where it was saved.   | function | yes          |
| prepareForVideoRecording                                     |                                                       | Prepare the capture session for video recording.             | function | yes          |
| startVideoRecording                                          |                                                       | Starts a video recording.                                    | function | yes          |
| startVideoCapturing                                          |                                                       | Starts a video recording and/or streaming session.           | function | yes          |
| stopVideoRecording                                           |                                                       | Stops the video recording and returns the file where it was saved. | function | yes          |
| pauseVideoRecording                                          |                                                       | Pause video recording.                                       | function | yes          |
| resumeVideoRecording                                         |                                                       | Resume video recording after pausing.                        | function | yes          |
| setFlashMode                                                 |                                                       | Sets the flash mode for the selected camera.                 | function | yes          |
| setExposureMode                                              |                                                       | Sets the exposure mode for taking pictures.                  | function | yes          |
| setExposurePoint                                             |                                                       | Sets the exposure point for automatically determining the exposure values. | function | yes          |
| getMinExposureOffset                                         |                                                       | Gets the minimum supported exposure offset for the selected camera in EV units. | function | yes          |
| getMaxExposureOffset                                         |                                                       | Gets the maximum supported exposure offset for the selected camera in EV units. | function | yes          |
| getExposureOffsetStepSize                                    |                                                       | Gets the supported step size for exposure offset for the selected camera in EV units. | function | yes          |
| setExposureOffset                                            |                                                       | Sets the exposure offset for the selected camera.            | function | yes          |
| setFocusMode                                                 |                                                       | Sets the focus mode for taking pictures.                     | function | yes          |
| setFocusPoint                                                |                                                       | Sets the focus point for automatically determining the focus values. | function | yes          |
| getMaxZoomLevel                                              |                                                       | Gets the maximum supported zoom level for the selected camera. | function | yes          |
| getMinZoomLevel                                              |                                                       | Gets the minimum supported zoom level for the selected camera. | function | yes          |
| setZoomLevel                                                 |                                                       | Set the zoom level for the selected camera.                  | function | yes          |
| pausePreview                                                 |                                                       | Pause the active preview on the current frame for the selected camera. | function | yes          |
| resumePreview                                                |                                                       | Resume the paused preview for the selected camera.           | function | yes          |
| setDescriptionWhileRecording                                 |                                                       | Sets the active camera while recording.                      | function | no           |

### Parameters

### CameraDescription

| Name              | Description                                                  | Type                                        | ohos Support |
| ----------------- | ------------------------------------------------------------ | ------------------------------------------- | ------------ |
| name              | The name of the camera device.                               | String                                      |              |
| lensDirection     | The direction the camera is facing.                          | [CameraLensDirection](#CameraLensDirection) |              |
| sensorOrientation | Clockwise angle through which the output image needs to be rotated to be upright on the device screen in its native orientation. | int                                         |              |
| lensType          | The type of lens the camera has.                             | [CameraLensType](#CameraLensType)           |              |

### CameraLensDirection

| Name                         | Description                                                  | Type | ohos Support |
| ---------------------------- | ------------------------------------------------------------ | ---- | ------------ |
| CameraLensDirection.front    | Front facing camera (a user looking at the screen is seen by the camera). | enum |              |
| CameraLensDirection.back     | Back facing camera (a user looking at the screen is not seen by the camera). | enum |              |
| CameraLensDirection.external | External camera which may not be mounted to the device.      | enum |              |

### CameraLensType

| Name                     | Description                                                  | Type | ohos Support |
| ------------------------ | ------------------------------------------------------------ | ---- | ------------ |
| CameraLensType.wide      | A built-in wide-angle camera device type.                    | enum |              |
| CameraLensType.telephoto | A built-in camera device type with a longer focal length than a wide-angle camera. | enum |              |
| CameraLensType.ultraWide | A built-in camera device type with a shorter focal length than a wide-angle camera. | enum |              |
| CameraLensType.unknown   | Unknown camera device type.                                  | enum |              |

### ResolutionPreset

| Name                       | Description                              | Type | ohos Support |
| -------------------------- | ---------------------------------------- | ---- | ------------ |
| ResolutionPreset.low       | 352x288 on iOS, ~240p on Android and Web | enum |              |
| ResolutionPreset.medium    | ~480p                                    | enum |              |
| ResolutionPreset.high      | ~720p                                    | enum |              |
| ResolutionPreset.veryHigh  | ~1080p                                   | enum |              |
| ResolutionPreset.ultraHigh | ~2160p                                   | enum |              |
| ResolutionPreset.max       | The highest resolution available.        | enum |              |

## 5. Known Issues

- [ ] On the OpenHarmony platform, invoking `setDescriptionWhileRecording` has no effect and returns an error message: 

  ```
  Camera switching is not supported while recording.
  ```

  

## 6. **Others**

## 7. **License**

This project is licensed under [The MIT License (MIT)](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/camera/camera_ohos/LICENSE).