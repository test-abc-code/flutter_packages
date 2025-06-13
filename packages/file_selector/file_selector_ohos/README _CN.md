<p align="center">
  <h1 align="center"> <code>file_selector</code> </h1>
</p>

本项目基于 [file_selector@1.0.1](https://pub.dev/packages/file_selector/versions/1.0.1) 开发。

## 1. 安装与使用

### 1.1 安装方式

进入到工程目录并在 pubspec.yaml 中添加以下依赖：

<!-- tabs:start -->

#### pubspec.yaml

```yaml
...

dependencies:
  file_selector:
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

使用案例详见 [ohos/example](./example)

## 2. 约束与限制

### 2.1 兼容性

在以下版本中已测试通过

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

## 3. API

> [!TIP] "Platform"列表示该属性在原三方库上支持的平台。

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

| Name                                                         | return value                                          | Description                                                  | Type     | ohos Support |
| ------------------------------------------------------------ | ----------------------------------------------------- | ------------------------------------------------------------ | -------- | ------------ |
| openFile({List<XTypeGroup>? acceptedTypeGroups, String? initialDirectory, String? confirmButtonText,})                                           | Future<XFile?> | Opens a file dialog for loading files and returns a list of file responses chosen by the user.                  | function | yes          |
| openFiles({List<XTypeGroup>? acceptedTypeGroups, String? initialDirectory, String? confirmButtonText,})                                           | Future<List<XFile>> | Opens a file dialog for loading files and returns a list of file responses chosen by the user.                  | function | yes          |
| getDirectoryPath({String? initialDirectory, String? confirmButtonText,})                                           | Future<String?> | Opens a file dialog for loading directories and returns a directory paths.                  | function | yes          |

### Parameters 

| Name               | Description                                                                                                                                                                         | Type                        | ohos Support |
|--------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|-----------------------------|-------------------|
| acceptedTypeGroups  | a list of file type groups that can be selected in the dialog, How this is displayed depends on the pltaform .selection                                                                                                                                 | List<XTypeGroup>?               | yes               |
| initialDirectory  | the full path to the directory that will be displayed when the dialog is opened. When not provided, the platform will pick an initial location.                                                                                                                                 | String?               | yes               |
| confirmButtonTex  | the text in the confirmation button of the dialog. When not provided, the default OS label is used (for example, "Open"). location.                                                                                                                                 | String?               | yes               |

## 4. 遗留问题

## 5. 其他

## 6. 开源协议

本项目基于 [BSD-3-Clause](./LICENSE) ，请自由地享受和参与开源。

> 模板版本: v0.0.1