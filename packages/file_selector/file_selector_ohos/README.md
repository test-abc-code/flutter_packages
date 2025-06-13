<p align="center">
  <h1 align="center"> <code>file_selector</code> </h1>
</p>

This project is based on [file_selector@1.0.1](https://pub.dev/packages/file_selector/versions/1.0.1).

## 1. Installation and Usage

### 1.1 Installation

Go to the project directory and add the following dependencies in pubspec.yaml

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

Execute Command

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 Usage

For use cases [ohos/example](./example)

## 2. Constraints

### 2.1 Compatibility

This document is verified based on the following versions:

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;            |

## 3. API

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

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



## 4. Known Issues

## 5. Others

## 6. License

This project is licensed under [BSD-3-Clause](./LICENSE).

> Template version: v0.0.1