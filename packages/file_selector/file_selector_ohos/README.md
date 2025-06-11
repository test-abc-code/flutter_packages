> Template version: v0.0.1

<p align="center">
  <h1 align="center"> <code>file_picker</code> </h1>
</p>

This project is based on [file_picker@8.0.6](https://pub.dev/packages/file_picker/versions/8.0.6).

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
      path: packages/file_selector/file_selector

...
```

Execute Command

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 Usage

For use cases [ohos/example](https://gitcode.com/openharmony-sig/fluttertpc_file_picker/blob/master/ohos/example/lib/main.dart)

## 2. Constraints

### 2.1 Compatibility

This document is verified based on the following versions:

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;
2. Flutter: 3.22.1-ohos-1.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

## 3. Properties

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

### Parameters

| Name               | Description                                                                                                                                                                         | Type                        | Required | Platform   | ohos Support |
|--------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|-----------------------------|----------|------------|-------------------|
| allowedExtensions  | Accepts a list of allowed extensions to be filtered                                                                                                                                 | List<String>?               | no       | all        | yes               |
| dialogTitle        | The title to be set on desktop platforms modal dialog. Hasn't any effect on Web or Mobile.                                                                                          | String?                     | no       | desktop    | no                |
| initialDirectory   | Can be optionally set to an absolute path to specify where the dialog should open.                                                                                                  | String?                     | no       | desktop    | no                |
| withData           | Sets if the file should be immediately loaded into memory and available as Uint8List on its PlatformFile instance.                                                                  | bool?                       | no      | mobile,web | yes               |
| compressionQuality | Defines the compression quality percentage to use when compressing images. This value ranges from 0 (no compression) to 100.                                                        | int?                         | no       | mobile     | no                |
| withReadStream     | Allows the file to be read into a Stream<List<int>> instead of immediately loading it into memory, to prevent high usage, specially with bigger files                               | bool?                       | no       | mobile,web | no                |
| lockParentWindow   | If true, then the child window (file picker window) will stay in front of the Flutter window until it is closed (like a modal window).                                              | bool?                       | no       | windows    | no                |
| type               | Defines the type of the filtered files.                                                                                                                                             | FileType                    | no       | all        | yes               |
| onFileLoading      | When provided, will receive the processing status of picked files. This is particularly useful if you want to display a loading dialog or so when files are being downloaded/cached | Function(FilePickerStatus)? | no       | mobile,web | no                |

## 4. API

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

## 5. Known Issues

## 6. Others

## 7. License

This project is licensed under [The MIT License (MIT)](https://gitcode.com/openharmony-sig/fluttertpc_file_picker/blob/master/ohos/LICENSE).