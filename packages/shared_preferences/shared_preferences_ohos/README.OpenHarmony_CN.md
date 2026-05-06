<p align="center">
  <h1 align="center"><code>shared_preferences_ohos</code></h1>
</p>

本项目基于 [shared_preferences@2.5.4](https://pub.dev/packages/shared_preferences/versions/2.5.4) 的 OpenHarmony 平台实现开发。

## 简介

`shared_preferences_ohos` 为 `shared_preferences` 提供 OpenHarmony 平台存储实现，支持在设备本地持久化以下基础类型数据：

- `String`
- `int`
- `double`
- `bool`
- `List<String>`

> 注意：该插件用于轻量级键值持久化，不适合存储关键业务数据。

## 下载安装

在业务工程 `pubspec.yaml` 中依赖 OpenHarmony 适配分支：

```yaml
dependencies:
  shared_preferences:
    git:
      url: https://gitcode.com/openharmony-tpc/flutter_packages.git
      path: packages/shared_preferences/shared_preferences
      ref: br_shared_preferences-v2.5.4_ohos
```

然后执行：

```bash
flutter pub get
```
> TAG 命名规则：原库版本-ohos-版本号-betax，不同 TAG 之间的变更详见 OHOSCHANGELOG.md。

版本对应（当前仓库可用配置）：

| Flutter 框架版本 | TAG 名称 | 备注 |
| --- | --- | --- |
| 3.41.4-ohos-1.0.0 | 2.5.4-ohos-1.0.0 | |

## 约束与限制

### 兼容性

在以下版本中已测试通过

1. Flutter: 3.35.7; SDK: 5.0.0(12); IDE: DevEco Studio: 5.1.0.828; ROM: 5.1.0.130 SP8;
2. Flutter: 3.41.4-ohos-1.0.0; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.1.268; ROM: 6.1.0.117 SP36;

### 权限要求

无。

## 使用示例

### 基础读写（通过 `shared_preferences` API）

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

### Async API 与后端选项（OpenHarmony 特性）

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

## 使用说明

- `SharedPreferencesOhos`：`SharedPreferencesStorePlatform` 的 OpenHarmony 实现。
- `SharedPreferencesAsyncOhos`：`SharedPreferencesAsyncPlatform` 的 OpenHarmony 实现。
- 默认前缀：`SharedPreferencesOhos` 读取和清理时默认使用 `flutter.` 前缀。
- 过滤能力：支持 `prefix` 与 `allowList` 组合过滤（`getAll*`、`clear*`、`getPreferences`、`clear` 等）。
- 后端切换：`SharedPreferencesAsyncOhosOptions.backend` 支持 `DataStore` 与 `SharedPreferences`。

## 接口说明

### API

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性，no 则表示不支持。使用方法跨平台一致，效果对标 IOS 或 Android 的效果。

#### SharedPreferencesOhos

| 名称             | 类型  | 参数类型            | 返回值      | OHOS 平台支持 | 描述          |
| --- | --- | --- | --- | --- | --- |
| `registerWith` | 方法 | - | `void` | yes | 注册 OpenHarmony 平台实现。 |
| `remove` | 方法 | `String key` | `Future<bool>` | yes | 删除指定键。 |
| `setValue` | 方法 | `String valueType, String key, Object value` | `Future<bool>` | yes | 写入 `String/int/double/bool/List<String>` 值。 |
| `clear` | 方法 | - | `Future<bool>` | yes | 清理默认前缀 `flutter.` 下的数据。 |
| `clearWithPrefix` | 方法 | `String prefix` | `Future<bool>` | yes | 按前缀清理数据。 |
| `clearWithParameters` | 方法 | `ClearParameters parameters` | `Future<bool>` | yes | 按过滤参数清理数据。 |
| `getAll` | 方法 | - | `Future<Map<String, Object>>` | yes | 读取默认前缀下的数据。 |
| `getAllWithPrefix` | 方法 | `String prefix` | `Future<Map<String, Object>>` | yes | 按前缀读取数据。 |
| `getAllWithParameters` | 方法 | `GetAllParameters parameters` | `Future<Map<String, Object>>` | yes | 按过滤参数读取数据。 |

#### SharedPreferencesAsyncOhos

| 名称             | 类型  | 参数类型            | 返回值      | OHOS 平台支持 | 描述          |
| --- | --- | --- | --- | --- | --- |
| `registerWith` | 方法 | - | `void` | yes | 注册 Async 平台实现。 |
| `getKeys` | 方法 | `GetPreferencesParameters parameters, SharedPreferencesOptions options` | `Future<Set<String>>` | yes | 读取键集合。 |
| `setString` | 方法 | `String key, String value, SharedPreferencesOptions options` | `Future<void>` | yes | 写入字符串值。 |
| `setInt` | 方法 | `String key, int value, SharedPreferencesOptions options` | `Future<void>` | yes | 写入整型值。 |
| `setDouble` | 方法 | `String key, double value, SharedPreferencesOptions options` | `Future<void>` | yes | 写入浮点值。 |
| `setBool` | 方法 | `String key, bool value, SharedPreferencesOptions options` | `Future<void>` | yes | 写入布尔值。 |
| `setStringList` | 方法 | `String key, List<String> value, SharedPreferencesOptions options` | `Future<void>` | yes | 写入字符串列表。 |
| `getString/getInt/getDouble/getBool/getStringList` | 方法 | `String key, SharedPreferencesOptions options` | `Future<T?>` | yes | 读取对应类型值。 |
| `clear` | 方法 | `ClearPreferencesParameters parameters, SharedPreferencesOptions options` | `Future<void>` | yes | 按过滤参数清理数据。 |
| `getPreferences` | 方法 | `GetPreferencesParameters parameters, SharedPreferencesOptions options` | `Future<Map<String, Object>>` | yes | 批量读取数据。 |

#### OpenHarmony 专属选项

| 名称             | 类型  | 参数类型            | 返回值      | OHOS 平台支持 | 描述          |
| --- | --- | --- | --- | --- | --- |
| `SharedPreferencesOhosBackendLibrary.DataStore` | 枚举值 | - | `enum` | yes | 指定使用 DataStore 后端。 |
| `SharedPreferencesOhosBackendLibrary.SharedPreferences` | 枚举值 | - | `enum` | yes | 指定使用 SharedPreferences 后端。 |
| `SharedPreferencesAsyncOhosOptions.backend` | 属性 | `SharedPreferencesOhosBackendLibrary` | `SharedPreferencesOhosBackendLibrary` | yes | 选择 Async 调用后端。 |
| `SharedPreferencesAsyncOhosOptions.originalSharedPreferencesOptions` | 属性 | `OhosSharedPreferencesStoreOptions?` | `OhosSharedPreferencesStoreOptions?` | yes | 配置旧 SharedPreferences 后端参数。 |
| `OhosSharedPreferencesStoreOptions.fileName` | 属性 | `String?` | `String?` | yes | 指定 SharedPreferences 存储文件名。 |

## 目录结构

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

## 贡献代码

欢迎提交 Issue 与 Pull Request：

- Issue: <https://gitcode.com/openharmony-tpc/flutter_packages/issues>
- Repository: <https://gitcode.com/openharmony-tpc/flutter_packages/tree/master/packages/shared_preferences/shared_preferences_ohos>

## 开源协议

本项目采用 [BSD-3-Clause](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/shared_preferences/LICENSE)。
