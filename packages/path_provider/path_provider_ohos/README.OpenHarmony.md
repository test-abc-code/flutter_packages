> Template version: v0.0.1

<p align="center">
  <h1 align="center"> <code>path_provider</code> </h1>
</p>

This project is based on [path_provider@2.1.2](https://pub.dev/packages/path_provider/versions/2.1.2).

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
      url: git clone https://gitcode.com/ymcel/flutter_packages.git
      path: packages/path_provider/path_provider_ohos

...
```

Execute Command

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 Usage

For use cases [ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/path_provider/path_provider_ohos/example/lib/main.dart)

## 2. Constraints

### 2.1 Compatibility

This document is verified based on the following versions:

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;


## 3. API

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

| Name                | Description                                                                                                             | Type       | ohos Support |
|---------------------|-------------------------------------------------------------------------------------------------------|-------------|-------------------|
| getTemporaryPath            |   This is to obtain the path of the unbacked temporary directory on the device, which is suitable for storing the cache of downloaded files.                                                                          | function | yes               |
| getApplicationSupportPath   |  This is the method to obtain the directory path of the application support files. The path of the directory where the application may place the application support files will be automatically created if the directory does not exist.                                                             | function | yes               |
| getApplicationDocumentsPath | This is the method to obtain the file path of the application program. The application program can place user-generated data or data that cannot be recreated by the application program in it.                                                                         | function | yes               |
| getApplicationCachePath     | This is the method to obtain the cache path of the application. The application may place a path specific to the cache file directory of the application. If the directory does not exist, it will be automatically created.                                                                          | function       | yes              |
| getExternalStoragePath      | This is the method to obtain the top-level storage path of the application, where the application can access the directory path of the top-level storage.| function       | yes               |
| getExternalStoragePaths     |  This is the method to obtain the top-level storage path of the application. The application-specific data can be stored in the paths of external directories, and these paths are usually located on external storage, such as separate partitions or SD cards. A mobile phone may have multiple available storage directories. | function       | yes               |
| getExternalStoragePaths  parameters  arg_directory     |  The parameters of the functigetExternalStoragePathson   |   StorageDirectory   |    yes    |

## 4. Known Issues

## 5. Others

## 6. License

This project is licensed under [TBSD-3-Clause](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/path_provider/path_provider_ohos/LICENSE)
