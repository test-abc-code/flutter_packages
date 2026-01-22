# 测试 ArkTS Generator 指南

本文档说明如何测试 `arkts_generator.dart` 是否功能正常。

## 方法 1: 运行单元测试

### 1.1 运行测试文件

```bash
cd packages/pigeon
dart test test/arkts_generator_test.dart
```

### 1.2 运行所有测试

```bash
cd packages/pigeon
dart test
```

## 方法 2: 使用命令行工具测试

### 2.1 准备测试文件

创建一个简单的 pigeon 定义文件 `test_pigeon.dart`:

```dart
import 'package:pigeon/pigeon.dart';

enum TestEnum { one, two, three }

class TestClass {
  TestClass({this.name, this.value});
  
  String? name;
  int? value;
}

@HostApi()
abstract class TestApi {
  int add(int a, int b);
  String? getName();
}

@FlutterApi()
abstract class TestFlutterApi {
  void onEvent(String event);
}
```

### 2.2 运行 pigeon 生成 ArkTS 代码

```bash
cd packages/pigeon
dart run bin/pigeon.dart \
  --input test_pigeon.dart \
  --dart_out test_output.dart \
  --arkts_out test_output.ets
```

### 2.3 验证生成的代码

检查生成的 `test_output.ets` 文件，应该包含：

- ✅ 正确的 import 语句
- ✅ 枚举定义（`export enum TestEnum`）
- ✅ 类定义（`export class TestClass`）
- ✅ HostApi 定义（`export abstract class TestApi`）
- ✅ FlutterApi 定义（`export class TestFlutterApi`）
- ✅ 正确的方法签名
- ✅ `toList()` 和 `fromList()` 方法

## 方法 3: 使用示例项目测试

### 3.1 使用现有的示例

```bash
cd packages/pigeon/example
dart run ../bin/pigeon.dart \
  --input app/pigeons/message.dart \
  --dart_out lib/messages.dart \
  --arkts_out app/ohos/entry/src/main/ets/plugins/Messages.ets
```

### 3.2 验证生成的代码

检查 `app/ohos/entry/src/main/ets/plugins/Messages.ets` 文件：

```bash
cat app/ohos/entry/src/main/ets/plugins/Messages.ets | head -50
```

应该看到：
- ✅ 正确的 import 语句
- ✅ 生成的类和枚举
- ✅ 生成的 API 接口

## 方法 4: 使用核心测试文件

### 4.1 使用 core_tests.dart

```bash
cd packages/pigeon
dart run bin/pigeon.dart \
  --input pigeons/core_tests.dart \
  --dart_out test_output_dart.dart \
  --arkts_out test_output_arkts.ets
```

### 4.2 验证生成的代码

检查 `test_output_arkts.ets` 应该包含：
- ✅ 所有基本类型（int, String, bool, double）
- ✅ 列表和映射类型
- ✅ 枚举类型
- ✅ 自定义类
- ✅ HostApi 和 FlutterApi

## 方法 5: 集成测试

### 5.1 在 OHOS 项目中测试

1. 在 OpenHarmony 项目中生成代码
2. 编译项目确保没有语法错误
3. 运行应用测试功能

```bash
# 在 Flutter 项目中
flutter pub run pigeon \
  --input pigeons/messages.dart \
  --dart_out lib/messages.dart \
  --arkts_out ohos/entry/src/main/ets/plugins/Messages.ets
```

## 验证清单

### 代码生成验证

- [ ] Import 语句正确
- [ ] 枚举生成正确（`export enum`）
- [ ] 类生成正确（`export class`）
- [ ] 字段类型映射正确（int → number, String → string）
- [ ] 可空类型处理正确（`?` 和 `| undefined`）
- [ ] `toList()` 方法生成正确
- [ ] `fromList()` 方法生成正确
- [ ] HostApi 生成正确（`export abstract class`）
- [ ] FlutterApi 生成正确（`export class`）
- [ ] 方法签名正确
- [ ] 错误处理类生成（`FlutterError`, `wrapError`）

### 功能验证

- [ ] 生成的代码可以编译
- [ ] 类型转换正确
- [ ] 枚举值映射正确
- [ ] 可空值处理正确
- [ ] 列表和映射序列化/反序列化正确

## 常见问题排查

### 问题 1: 生成的代码有语法错误

**检查**:
- 查看生成的 `.ets` 文件
- 检查类型映射是否正确
- 检查方法签名是否正确

### 问题 2: 类型映射不正确

**检查**:
- `_arkTSTypeForBuiltinDartType()` 方法
- 确保所有 Dart 类型都有对应的 ArkTS 类型

### 问题 3: 枚举处理不正确

**检查**:
- `writeEnum()` 方法
- 枚举值的转换逻辑

### 问题 4: API 生成不正确

**检查**:
- `writeHostApi()` 方法
- `writeFlutterApi()` 方法
- 方法参数和返回类型处理

## 调试技巧

### 1. 启用调试模式

```bash
dart run bin/pigeon.dart \
  --input test_pigeon.dart \
  --arkts_out test_output.ets \
  --debug_generators
```

### 2. 查看生成的 AST

```bash
dart run bin/pigeon.dart \
  --input test_pigeon.dart \
  --ast_out test_ast.json
```

### 3. 只生成 ArkTS 代码

```bash
dart run bin/pigeon.dart \
  --input test_pigeon.dart \
  --arkts_out test_output.ets \
  --one_language
```

## 参考

- 其他 generator 的测试文件：
  - `test/swift_generator_test.dart`
  - `test/kotlin_generator_test.dart`
  - `test/java_generator_test.dart`
- 示例项目：`example/app/ohos/`
- 测试定义文件：`pigeons/core_tests.dart`
