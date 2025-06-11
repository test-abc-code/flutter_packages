> 模板版本: v0.0.1

<p align="center">
  <h1 align="center"> <code>file_picker</code> </h1>
</p>

本项目基于 [file_picker@8.0.6](https://pub.dev/packages/file_picker/versions/8.0.6) 开发。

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
      path: packages/file_selector/file_selector

...
```

执行命令

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 使用案例

使用案例详见 [ohos/example](https://gitcode.com/openharmony-sig/fluttertpc_file_picker/blob/master/ohos/example/lib/main.dart)

## 2. 约束与限制

### 2.1 兼容性

在以下版本中已测试通过

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;
2. Flutter: 3.22.1-ohos-1.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

## 3. 属性

> [!TIP] "Platform"列表示该属性在原三方库上支持的平台。

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

### Filters

| Name            | Description                                  | Type | Required | Platform | ohos Support |
|-----------------|----------------------------------------------|------|----------|----------|-------------------|
| FileType.any    | 选择所有可用的文件                     | enum | no       | all      | yes               |
| FileType.custom | 选择与提供的允许扩展相匹配的扩展路径      | enum | no       | all      | yes               |
| FileType.image  | 选择图像文件                          | enum | no       | all      | yes               |
| FileType.video  | 选择视频文件                          | enum | no       | all      | yes               |
| FileType.media  | 选择视频或图像文件                     | enum | no       | all      | yes               |
| FileType.audio  | 选择音频文件                          | enum | no       | all      | yes               |

### Parameters

| Name               | Description                                                                                        | Type                        | Required | Platform   | ohos Support |
|--------------------|----------------------------------------------------------------------------------------------------|-----------------------------|----------|------------|-------------------|
| allowedExtensions  | 接受允许过滤的扩展列表                                                                             | List?                       | no       | all        | yes               |
| dialogTitle        | 桌面平台模态对话框的标题设置                                                                       | String?                     | no       | desktop    | no                |
| initialDirectory   | 可以设置路径来指定对话框应该打开的位置                                                   | String?                     | no       | desktop    | no                |
| withData           | 设置文件是否应立即加载到内存中并在其 PlatformFile 实例上作为 Uint8List 提供                        | bool?                       | no       | mobile,web | yes               |
| compressionQuality | 定义压缩图像时使用的压缩质量百分比。此值的范围是 0（无压缩）到 100                                 | int?                        | no       | mobile     | no                |
| withReadStream     | 允许将文件读入 Stream<List> 而不是立即将其加载到内存中，以防止高使用率，特别是对于较大的文件       | bool?                       | no       | mobile,web | no                |
| lockParentWindow   | 如果为 true，则子窗口（文件选择器窗口）将停留在 Flutter 窗口前面，直到它被关闭（就像模态窗口一样） | bool?                       | no       | windows    | no                |
| type               | 定义过滤文件的类型。                                                                               | FileType                    | no       | all        | yes               |
| onFileLoading      | 提供后，将接收所选文件的处理状态                                                                   | Function(FilePickerStatus)? | no       | mobile,web | no                |

## 4. API

> [!TIP] "Platform"列表示该属性在原三方库上支持的平台。

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

| Name                | Description                                                                                                                                                                                                                            | Type     | ohos Support |
|---------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|----------|-------------------|
| openFile           | Opens a file selection dialog and returns the path chosen by the user.                                                                                                                                                 | function | yes               |
| openFiles    | pens a file dialog for loading files and returns a list of file responses chosen by the user.                | function | yes               |
| getDirectoryPath | Opens a file dialog for loading directories and returns a directory paths. | function | yes               |
| getSaveLocation | Opens a save dialog and returns the target path chosen by the user. | function | no               |
| getDirectoryPaths | Opens a directory selection dialog and returns a list of the paths chosen by the user. | function | no               |

### openFile Parameters 

| Name               | Description                                                                                                                                                                         | Type                        | ohos Support |
|--------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|-----------------------------|-------------------|
| arg_initialDirectory  | The initial directory for file selection                                                                                                                                 | String?               | yes               |
| arg_allowedTypes  | The allowed file types                                                                                                                                 | List<String?>               | yes               |

### openFiles Parameters

| Name               | Description                                                                                                                                                                         | Type                        | ohos Support |
|--------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|-----------------------------|-------------------|
| arg_initialDirectory  | The initial directory for file selection                                                                                                                                 | String?               | yes               |
| arg_allowedTypes  | The allowed file types                                                                                                                                 | List<String?>               | yes               |

### getDirectoryPath Parameters

| Name               | Description                                                                                                                                                                         | Type                        | ohos Support |
|--------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|-----------------------------|-------------------|
| arg_initialDirectory  | The initial directory for file selection                                                                                                                                 | String?               | yes               |

## 5. 遗留问题

## 6. 其他

## 7. 开源协议

本项目基于 [The MIT License (MIT)](https://gitcode.com/openharmony-sig/fluttertpc_file_picker/blob/master/ohos/LICENSE) ，请自由地享受和参与开源。