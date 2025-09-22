<p align="center">
  <h1 align="center"> <code>test</code> </h1>
</p>


This project is based on [test@1.26.3](https://pub.dev/packages/test/versions/1.26.3).

## 1. Installation and Usage

### 1.1 Installation

Add Dart module to the existing HarmonyOS project:

<!-- tabs:start -->

#### Directory Structure

```yaml
test/
├── entry/           # HarmonyOS main module (reserved)
├── dart/            # Dart Project Catalog
│   ├── lib/
│   │   └── calculator.dart # Business logic
│   ├── test/
│   │   └── calculator_test.dart # Test cases
│   └── pubspec.yaml     # Dart Project Configuration
└── package.json    # HarmonyOS Project Configuration
```

Initialize Dart project

```bash
cd dart
dart create --template console .
```

Configure pubspec.yaml

```bash
name: test_module
description: A Dart module for HarmonyOS
version: 1.0.0

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  http: ^1.2.0
  json_annotation: ^4.8.0 # Project dependencies

dev_dependencies:
  test: ^1.26.3      # Add test package
  build_runner: ^2.4.0


executables:
  test: test  # Allow testing to run in HarmonyOS environment
```

Install dependencies

```bash
cd dart
dart pub get
```

Configure DevEco Studio

```bash
According to the DevEco Studio version, install the dart plugin
https://plugins.jetbrains.com/plugin/6351-dart/versions#tabs
```

<!-- tabs:end -->

### 1.2 Usage

Open the project in DevEco Studio and run the test cases.

```bash
cd dart
dart test # Run all test cases
dart test test/calculator_test.dart # Run specific test files
```

## 2. Constraints

### 2.1 Compatibility

not

## 3. Known Issues

not

## 4. Others

## 5. License

This project is licensed under  [MIT License](https://gitcode.com/openharmony-sig/fluttertpc_chewie/blob/br_v1.11.3_ohos_dev/LICENSE) .

> Template version: v0.0.1
