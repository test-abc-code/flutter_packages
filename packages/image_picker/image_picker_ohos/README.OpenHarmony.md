> Template version: v0.0.1

<p align="center">
  <h1 align="center"> <code>image_picker</code> </h1>
</p>


This project is based on [image_picker@1.0.2](https://pub.dev/packages/image_picker/versions/1.0.2).

## 1. Installation and Usage

### 1.1 Installation

Go to the project directory and add the following dependencies in pubspec.yaml

<!-- tabs:start -->

#### pubspec.yaml

```yaml
...

dependencies:  
  image_picker_ohos:
    git:
      url: "https://gitcode.com/openharmony-sig/flutter_packages.git"
      path: "packages/image_picker/image_picker_ohos"

...
```

Execute Command

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 Usage

For use cases [ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/tree/br_3.7.12-ohos-1.1.1/packages/image_picker/image_picker_ohos/example/lib/main.dart)

## 2. Constraints

### 2.1 Compatibility

This document is verified based on the following versions:

1. Flutter: 3.7.12-ohos-1.1.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

## 3. Properties

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

### ImageSource

| Name                | Description        | Type | ohos Support |
| ------------------- | ------------------ | ---- | ------------ |
| ImageSource.camera  | 选择所有可用的文件 | enum | yes          |
| ImageSource.gallery | 打开用户的照片库   | enum | yes          |

### CameraDevice

| Name               | Description           | Type | ohos Support |
| ------------------ | --------------------- | ---- | ------------ |
| CameraDevice.rear  | Use the rear camera.  | enum | yes          |
| CameraDevice.front | Use the front camera. | enum | yes          |

## 4. API

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

| Name                | Description                                                  | Type     | ohos Support |
| ------------------- | ------------------------------------------------------------ | -------- | ------------ |
| pickImage           | Returns an [XFile] object wrapping the image that was picked. | function | yes          |
| pickMultiImage      | Returns a [List<XFile>] object wrapping the images that were picked. | function | yes          |
| pickMedia           | Returns an [XFile] of the image or video that was picked.    | function | yes          |
| pickMultipleMedia   | Returns a [List<XFile>] with the images and/or videos that were picked. | function | yes          |
| pickVideo           | Returns an [XFile] object wrapping the video that was picked. | function | yes          |
| retrieveLostData    | Retrieve the lost [XFile] when [pickImage], [pickMultiImage] or [pickVideo] failed because the MainActivity <br />is destroyed. (Android only) | function | no           |
| supportsImageSource | Returns true if the current platform implementation supports [source]. | bool     | no           |

### pickImage Parameters

| Name                  | Description                                                  | Type         | ohos Support |
| --------------------- | ------------------------------------------------------------ | ------------ | ------------ |
| source                | The `source` argument controls where the image comes from. This can be either [ImageSource.camera] or [ImageSource.gallery]. | ImageSource  | yes          |
| maxWidth              | maxWidth                                                     | double       | yes          |
| maxHeight             | maxHeight                                                    | double       | yes          |
| imageQuality          | The `imageQuality` argument modifies the quality of the image, ranging from 0-100 | int          | yes          |
| preferredCameraDevice | Use `preferredCameraDevice` to specify the camera to use when the `source` is [ImageSource.camera]. | CameraDevice | yes          |
| requestFullMetadata   | Use `requestFullMetadata` (defaults to `true`) to control how much additional | bool         | yes          |

### pickMultiImage Parameters

| Name                | Description                                                  | Type   | ohos Support |
| ------------------- | ------------------------------------------------------------ | ------ | ------------ |
| maxWidth            | maxWidth                                                     | double | yes          |
| maxHeight           | maxHeight                                                    | double | yes          |
| imageQuality        | The `imageQuality` argument modifies the quality of the image, ranging from 0-100 | int    | yes          |
| requestFullMetadata | Use `requestFullMetadata` (defaults to `true`) to control how much additional | bool   | yes          |

### pickMedia Parameters

| Name                | Description                                                  | Type   | ohos Support |
| ------------------- | ------------------------------------------------------------ | ------ | ------------ |
| maxWidth            | maxWidth                                                     | double | yes          |
| maxHeight           | maxHeight                                                    | double | yes          |
| imageQuality        | The `imageQuality` argument modifies the quality of the image, ranging from 0-100 | int    | yes          |
| requestFullMetadata | Use `requestFullMetadata` (defaults to `true`) to control how much additional | bool   | yes          |

### pickMultipleMedia Parameters

| Name                | Description                                                  | Type   | ohos Support |
| ------------------- | ------------------------------------------------------------ | ------ | ------------ |
| maxWidth            | maxWidth                                                     | double | yes          |
| maxHeight           | maxHeight                                                    | double | yes          |
| imageQuality        | The `imageQuality` argument modifies the quality of the image, ranging from 0-100 | int    | yes          |
| requestFullMetadata | Use `requestFullMetadata` (defaults to `true`) to control how much additional | bool   | yes          |

### pickVideo Parameters

| Name                  | Description                                                  | Type         | ohos Support |
| --------------------- | ------------------------------------------------------------ | ------------ | ------------ |
| source                | The `source` argument controls where the image comes from. This can be either [ImageSource.camera] or [ImageSource.gallery]. | ImageSource  | yes          |
| preferredCameraDevice | Use `preferredCameraDevice` to specify the camera to use when the `source` is [ImageSource.camera]. | CameraDevice | yes          |
| CameraDevice          | The [maxDuration] argument specifies the maximum duration of the captured video. If no [maxDuration] is specified, the maximum duration will be infinite. | int          | yes          |

## 5. Known Issues

## 6. Others

## 7. License

This project is licensed under  [Apache License 2.0](https://gitcode.com/openharmony-sig/fluttertpc_file_picker/blob/master/ohos/LICENSE) .

