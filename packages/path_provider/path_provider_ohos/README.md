<p align="center">
  <h1 align="center"> <code>path_provider</code> </h1>
</p>

This project is developed based on [path_provider@2.1.2](https://pub.dev/packages/path_provider/versions/2.1.2).

## Introduction

`path_provider` is used in Flutter to obtain common filesystem paths on a device, such as temporary directories, application documents directories, cache directories, and external-storage-related paths. This implementation integrates with `path_provider` through the federated plugin architecture, providing platform channel capabilities on OpenHarmony consistent with the official plugin.

Applications should depend on the main **`path_provider`** package. When building in an OHOS project with the OHOS Flutter toolchain, this OHOS implementation is resolved and used automatically.

## Installation

Go to the project directory and add the following dependency in `pubspec.yaml`:

```yaml
dependencies:
  path_provider:
    git:
      url: https://gitcode.com/openharmony-tpc/flutter_packages.git
      path: packages/path_provider/path_provider
```

Run:

```bash
flutter pub get
```

> TAG naming rule: upstream-version-ohos-version-betax. For changes between tags, see `OHOSCHANGELOG.md`.

| Flutter framework version | TAG name (example) |
| ------------------------- | ------------------ |
| 3.27.5-ohos-0.0.1 | 2.1.5_ohos_1.0.0 |
| 3.35.8-ohos-0.0.3 | 2.1.5_ohos_1.0.0 |
| 3.41.4-ohos-1.0.0-6 | 2.1.5_ohos_1.0.0 |

## Constraints and Limitations

### Compatibility

Tested and verified with the following versions:

1. Flutter: 3.27.5-ohos-0.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.1.0.828; ROM: 5.1.0.130 SP8;
2. Flutter: 3.35.8-ohos-0.0.3; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;
3. Flutter: 3.41.4-ohos-1.0.0-6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

### Permission Requirements

Some permissions are `system_basic`, while the default app level is `normal` and can only use `normal` permissions. This may cause installation error **9568289** when installing a HAP package. Refer to the [document](https://developer.huawei.com/consumer/en/doc/harmonyos-guides-V5/bm-tool-V5#EN_TOPIC_0000001884757326__%E5%AE%89%E8%A3%85hap%E6%97%B6%E6%8F%90%E7%A4%BAcode9568289-error-install-failed-due-to-grant-request-permissions-failed) and change the app level to `system_basic`.

Open `entry/src/main/module.json5` and add:

```yaml
"requestPermissions": [
  {
   "name": "ohos.permission.INTERNET",
    "reason": "$string:network_reason",
    "usedScene": {
      "abilities": [
        "EntryAbility"
      ],
      "when":"inuse"
    }
  },
]
```

Open `entry/src/main/resources/base/element/string.json` and add:

```
...
{
  "string": [
    {
      "name": "network_reason",
      "value": "Use network"
    },
  ]
}
```

## Usage Example

The example in this repository, [`example/lib/main.dart`](./example/lib/main.dart), follows the same implementation approach as shown below: both depend on `path_provider_platform_interface`, use `PathProviderPlatform.instance` to call `getTemporaryPath()`, `getApplicationDocumentsPath()`, and so on; and on the UI side, requests are triggered in button `onPressed` callbacks and results/errors are displayed through `FutureBuilder`. The snippet here is a simplified example. For a complete runnable version, refer to `example/lib/main.dart`.

```dart
import 'package:flutter/material.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

Future<void> logPathsFromExample() async {
  final PathProviderPlatform provider = PathProviderPlatform.instance;

  final temp = await provider.getTemporaryPath();
  debugPrint('Temporary: $temp');

  final docs = await provider.getApplicationDocumentsPath();
  debugPrint('Documents: $docs');

  final support = await provider.getApplicationSupportPath();
  debugPrint('Support: $support');

  final cache = await provider.getApplicationCachePath();
  debugPrint('Cache: $cache');
}
```

## Usage Notes

1. Add `path_provider` in `pubspec.yaml` (configure Git source and `ref` as described above). The example project resolves `path_provider_platform_interface` as a transitive dependency.
2. Run `flutter pub get`, then build on OHOS with `flutter build hap` or the IDE-integrated workflow.
3. For path queries, follow the example approach: use `PathProviderPlatform.instance` and methods such as `getTemporaryPath()`, trigger requests from UI buttons, and present results with `FutureBuilder`. The snippet in this document is simplified; for a complete runnable implementation, use `example/lib/main.dart`.

## API Reference

### API

The following table lists support status in this OHOS implementation for path capabilities related to the `path_provider` platform interface. At the application layer, continue using functions exported by the main `path_provider` package.

| Name                | Return value                        | Description               | Type       | OHOS support |
|---------------------|-------------------------------------------------------------------------------------------------------|------|-------|-------------------|
| getTemporaryPath()   |   Future<String?>             | Gets a non-backed-up temporary directory path on the device, suitable for cached downloaded files.     | function | yes               |
| getApplicationSupportPath()   |    Future<String?>     | Gets the application support files directory path. If the directory does not exist, it is created automatically.         | function | yes               |
| getApplicationDocumentsPath() |     Future<String?>  | Gets the application documents directory path for user-generated or otherwise non-recreatable data.       | function | yes               |
| getApplicationCachePath()   | Future<String?>       | Gets the application cache directory path. If the directory does not exist, it is created automatically.      | function       | yes              |
| getExternalCachePaths()     | Future<List<String?>> | Gets external directory paths where app cache data can be stored (for example on separate partitions or SD cards). A device may have multiple available storage directories.  | function       | yes               |
| getExternalStoragePath()    |   Future<String?>         | Gets the app top-level external storage directory path.     | function       | yes               |
| getExternalStoragePaths([StorageDirectory](#StorageDirectory) arg_directory)   | Future<List<String?>> | Gets top-level external storage directory paths for app-specific data in external directories. These are typically on external storage (for example separate partitions or SD cards), and a device may have multiple available storage directories. | function       | yes               |

### Properties

#### StorageDirectory

| Name              | Description                                                | Type                                        | OHOS support |
| ----------------- | ---------------------------------------------------------- | ------------------------------------------- | ------------ |
|  StorageDirectory.root  | Root storage directory type |  enum | yes   |
|  StorageDirectory.music  | Music directory type |  enum | yes   |
|  StorageDirectory.podcasts  | Podcast/audio directory type |  enum | yes   |
|  StorageDirectory.ringtones  | Ringtone directory type |  enum | yes   |
|  StorageDirectory.alarms  | Alarm sound directory type |  enum | yes   |
|  StorageDirectory.notifications  | Notification directory type |  enum | yes   |
|  StorageDirectory.pictures  | Pictures directory type |  enum | yes   |
|  StorageDirectory.movies  | Movies directory type |  enum | yes   |
|  StorageDirectory.downloads  | Downloads directory type |  enum | yes   |
|  StorageDirectory.dcim  | Photos/videos directory type |  enum | yes   |
|  StorageDirectory.documents  | Documents directory type |  enum | yes   |

## Known Issues

None.

## Others

None.

## Directory Structure

```
|---- path_provider_ohos
|     |---- example                    # Example app (including OHOS project)
|           |---- lib                  # Example Dart code
|           |---- ohos                 # OHOS app project
|     |---- lib                        # Dart core implementation
|           |---- path_provider_ohos.dart   # OHOS PathProvider implementation
|           |---- messages.g.dart           # Pigeon-generated channel messages
|     |---- ohos                       # OHOS HAR module (native plugin)
|           |---- src/main/ets/components/plugin/PathProviderOhosPlugin.ets  # Native plugin implementation
|     |---- test                       # Unit tests
|     |---- CHANGELOG.md               # Version change log
|     |---- LICENSE                    # BSD-3-Clause
|     |---- pubspec.yaml               # Package config and plugin declaration
|     |---- README.OpenHarmony_CN.md   # OpenHarmony Chinese docs
|     |---- README.OpenHarmony.md      # OpenHarmony English docs
```

## Contributing

If you find any issue while using this package, feel free to submit an [Issue](https://gitcode.com/openharmony-tpc/flutter_packages/issues). Pull requests are also welcome: [PR](https://gitcode.com/openharmony-tpc/flutter_packages/pulls).

## License

This project is licensed under [BSD-3-Clause](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/path_provider/path_provider_ohos/LICENSE). Feel free to use it and contribute.

> Template version: v0.0.1
