> Template version: v0.0.1

<p align="center">
  <h1 align="center"> <code>file_picker</code> </h1>
</p>

This project is based on [file_picker@1.0.1](https://pub.dev/packages/file_selector/versions/1.0.1).

## 1. Installation and Usage

### 1.1 Installation

Go to the project directory and add the following dependencies in pubspec.yaml

<!-- tabs:start -->

#### pubspec.yaml

```yaml
...

dependencies:
  file_picker:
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

For use cases [packages/file_selector/file_selector_ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/file_selector/file_selector_ohos/example/lib/main.dart)

## 2. Constraints

### 2.1 Compatibility

This document is verified based on the following versions:

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;            |

## 3. API

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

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

## 4. Known Issues

## 5. Others

## 6. License

This project is licensed under [BSD-3-Clause](D:\code\flutter_packages_5156\packages\file_selector\file_selector_ohos/LICENSE).