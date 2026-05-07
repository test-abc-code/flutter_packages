<p align="center">
  <h1 align="center"><code>shared_preferences_ohos</code></h1>
</p>

This project provides the OpenHarmony platform implementation based on [shared_preferences@2.5.4](https://pub.dev/packages/shared_preferences/versions/2.5.4).

## Introduction

`shared_preferences_ohos` provides OpenHarmony storage support for `shared_preferences`, and persists the following primitive value types locally:

- `String`
- `int`
- `double`
- `bool`
- `List<String>`

> Note: This plugin is designed for lightweight key-value persistence, not for critical business data.

## Installation

Add the OpenHarmony-adapted branch dependency in your app `pubspec.yaml`:

```yaml
dependencies:
  shared_preferences:
    git:
      url: https://gitcode.com/openharmony-tpc/flutter_packages.git
      path: packages/shared_preferences/shared_preferences
      ref: br_shared_preferences-v2.5.4_ohos
```

Then run:

```bash
flutter pub get
```

> TAG naming rule: original-version-ohos-version-betax. For changes between TAGs, see OHOSCHANGELOG.md.

Version mapping (currently available in this repository):

| Flutter framework version | TAG name | Remark |
| --- | --- | --- |
| 3.41.4-ohos-1.0.0 | 2.5.4-ohos-1.0.0 | |

## Constraints

### Compatibility

Tested with the following versions:

1. Flutter: 3.41.4-ohos-1.0.0; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.1.268; ROM: 6.1.0.117 SP36;

### Permission requirements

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

## Notes

- `SharedPreferencesAsyncOhos`: OpenHarmony implementation of `SharedPreferencesAsyncPlatform`.
- Filtering: Supports combined `prefix` and `allowList` filters in `getPreferences`, `clear`, and `getKeys`.
- Backend switch: `SharedPreferencesAsyncOhosOptions.backend` supports both `DataStore` and `SharedPreferences`.

## API Reference

### API

> [!TIP] If the value in the "ohos Support" column is yes, it means the ohos platform supports this property; no means it is not supported. The usage is cross-platform consistent, and the behavior aligns with iOS or Android.

#### SharedPreferencesAsyncOhos

| Name | **return value** | Description | Type | **ohos Support** |
| --- | --- | --- | --- | --- |
| registerWith() | void | Registers the async platform implementation. | function | yes |
| getKeys() | Future<Set<String>> | Gets the key set. | function | yes |
| setString() | Future<void> | Stores the string value. | function | yes |
| setInt() | Future<void> | Stores the integer value. | function | yes |
| setDouble() | Future<void> | Stores the double value. | function | yes |
| setBool() | Future<void> | Stores the boolean value. | function | yes |
| setStringList() | Future<void> | Stores the string list value. | function | yes |
| getString()/getInt()/getDouble()/getBool()/getStringList() | Future<T?> | Reads values of the corresponding types. | function | yes |
| clear() | Future<void> | Clears data by filter parameters. | function | yes |
| getPreferences() | Future<Map<String, Object>> | Reads data in batch. | function | yes |

#### OpenHarmony-specific options

| Name | **return value** | Description | Type | **ohos Support** |
| --- | --- | --- | --- | --- |
| SharedPreferencesOhosBackendLibrary.DataStore | enum | Selects the DataStore backend. | enum | yes |
| SharedPreferencesOhosBackendLibrary.SharedPreferences | enum | Selects the SharedPreferences backend. | enum | yes |
| SharedPreferencesAsyncOhosOptions.backend | SharedPreferencesOhosBackendLibrary | Chooses backend for async calls. | property | yes |
| SharedPreferencesAsyncOhosOptions.originalSharedPreferencesOptions | OhosSharedPreferencesStoreOptions? | Configures legacy SharedPreferences backend parameters. | property | yes |
| OhosSharedPreferencesStoreOptions.fileName | String? | Specifies the storage file name for SharedPreferences. | property | yes |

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

Issues and pull requests are welcome:

- Issue: <https://gitcode.com/openharmony-tpc/flutter_packages/issues>
- Repository: <https://gitcode.com/openharmony-tpc/flutter_packages/tree/master/packages/shared_preferences/shared_preferences_ohos>

## License

This project is licensed under [BSD-3-Clause](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/shared_preferences/LICENSE).
