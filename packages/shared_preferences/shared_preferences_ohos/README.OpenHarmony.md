> Template version:  v0.0.1

<p align="center">
  <h1 align="center"> <code>shared_preferences</code> </h1>
</p>

This project is based on  [shared_preferences@2.2.0](https://pub.dev/packages/shared_preferences/versions/2.2.0) .

## 1. Installation and Usage

### 1.1 Installation

Go to the project directory and add the following dependencies in pubspec.yaml：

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

Execute Command

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 Usage

For use cases [shared_preferences_ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/tree/master/packages/shared_preferences/shared_preferences_ohos/example)

## 2. Constraints

### 2.1 Compatibility

This document is verified based on the following versions:

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;
2. Flutter: 3.22.1-ohos-1.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

## 3. Properties

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

#### Storage type

| Name         | Description                 | Type   | Required | Platform | **ohos Support** |
| ------------ | --------------------------- | ------ | -------- | -------- | ---------------- |
| String       | Store string values         | String | no       | all      | yes              |
| int          | Store integer values        | int    | no       | all      | yes              |
| double       | Store floating-point values | double | no       | all      | yes              |
| bool         | Store boolean values        | bool   | no       | all      | yes              |
| List<String> | Store string lists          | List   | no       | all      | yes              |

### Parameters

| Name   | Description                                                  | Type    | Required | Platform | **ohos Support** |
| ------ | ------------------------------------------------------------ | ------- | -------- | -------- | ---------------- |
| key    | The unique identifier for storing values                     | String  | yes      | all      | yes              |
| value  | The value to be stored (String, int, double, bool, or List<String>) | dynamic | yes      | all      | yes              |
| prefix | An optional prefix for all keys to avoid naming conflicts    | String  | no       | all      | yes              |

## 4. API

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

| Name            | Description                          | Type     | Required | Platform | **ohos Support** |
| --------------- | ------------------------------------ | -------- | -------- | -------- | ---------------- |
| getInstance()   | Return a SharedPreferences instance  | function | no       | all      | yes              |
| getString()     | Get the stored string value          | function | no       | all      | yes              |
| getInt()        | Get the stored integer value         | function | no       | all      | yes              |
| getDouble()     | Get the stored floating-point value  | function | no       | all      | yes              |
| getBool()       | Get the stored boolean value         | function | no       | all      | yes              |
| getStringList() | Get the stored string list           | function | no       | all      | yes              |
| setString()     | Store a string value                 | function | no       | all      | yes              |
| setInt()        | Store an integer value               | function | no       | all      | yes              |
| setDouble()     | Store a floating-point value         | function | no       | all      | yes              |
| setBool()       | Store a boolean value                | function | no       | all      | yes              |
| setStringList() | Store a string list                  | function | no       | all      | yes              |
| remove()        | Remove the stored value              | function | no       | all      | yes              |
| clear()         | Remove all stored values             | function | no       | all      | yes              |
| getAll()        | Get all stored values                | function | no       | all      | yes              |
| reload()        | Reload stored values from disk       | function | no       | all      | yes              |
| containsKey()   | Check if a key exists in preferences | function | no       | all      | yes              |
| getKeys()       | Return all keys in preferences       | function | no       | all      | yes              |

## 5. Known Issues

## 6. Others

## 7. 开源协议

This project is licensed under [BSD-3-Clause](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/shared_preferences/shared_preferences/LICENSE).