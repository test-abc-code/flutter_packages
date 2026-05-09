<p align="center">
  <h1 align="center"> <code>shared_preferences</code> </h1>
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

进入到工程目录并在 pubspec.yaml 中添加以下依赖：

```yaml
dependencies:
  shared_preferences:
    git:
      url: "https://gitcode.com/openharmony-tpc/flutter_packages.git"
      path: "packages/shared_preferences/shared_preferences"
      ref: "br_shared_preferences-v2.5.4_ohos"
```

执行命令

```bash
flutter pub get
```
> TAG 命名规则：原库版本-ohos-版本号-betax，不同 TAG 之间的变更详见 OHOSCHANGELOG.md。

版本对应（当前仓库可用配置）：

| Flutter 框架版本 | TAG 名称 | 备注 |
| --- | --- | --- |
| 3.35.8-ohos-0.0.3 | 2.5.4-ohos-1.0.0 | |
| 3.41.4-ohos-1.0.0 | 2.5.4-ohos-1.0.0 | |

## 约束与限制

### 兼容性

在以下版本中已测试通过

1. Flutter: 3.35.8-ohos-0.0.3; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.1.268; ROM: 6.1.0.117 SP36;
2. Flutter: 3.41.4-ohos-1.0.0; SDK: 5.0.0(12); IDE: DevEco Studio: 6.1.1.268; ROM: 6.1.0.117 SP36;

### 权限要求

无。

## 使用示例

### Async API 与后端选项（OpenHarmony 已支持）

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

- `SharedPreferencesAsyncOhos`：`SharedPreferencesAsyncPlatform` 的 OpenHarmony 实现。
- 过滤能力：支持 `prefix` 与 `allowList` 组合过滤（`getPreferences`、`clear`、`getKeys` 等）。
- 后端切换：`SharedPreferencesAsyncOhosOptions.backend` 支持 `DataStore` 与 `SharedPreferences`。

## 接口说明

### API

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性，no 则表示不支持。使用方法跨平台一致，效果对标 IOS 或 Android 的效果。

#### SharedPreferences

| 名称 | 类型 | 参数类型 | 返回值 | OHOS 平台支持 | 描述 |
| --- | --- | --- | --- | --- | --- |
| `getInstance()` | function | `-` | `Future<SharedPreferences>` | yes | 返回 SharedPreferences 实例 |
| `getString()` | function | `String key` | `String` | yes | 获取已存储字符串 |
| `getInt()` | function | `String key` | `Int` | yes | 获取已存储整型值 |
| `getDouble()` | function | `String key` | `Double` | yes | 获取已存储浮点值 |
| `getBool()` | function | `String key` | `Bool` | yes | 获取已存储布尔值 |
| `getStringList()` | function | `String key` | `StringList` | yes | 获取已存储字符串列表 |
| `setString()` | function | `String key, String value` | `Future<bool>` | yes | 存储字符串 |
| `setInt()` | function | `String key, int value` | `Future<bool>` | yes | 存储整型值 |
| `setDouble()` | function | `String key, double value` | `Future<bool>` | yes | 存储浮点值 |
| `setBool()` | function | `String key, bool value` | `Future<bool>` | yes | 存储布尔值 |
| `setStringList()` | function | `String key, List<String> value` | `Future<bool>` | yes | 存储字符串列表 |
| `remove()` | function | `String key` | `Future<bool>` | yes | 删除指定键值 |
| `clear()` | function | `-` | `Future<bool>` | yes | 删除全部键值 |
| `reload()` | function | `-` | `Future<bool>` | yes | 从磁盘重新加载 |
| `containsKey()` | function | `String key` | `bool` | yes | 检查键是否存在 |
| `getKeys()` | function | `-` | `Set<String>` | yes | 返回全部键集合 |

#### 存储类型

| Name         | Description    | Type   | **ohos Support** |
| ------------ | -------------- | ------ | ---------------- |
| String       | 存储字符串值   | String | yes              |
| int          | 存储整数值     | int    | yes              |
| double       | 存储浮点数值   | double | yes              |
| bool         | 存储布尔值     | bool   | yes              |
| List<String> | 存储字符串列表 | List   | yes              |



#### 参数

| Name   | Description                                             | Type    | **ohos Support** |
| ------ | ------------------------------------------------------- | ------- | ---------------- |
| key    | 存储值的唯一标识符                                      | String  | yes              |
| value  | 要存储的值（String、int、double、bool 或 List<String>） | dynamic | yes              |
| prefix | 所有键的可选前缀，避免命名冲突                          | String  | yes              |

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

使用过程中发现任何问题都可以提 [Issue](https://gitcode.com/openharmony-tpc/flutter_packages/issues) ，当然，也非常欢迎发 [PR](https://gitcode.com/openharmony-tpc/flutter_packages/pulls) 共建。

## 开源协议

本项目基于 [BSD-3-Clause](https://gitcode.com/openharmony-tpc/flutter_packages/blob/br_shared_preferences-v2.5.4_ohos/packages/shared_preferences/shared_preferences/LICENSE)，请自由地享受和参与开源。

> 模板版本: v0.0.1