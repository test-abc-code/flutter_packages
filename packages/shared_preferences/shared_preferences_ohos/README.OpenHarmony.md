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

1. Flutter: 3.35.7; SDK: 5.0.0(12); IDE: DevEco Studio: 5.1.0.828; ROM: 5.1.0.130 SP8;
2. Flutter: 3.41.4-ohos-1.0.0; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.1.268; ROM: 6.1.0.117 SP36;

### Permission requirements

None.

## Usage example

### Basic read/write (via `shared_preferences` API)

```dart
import 'package:shared_preferences/shared_preferences.dart';

Future<void> basicUsage() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  await prefs.setInt('counter', 1);
  await prefs.setString('user_name', 'openharmony');
  await prefs.setBool('is_first_launch', false);
  await prefs.setStringList('tags', <String>['a', 'b']);

  final int? counter = prefs.getInt('counter');
  final String? userName = prefs.getString('user_name');
  final bool? isFirstLaunch = prefs.getBool('is_first_launch');
  final List<String>? tags = prefs.getStringList('tags');

  print('counter=$counter, userName=$userName, isFirstLaunch=$isFirstLaunch, tags=$tags');
}
```

### Async API and backend options (OpenHarmony-specific)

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

- `SharedPreferencesOhos`: OpenHarmony implementation of `SharedPreferencesStorePlatform`.
- `SharedPreferencesAsyncOhos`: OpenHarmony implementation of `SharedPreferencesAsyncPlatform`.
- Default prefix: `SharedPreferencesOhos` uses `flutter.` as the default prefix for read/clear operations.
- Filtering: Supports `prefix` and `allowList` filters in `getAll*`, `clear*`, `getPreferences`, and `clear`.
- Backend switch: `SharedPreferencesAsyncOhosOptions.backend` supports both `DataStore` and `SharedPreferences`.

## API Reference

### API

> [!TIP] If the value in the "ohos Support" column is yes, it means the ohos platform supports this property; no means it is not supported. The usage is cross-platform consistent, and the behavior aligns with IOS or Android.

#### SharedPreferencesOhos

| Name             | Type  | Parameter Type            | Return Value      | OHOS Platform Support | Description          |
| --- | --- | --- | --- | --- | --- |
| `registerWith` | Method | - | `void` | yes | Registers the OpenHarmony platform implementation. |
| `remove` | Method | `String key` | `Future<bool>` | yes | Removes the specified key. |
| `setValue` | Method | `String valueType, String key, Object value` | `Future<bool>` | yes | Writes `String/int/double/bool/List<String>` values. |
| `clear` | Method | - | `Future<bool>` | yes | Clears data under the default `flutter.` prefix. |
| `clearWithPrefix` | Method | `String prefix` | `Future<bool>` | yes | Clears data by prefix. |
| `clearWithParameters` | Method | `ClearParameters parameters` | `Future<bool>` | yes | Clears data by filter parameters. |
| `getAll` | Method | - | `Future<Map<String, Object>>` | yes | Reads data under the default prefix. |
| `getAllWithPrefix` | Method | `String prefix` | `Future<Map<String, Object>>` | yes | Reads data by prefix. |
| `getAllWithParameters` | Method | `GetAllParameters parameters` | `Future<Map<String, Object>>` | yes | Reads data by filter parameters. |

#### SharedPreferencesAsyncOhos

| Name             | Type  | Parameter Type            | Return Value      | OHOS Platform Support | Description          |
| --- | --- | --- | --- | --- | --- |
| `registerWith` | Method | - | `void` | yes | Registers the async platform implementation. |
| `getKeys` | Method | `GetPreferencesParameters parameters, SharedPreferencesOptions options` | `Future<Set<String>>` | yes | Gets the key set. |
| `setString` | Method | `String key, String value, SharedPreferencesOptions options` | `Future<void>` | yes | Writes a string value. |
| `setInt` | Method | `String key, int value, SharedPreferencesOptions options` | `Future<void>` | yes | Writes an integer value. |
| `setDouble` | Method | `String key, double value, SharedPreferencesOptions options` | `Future<void>` | yes | Writes a double value. |
| `setBool` | Method | `String key, bool value, SharedPreferencesOptions options` | `Future<void>` | yes | Writes a boolean value. |
| `setStringList` | Method | `String key, List<String> value, SharedPreferencesOptions options` | `Future<void>` | yes | Writes a string list. |
| `getString/getInt/getDouble/getBool/getStringList` | Method | `String key, SharedPreferencesOptions options` | `Future<T?>` | yes | Reads values of corresponding types. |
| `clear` | Method | `ClearPreferencesParameters parameters, SharedPreferencesOptions options` | `Future<void>` | yes | Clears data by filter parameters. |
| `getPreferences` | Method | `GetPreferencesParameters parameters, SharedPreferencesOptions options` | `Future<Map<String, Object>>` | yes | Reads data in batch. |

#### OpenHarmony-specific options

| Name             | Type  | Parameter Type            | Return Value      | OHOS Platform Support | Description          |
| --- | --- | --- | --- | --- | --- |
| `SharedPreferencesOhosBackendLibrary.DataStore` | Enum Value | - | `enum` | yes | Selects the DataStore backend. |
| `SharedPreferencesOhosBackendLibrary.SharedPreferences` | Enum Value | - | `enum` | yes | Selects the SharedPreferences backend. |
| `SharedPreferencesAsyncOhosOptions.backend` | Property | `SharedPreferencesOhosBackendLibrary` | `SharedPreferencesOhosBackendLibrary` | yes | Chooses backend for async calls. |
| `SharedPreferencesAsyncOhosOptions.originalSharedPreferencesOptions` | Property | `OhosSharedPreferencesStoreOptions?` | `OhosSharedPreferencesStoreOptions?` | yes | Configures legacy SharedPreferences backend parameters. |
| `OhosSharedPreferencesStoreOptions.fileName` | Property | `String?` | `String?` | yes | Specifies the storage file name for SharedPreferences. |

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
