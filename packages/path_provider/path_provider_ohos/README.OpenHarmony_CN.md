> 模板版本: v0.0.1

<p align="center">
  <h1 align="center"> <code>path_provider</code> </h1>
</p>

本项目基于 [path_provider@2.1.2](https://pub.dev/packages/path_provider/versions/2.1.2) 开发。

## 1. 安装与使用

### 1.1 安装方式

进入到工程目录并在 pubspec.yaml 中添加以下依赖：

<!-- tabs:start -->

#### pubspec.yaml

```yaml
...

dependencies:
  path_provider_ohos:
    git: 
      url: git clone https://gitcode.com/ymcel/flutter_packages.git
      path: packages/path_provider/path_provider_ohos

...
```

执行命令

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 使用案例

使用案例详见 [ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/path_provider/path_provider_ohos/example/lib/main.dart)

## 2. 约束与限制

### 2.1 兼容性

在以下版本中已测试通过

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

## 3. API

> [!TIP] "Platform"列表示该属性在原三方库上支持的平台。

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

| Name                | Description                                                                                                             | Type       | ohos Support |
|---------------------|-------------------------------------------------------------------------------------------------------|-------------|-------------------|
| getTemporaryPath            |   这是获取设备上未备份的临时目录路径，适合存放下载文件的缓存                                                                          | function | yes               |
| getApplicationSupportPath   |  这是获取应用程序支持文件目录路径的方法，应用程序可能放置应用程序支持文件的目录的路径，如果该目录不存在，则自动创建。                                                             | function | yes               |
| getApplicationDocumentsPath | 这是获取应用程序文件路径的方法，应用程序可以在其中放置用户生成的数据，或者不能由应用程序重新创建的数据。                                                                         | function | yes               |
| getApplicationCachePath     | 这是获取应用程序缓存路径的方法，应用程序可能放置特定于应用程序的缓存文件目录的路径，如果该目录不存在，则自动创建。                                                                          | function       | yes              |
| getExternalStoragePath      | 这是获取应用程序顶级存储路径的方法，应用程序可以在其中访问顶级存储的目录路径。| function       | yes               |
| getExternalStoragePaths     |  这是获取应用程序顶级存储路径的方法，应用程序特定的数据可以存储在外部目录的路径，这些路径通常位于外部存储上，如单独的分区或SD卡。手机可能有多个可用的存储目录。 | function       | yes               |
| getExternalStoragePaths  parameters  arg_directory     |  getExternalStoragePaths的参数   |   StorageDirectory   |    yes    |
## 4. 遗留问题

## 5. 其他

## 6. 开源协议

本项目基于 [TBSD-3-Clause](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/path_provider/path_provider_ohos/LICENSE) ，请自由地享受和参与开源。
