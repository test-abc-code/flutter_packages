<p align="center">
  <h1 align="center"> <code>test</code> </h1>
</p>


本项目基于 [test@1.26.3](https://pub.dev/packages/test/versions/1.26.3) 开发。

## 1. 安装与使用

### 1.1 安装方式

在现有HarmonyOS项目中添加Dart模块：

<!-- tabs:start -->

#### 目录结构

```yaml
test/
├── entry/           # HarmonyOS 主模块（保留）
├── dart/            # Dart 项目目录
│   ├── lib/
│   │   └── calculator.dart # 业务功能
│   ├── test/
│   │   └── calculator_test.dart # 测试用例
│   └── pubspec.yaml     # Dart 项目配置
└── package.json    # HarmonyOS 项目配置
```

初始化Dart项目

```bash
cd dart
dart create --template console .
```

配置pubspec.yaml

```bash
name: test_module
description: A Dart module for HarmonyOS
version: 1.0.0

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  http: ^1.2.0
  json_annotation: ^4.8.0 # 项目依赖

dev_dependencies:
  test: ^1.26.3      # 添加test包
  build_runner: ^2.4.0


executables:
  test: test  # 允许在HarmonyOS环境中运行测试
```

安装依赖

```bash
cd dart
dart pub get
```

配置DevEco Studio

```bash
根据DevEco Studio版本，安装dart插件
https://plugins.jetbrains.com/plugin/6351-dart/versions#tabs
```

<!-- tabs:end -->

### 1.2 使用案例

在DevEco Studio中打开项目，运行测试用例。

```bash
cd dart
dart test # 运行所有测试用例
dart test test/calculator_test.dart # 运行特定测试文件
```

## 2. 约束与限制

### 2.1 兼容性

无

## 3. 遗留问题

无

## 4. 其他

## 5. 开源协议

本项目基于 [MIT开源协议](https://gitcode.com/lixingyang-li/flutter_packages/tree/master/packages/test/master/LICENSE) ，请自由地享受和参与开源。

> 模板版本: v0.0.1
