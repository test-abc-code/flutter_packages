> 模板版本: v0.0.1

<p align="center">
  <h1 align="center"> <code>shared_preferences</code> </h1>
</p>

本项目基于 [shared_preferences@2.2.0](https://pub.dev/packages/shared_preferences/versions/2.2.0) 开发。

## 1. 安装与使用

### 1.1 安装方式

进入到工程目录并在 pubspec.yaml 中添加以下依赖：

<!-- tabs:start -->

#### pubspec.yaml

```yaml
...
dependencies:
  path_provider:
    git:
      url: "https://gitcode.com/openharmony-tpc/flutter_packages.git"
      path: "packages/shared_preferences/shared_preferences"

...
```

执行命令

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 使用案例

使用案例详见 [shared_preferences_ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/tree/master/packages/shared_preferences/shared_preferences_ohos/example)

## 2. 约束与限制

### 2.1 兼容性

在以下版本中已测试通过

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;
2. Flutter: 3.22.1-ohos-1.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

## 3. 属性

> [!TIP] "Platform"列表示该属性在原三方库上支持的平台。

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

#### 存储类型

| Name         | Description    | Type   | Required | Platform | **ohos Support** |
| ------------ | -------------- | ------ | -------- | -------- | ---------------- |
| String       | 存储字符串值   | String | no       | all      | yes              |
| int          | 存储整数值     | int    | no       | all      | yes              |
| double       | 存储浮点数值   | double | no       | all      | yes              |
| bool         | 存储布尔值     | bool   | no       | all      | yes              |
| List<String> | 存储字符串列表 | List   | no       | all      | yes              |



#### 参数

| Name   | Description                                             | Type    | Required | Platform | **ohos Support** |
| ------ | ------------------------------------------------------- | ------- | -------- | -------- | ---------------- |
| key    | 存储值的唯一标识符                                      | String  | yes      | all      | yes              |
| value  | 要存储的值（String、int、double、bool 或 List<String>） | dynamic | yes      | all      | yes              |
| prefix | 所有键的可选前缀，避免命名冲突                          | String  | no       | all      | yes              |

## 4. API

> [!TIP] "Platform"列表示该属性在原三方库上支持的平台。

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

| Name            | Description                 | Type     | Required | Platform | **ohos Support** |
| --------------- | --------------------------- | -------- | -------- | -------- | ---------------- |
| getInstance()   | 返回 SharedPreferences 实例 | function | no       | all      | yes              |
| getString()     | 获取存储的字符串值          | function | no       | all      | yes              |
| getInt()        | 获取存储的整数值            | function | no       | all      | yes              |
| getDouble()     | 获取存储的浮点数值          | function | no       | all      | yes              |
| getBool()       | 获取存储的布尔值            | function | no       | all      | yes              |
| getStringList() | 获取存储的字符串列表        | function | no       | all      | yes              |
| setString()     | 存储字符串值                | function | no       | all      | yes              |
| setInt()        | 存储整数值                  | function | no       | all      | yes              |
| setDouble()     | 存储浮点数值                | function | no       | all      | yes              |
| setBool()       | 存储布尔值                  | function | no       | all      | yes              |
| setStringList() | 存储字符串列表              | function | no       | all      | yes              |
| remove()        | 移除存储的值                | function | no       | all      | yes              |
| clear()         | 移除所有存储的值            | function | no       | all      | yes              |
| getAll()        | 获取所有存储的值            | function | no       | all      | yes              |
| reload()        | 从磁盘重新加载存储的值      | function | no       | all      | yes              |
| containsKey()   | 检查首选项中是否存在某个键  | function | no       | all      | yes              |
| getKeys()       | 返回首选项中的所有键        | function | no       | all      | yes              |

## 5. 遗留问题

## 6. 其他

## 7. 开源协议

本项目基于 [BSD-3-Clause](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/shared_preferences/shared_preferences/LICENSE) ，请自由地享受和参与开源。