> 模板版本: v0.0.1

<p align="center">
  <h1 align="center"> <code>image_picker</code> </h1>
</p>


本项目基于 [image_picker@1.0.2](https://pub.dev/packages/image_picker/versions/1.0.2) 开发。

## 1. 安装与使用

### 1.1 安装方式

进入到工程目录并在 pubspec.yaml 中添加以下依赖：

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

执行命令

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 使用案例

使用案例详见 [ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/tree/br_3.7.12-ohos-1.1.1/packages/image_picker/image_picker_ohos/example/lib/main.dart)

## 2. 约束与限制

### 2.1 兼容性

在以下版本中已测试通过

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

## 3. 属性

> [!TIP] "Platform"列表示该属性在原三方库上支持的平台。

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

### ImageSource

| Name            | Description                                  | Type | ohos Support |
|-----------------|----------------------------------------------|------|-------------------|
| ImageSource.camera | 选择所有可用的文件                     | enum | yes               |
| ImageSource.front | 打开用户的照片库 | enum | yes               |

### ImageSource

| Name              | Description      | Type | ohos Support |
| ----------------- | ---------------- | ---- | ------------ |
| ImageSource.rear  | 使用后置摄像头。 | enum | yes          |
| ImageSource.front | 使用前置摄像头。 | enum | yes          |

## 4. API

> [!TIP] "Platform"列表示该属性在原三方库上支持的平台。

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

| Name                | Description                                                                                                             | Type     | ohos Support |
|---------------------|-------------------------------------------------------------------------------------------------------------------------|----------|-------------------|
| pickImage | 选择图片                                                     | function | yes               |
| pickMultiImage | 选择多张图片 | function | yes               |
| pickMedia | 返回拾取的图像或视频的[XFile]。                                                       | function | yes               |
| pickMultipleMedia | 返回一个[List<XFile>]，其中包含拾取的图像和/或视频。                    | function | yes               |
| pickVideo | 返回一个[XFile]对象，用于包装拾取的视频。 | function | yes |
| retrieveLostData | [pickImage]、[pickMultiImage]或[pickVideo]失败时，检索丢失的[XFile]。（仅限安卓系统） | function | no |
| supportsImageSource | 判断当前设备是否支持ImageSource模式 | bool | no |

### pickImage Parameters

| Name                  | Description                                                  | Type         | ohos Support |
| --------------------- | ------------------------------------------------------------ | ------------ | ------------ |
| source                | “source”参数控制图像的来源。这可以是[ImageSource.camer]或[ImageSource.gallery] | ImageSource  | yes          |
| maxWidth              | 最大宽度                                                     | double       | yes          |
| maxHeight             | 最大高度                                                     | double       | yes          |
| imageQuality          | 修改图像的质量，范围从0到100                                 | int          | yes          |
| preferredCameraDevice | 使用“preferredCameraDevice”指定当“源”为[ImageSource.camer]时要使用的相机。 | CameraDevice | yes          |
| requestFullMetadata   | 使用`requestFullMetadata `（默认为`true`）来控制额外的数据量 | bool         | yes          |

### pickMultiImage Parameters

| Name                | Description                                                  | Type   | ohos Support |
| ------------------- | ------------------------------------------------------------ | ------ | ------------ |
| maxWidth            | maxWidth                                                     | double | yes          |
| maxHeight           | maxHeight                                                    | double | yes          |
| imageQuality        | 修改图像的质量，范围从0到100                                 | int    | yes          |
| requestFullMetadata | 使用`requestFullMetadata `（默认为`true`）来控制额外的数据量 | bool   | yes          |

### pickMedia Parameters

| Name                | Description                                                  | Type   | ohos Support |
| ------------------- | ------------------------------------------------------------ | ------ | ------------ |
| maxWidth            | maxWidth                                                     | double | yes          |
| maxHeight           | maxHeight                                                    | double | yes          |
| imageQuality        | 修改图像的质量，范围从0到100                                 | int    | yes          |
| requestFullMetadata | 使用`requestFullMetadata `（默认为`true`）来控制额外的数据量 | bool   | yes          |

### pickMultipleMedia Parameters

| Name                | Description                                                  | Type   | ohos Support |
| ------------------- | ------------------------------------------------------------ | ------ | ------------ |
| maxWidth            | maxWidth                                                     | double | yes          |
| maxHeight           | maxHeight                                                    | double | yes          |
| imageQuality        | 修改图像的质量，范围从0到100                                 | int    | yes          |
| requestFullMetadata | 使用`requestFullMetadata `（默认为`true`）来控制额外的数据量 | bool   | yes          |

### pickVideo Parameters

| Name                  | Description                                                  | Type         | ohos Support |
| --------------------- | ------------------------------------------------------------ | ------------ | ------------ |
| source                | “source”参数控制图像的来源。这可以是[ImageSource.camer]或[ImageSource.gallery] | ImageSource  | yes          |
| preferredCameraDevice | 使用“preferredCameraDevice”指定当“源”为[ImageSource.camer]时要使用的相机。 | CameraDevice | yes          |
| CameraDevice          | [maxDuration]参数指定捕获视频的最大持续时间。如果没有指定[maxDuration]，则最大持续时间将是无限的。 | int          | yes          |

## 5. 遗留问题

无

## 6. 其他

## 7. 开源协议

本项目基于 [Apache License 2.0](https://gitcode.com/openharmony-sig/fluttertpc_file_picker/blob/master/ohos/LICENSE) ，请自由地享受和参与开源。
