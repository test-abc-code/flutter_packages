> 模板版本: v0.0.1

<p align="center">
  <h1 align="center"> <code>camera_ohos</code> </h1>
</p>



本项目基于 [camera_android 0.10.8+8](https://pub.dev/packages/camera_android/versions/0.10.8+8) 开发。

## 1. 安装与使用

### 1.1 安装方式

进入到工程目录并在 pubspec.yaml 中添加以下依赖：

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

执行命令

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 使用案例

使用案例详见 [ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/camera/camera_ohos/example/lib/main.dart)

## 2. 约束与限制

### 2.1 兼容性

在以下版本中已测试通过

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;
2. Flutter: 3.22.1-ohos-1.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

### 2.2 权限要求

####  2.2.1 在 entry 目录下的module.json5中添加权限

打开 `entry/src/main/module.json5`，添加：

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

#### 2.2.2 在 entry 目录下添加申请以上权限的原因

打开 `entry/src/main/resources/base/element/string.json`，添加：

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

## 3. 属性

> [!TIP] "Platform"列表示该属性在原三方库上支持的平台。

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

### ImageFormatGroup

| Name                      | Description | Type | ohos Support |
| ------------------------- | ----------- | ---- | ------------ |
| ImageFormatGroup.unknown  |             | enum |              |
| ImageFormatGroup.yuv420   |             | enum |              |
| ImageFormatGroup.bgra8888 |             | enum |              |
| ImageFormatGroup.jpeg     |             | enum |              |
| ImageFormatGroup.nv21     |             | enum |              |



## 4   . API

> [!TIP] "Platform"列表示该属性在原三方库上支持的平台。

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

| Name                         | Description                              | Type     | ohos Support |
| ---------------------------- | ---------------------------------------- | -------- | ------------ |
| availableCameras             | 可用摄像头列表                           | function | yes          |
| createCamera                 | 创建一个未初始化的相机实例，并返回相机ID | function | yes          |
| initializeCamera             | 初始化设备上的相机                       | function | yes          |
| dispose                      | 释放相机                                 | function | yes          |
| lockCaptureOrientation       | 锁定预览方向                             | function | yes          |
| unlockCaptureOrientation     | 解锁预览方向                             | function | yes          |
| takePicture                  | 拍照                                     | function | yes          |
| prepareForVideoRecording     | 准备视频录制                             | function | yes          |
| startVideoRecording          | 开始录制视频                             | function | yes          |
| startVideoCapturing          | 开始录制视频和流媒体会话                 | function | yes          |
| stopVideoRecording           | 停止视频录制                             | function | yes          |
| pauseVideoRecording          | 暂停视频录制                             | function | yes          |
| resumeVideoRecording         | 继续视频录制                             | function | yes          |
| setFlashMode                 | 设置闪光灯模式                           | function | yes          |
| setExposureMode              | 设置曝光模式                             | function | yes          |
| setExposurePoint             | 设置曝光点位置                           | function | yes          |
| getMinExposureOffset         | 获取最小曝光值                           | function | yes          |
| getMaxExposureOffset         | 获取最大曝光值                           | function | yes          |
| getExposureOffsetStepSize    | 获取曝光步长                             | function | yes          |
| setExposureOffset            | 设置曝光值                               | function | yes          |
| setFocusMode                 | 设置焦点模式                             | function | yes          |
| setFocusPoint                | 设置焦点位置                             | function | yes          |
| getMaxZoomLevel              | 获取最大缩放值                           | function | yes          |
| getMinZoomLevel              | 获取最小缩放值                           | function | yes          |
| setZoomLevel                 | 设置缩放级别                             | function | yes          |
| pausePreview                 | 暂停预览                                 | function | yes          |
| resumePreview                | 恢复预览                                 | function | yes          |
| setDescriptionWhileRecording | 在录制时设置摄像头                       | function | no           |

## 5. 遗留问题

- [ ] ohos 端 执行setDescriptionWhileRecording 设置无效，并返回错误提示：

  ```
  Camera switching is not supported while recording.
  ```

  

## 6. 其他

## 7. 开源协议

本项目基于 [The MIT License (MIT)](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/camera/camera_ohos/LICENSE) ，请自由地享受和参与开源。