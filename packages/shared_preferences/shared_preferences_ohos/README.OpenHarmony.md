<p align="center">
  <h1 align="center"><code>shared_preferences_ohos</code></h1>
</p>

This project is developed as the OpenHarmony platform implementation based on [shared_preferences@2.5.4](https://pub.dev/packages/shared_preferences/versions/2.5.4).

## Introduction

`shared_preferences_ohos` provides OpenHarmony storage support for `shared_preferences`, and persists the following primitive value types locally:

- `String`
- `int`
- `double`
- `bool`
- `List<String>`

> Note: This plugin is designed for lightweight key-value persistence, not for critical business data.

## Installation

Go to your project directory and add the following dependency in `pubspec.yaml`:

```yaml
dependencies:
  shared_preferences:
    git:
      url: https://gitcode.com/openharmony-tpc/flutter_packages.git
      path: packages/shared_preferences/shared_preferences
      ref: br_shared_preferences-v2.5.4_ohos
```

Run:

```bash
flutter pub get
```

> TAG naming rule: original library version-ohos-version number-betax. For changes between different TAGs, see OHOSCHANGELOG.md.

Version mapping (available configurations in the current repository):

| Flutter framework version | TAG name | Remark |
| --- | --- | --- |
| 3.35.8-ohos-0.0.3 | 2.5.4-ohos-1.0.0 | |
| 3.41.4-ohos-1.0.0 | 2.5.4-ohos-1.0.0 | |

## Constraints

### Compatibility

Tested with the following versions:

1. Flutter: 3.35.8-ohos-0.0.3; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.1.268; ROM: 6.1.0.117 SP36;
2. Flutter: 3.41.4-ohos-1.0.0; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.1.268; ROM: 6.1.0.117 SP36;

### Permission Requirements

None.

## Usage example

### Async API and backend options (OpenHarmony supported)

```dart
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_ohos/shared_preferences_ohos.dart';

Future<void> asyncUsage() async {
  final SharedPreferencesAsync prefs = SharedPreferencesAsync();
  const SharedPreferencesAsyncOhosOptions options =
      SharedPreferencesAsyncOhosOptions(
    backend: SharedPreferencesOhosBackendLibrary.SharedPreferences,
    originalSharedPreferencesOptions: OhosSharedPreferencesStoreOptions(
      fileName: 'the_name_of_a_file',
    ),
  );

  await prefs.setString('action', 'Start', options: options);
  final String? action = await prefs.getString('action', options: options);
  print('action=$action');
}
```

## Usage Notes

- `SharedPreferencesAsyncOhos`: OpenHarmony implementation of `SharedPreferencesAsyncPlatform`.
- Filtering capability: Supports combined filtering with `prefix` and `allowList` (`getPreferences`, `clear`, `getKeys`, etc.).
- Backend switching: `SharedPreferencesAsyncOhosOptions.backend` supports `DataStore` and `SharedPreferences`.

## API Description

### API

> [!TIP] In the "ohos Support" column, `yes` means this item is supported on the ohos platform, and `no` means it is not supported. The usage is cross-platform consistent, and the behavior aligns with iOS or Android.

#### SharedPreferencesAsyncOhos

| Name | Type | Parameter Type | Return Value | OHOS Platform Support | Description |
| --- | --- | --- | --- | --- | --- |
| `registerWith` | Method | - | `void` | yes | Registers the Async platform implementation. |
| `getKeys` | Method | `GetPreferencesParameters parameters, SharedPreferencesOptions options` | `Future<Set<String>>` | yes | Reads the key set. |
| `setString` | Method | `String key, String value, SharedPreferencesOptions options` | `Future<void>` | yes | Writes a string value. |
| `setInt` | Method | `String key, int value, SharedPreferencesOptions options` | `Future<void>` | yes | Writes an integer value. |
| `setDouble` | Method | `String key, double value, SharedPreferencesOptions options` | `Future<void>` | yes | Writes a double value. |
| `setBool` | Method | `String key, bool value, SharedPreferencesOptions options` | `Future<void>` | yes | Writes a boolean value. |
| `setStringList` | Method | `String key, List<String> value, SharedPreferencesOptions options` | `Future<void>` | yes | Writes a string list value. |
| `getString/getInt/getDouble/getBool/getStringList` | Method | `String key, SharedPreferencesOptions options` | `Future<T?>` | yes | Reads the corresponding typed value. |
| `clear` | Method | `ClearPreferencesParameters parameters, SharedPreferencesOptions options` | `Future<void>` | yes | Clears data by filter parameters. |
| `getPreferences` | Method | `GetPreferencesParameters parameters, SharedPreferencesOptions options` | `Future<Map<String, Object>>` | yes | Reads data in batch. |

#### OpenHarmony-specific options

| Name | Type | Parameter Type | Return Value | OHOS Platform Support | Description |
| --- | --- | --- | --- | --- | --- |
| `SharedPreferencesOhosBackendLibrary.DataStore` | Enum Value | - | `enum` | yes | Specifies using the DataStore backend. |
| `SharedPreferencesOhosBackendLibrary.SharedPreferences` | Enum Value | - | `enum` | yes | Specifies using the SharedPreferences backend. |
| `SharedPreferencesAsyncOhosOptions.backend` | Property | `SharedPreferencesOhosBackendLibrary` | `SharedPreferencesOhosBackendLibrary` | yes | Selects the backend for Async calls. |
| `SharedPreferencesAsyncOhosOptions.originalSharedPreferencesOptions` | Property | `OhosSharedPreferencesStoreOptions?` | `OhosSharedPreferencesStoreOptions?` | yes | Configures parameters for the legacy SharedPreferences backend. |
| `OhosSharedPreferencesStoreOptions.fileName` | Property | `String?` | `String?` | yes | Specifies the SharedPreferences storage file name. |

## Directory structure

```text
shared_preferences_ohos/
├─ lib/
│  ├─ shared_preferences_ohos.dart
│  └─ src/
│     ├─ shared_preferences_ohos.dart
│     └─ shared_preferences_async_ohos.dart
├─ ohos/
├─ example/
├─ test/
└─ pubspec.yaml
```

## Contributing

If you encounter any issues during use, you can submit an [Issue](https://gitcode.com/openharmony-tpc/flutter_packages/issues). You are also very welcome to contribute through [PR](https://gitcode.com/openharmony-tpc/flutter_packages/pulls).

## License

This project is licensed under [BSD-3-Clause](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/shared_preferences/LICENSE). Feel free to use it and participate in open-source collaboration.
