# local_auth_ohos 适配 local_auth 3.0.0 设计文档

## 文档信息

- **版本**: 1.0
- **日期**: 2026-01-19
- **作者**: Claude Code
- **目标版本**: local_auth_ohos 2.0.0 (适配 local_auth 3.0.0)

## 1. 概述

本文档描述了将 local_auth_ohos 从适配 local_auth 2.3.0 升级到 3.0.0 的完整技术方案。主要目标是实现结构化异常处理，提升错误处理的可靠性和可维护性。

## 2. 背景

### 2.1 当前状态

- **local_auth_ohos 版本**: 1.0.0
- **适配的 local_auth 版本**: 2.3.0
- **local_auth_platform_interface 版本**: 1.0.1
- **异常处理方式**: PlatformException

### 2.2 目标状态

- **local_auth_ohos 版本**: 2.0.0
- **适配的 local_auth 版本**: 3.0.0
- **local_auth_platform_interface 版本**: 1.1.0
- **异常处理方式**: LocalAuthException (结构化异常)

## 3. 主要变化

### 3.1 Breaking Changes

#### 3.1.1 异常处理机制

**变化前 (2.3.0)**:
```dart
try {
  await authenticate(...);
} on PlatformException catch (e) {
  // 使用字符串错误码
  if (e.code == 'auth_in_progress') {
    // 处理错误
  }
}
```

**变化后 (3.0.0)**:
```dart
try {
  await authenticate(...);
} on LocalAuthException catch (e) {
  // 使用枚举错误码
  switch (e.code) {
    case LocalAuthExceptionCode.authInProgress:
      // 处理错误
      break;
    case LocalAuthExceptionCode.userCanceled:
      // 处理取消
      break;
  }
}
```

#### 3.1.2 移除 useErrorDialogs 参数

**变化说明**:
- `AuthenticationOptions.useErrorDialogs` 参数在 3.0 中被废弃
- 平台实现应忽略此参数，始终假设为 `false`
- 错误处理 UI 由应用层决定，不再由原生层显示对话框

#### 3.1.3 API 参数调整

**local_auth 层面的变化**:
```dart
// 2.x 版本
authenticate(
  localizedReason: 'reason',
  options: AuthenticationOptions(
    stickyAuth: true,
    useErrorDialogs: true,
  ),
)

// 3.x 版本
authenticate(
  localizedReason: 'reason',
  persistAcrossBackgrounding: true,  // 替代 stickyAuth
  // useErrorDialogs 被移除
)
```

**注意**: Platform interface 层仍使用 `AuthenticationOptions`，但实现应忽略 `useErrorDialogs`。

## 4. 技术方案

### 4.1 架构设计

```
┌─────────────────────────────────────────┐
│         local_auth 3.0.0                │
│  (App-facing API with new parameters)  │
└─────────────────┬───────────────────────┘
                  │
┌─────────────────▼───────────────────────┐
│  local_auth_platform_interface 1.1.0    │
│  - LocalAuthPlatform                    │
│  - LocalAuthException                   │
│  - LocalAuthExceptionCode (enum)        │
└─────────────────┬───────────────────────┘
                  │
┌─────────────────▼───────────────────────┐
│      local_auth_ohos 2.0.0              │
│  ┌─────────────────────────────────┐   │
│  │  Dart Layer                     │   │
│  │  - LocalAuthOhos                │   │
│  │  - Exception mapping            │   │
│  └──────────────┬──────────────────┘   │
│                 │ MethodChannel         │
│  ┌──────────────▼──────────────────┐   │
│  │  Native Layer (OHOS)            │   │
│  │  - LocalAuthPlugin.ets          │   │
│  │  - AuthenticationHelper.ets     │   │
│  │  - Standardized error codes     │   │
│  └─────────────────────────────────┘   │
└─────────────────────────────────────────┘
```

### 4.2 错误码映射表

| OHOS UserAuthResultCode | 错误码字符串 | LocalAuthExceptionCode | 说明 |
|------------------------|------------|----------------------|------|
| SUCCESS | - | - | 成功，返回 true |
| FAIL | - | - | 失败，返回 false |
| CANCELED | 12500001 | userCanceled | 用户取消 |
| TIMEOUT | 12500002 | timeout | 超时 |
| GENERAL_ERROR | 12500003 | unknownError | 通用错误 |
| TYPE_NOT_SUPPORT | 12500004 | noBiometricHardware | 不支持的类型 |
| TRUST_LEVEL_NOT_SUPPORT | 12500005 | unknownError | 不支持的信任级别 |
| BUSY | 12500006 | biometricHardwareTemporarilyUnavailable | 设备繁忙 |
| LOCKED | 12500009 | temporaryLockout | 临时锁定 |
| NOT_ENROLLED | 12500010 | noBiometricsEnrolled | 未注册生物识别 |
| CANCELED_FROM_WIDGET | 12500011 | userCanceled | 从 Widget 取消 |
| auth_in_progress | auth_in_progress | authInProgress | 认证进行中 |
| no_ability | no_ability | uiUnavailable | 无可用 Activity |
| NotAvailable | NotAvailable | noCredentialsSet | 安全功能未启用 |

### 4.3 实现层次

#### 4.3.1 Dart 层 (local_auth_ohos.dart)

**职责**:
1. 实现 `LocalAuthPlatform` 接口
2. 通过 MethodChannel 与原生层通信
3. 捕获 `PlatformException` 并转换为 `LocalAuthException`
4. 提供错误码映射逻辑

**关键方法**:
```dart
@override
Future<bool> authenticate({
  required String localizedReason,
  required Iterable<AuthMessages> authMessages,
  AuthenticationOptions options = const AuthenticationOptions(),
}) async {
  try {
    final bool? result = await _channel.invokeMethod<bool>('authenticate', args);
    return result ?? false;
  } on PlatformException catch (e) {
    throw _mapPlatformExceptionToLocalAuthException(e);
  }
}

LocalAuthException _mapPlatformExceptionToLocalAuthException(PlatformException e) {
  // 错误码映射逻辑
}
```

#### 4.3.2 原生层 (LocalAuthPlugin.ets)

**职责**:
1. 处理来自 Dart 层的方法调用
2. 调用 OHOS 用户认证 API
3. 返回标准化的错误码字符串
4. 不再显示原生错误对话框

**关键修改**:
```typescript
onResult(result: userAuth.UserAuthResult): void {
  switch (result.result) {
    case userAuth.UserAuthResultCode.SUCCESS:
      this.result.success(true);
      break;
    case userAuth.UserAuthResultCode.TIMEOUT:
      this.result.error("12500002", "This operation is time out.", null);
      break;
    // ... 其他错误码
  }
}
```

## 5. 实现细节

### 5.1 文件修改清单

#### 5.1.1 pubspec.yaml
```yaml
dependencies:
  local_auth_platform_interface: ^1.1.0  # 从 ^1.0.1 升级
```

#### 5.1.2 lib/local_auth_ohos.dart

**修改内容**:
1. 移除 `useErrorDialogs` 的使用（添加注释说明）
2. 在 `authenticate` 方法中添加 try-catch 块
3. 添加 `_mapPlatformExceptionToLocalAuthException` 方法
4. 实现完整的错误码映射逻辑

**代码行数**: 约 +70 行

#### 5.1.3 ohos/src/main/ets/io/flutter/plugins/localauth/LocalAuthPlugin.ets

**修改内容**:
1. 更新 `AuthCallback.onResult` 方法
2. 将所有 `result.result.toLocaleString()` 改为标准化错误码字符串
3. 确保所有错误情况都返回错误而不是 `success(false)`

**代码行数**: 约 40 行修改

#### 5.1.4 example/lib/main.dart

**修改内容**:
1. 将所有 `on PlatformException` 改为 `on LocalAuthException`
2. 更新错误信息显示逻辑，使用 `e.code.name` 和 `e.description`
3. 改进错误日志输出

**代码行数**: 约 20 行修改

### 5.2 向后兼容性

#### 5.2.1 Breaking Changes
- ✅ 异常类型从 `PlatformException` 改为 `LocalAuthException`
- ✅ 应用需要更新错误处理代码

#### 5.2.2 非 Breaking Changes
- ✅ `AuthenticationOptions` 接口保持不变
- ✅ 方法签名保持不变
- ✅ 返回值类型保持不变

### 5.3 错误处理最佳实践

#### 5.3.1 推荐的错误处理模式

```dart
Future<void> authenticateUser() async {
  try {
    final authenticated = await LocalAuthPlatform.instance.authenticate(
      localizedReason: 'Please authenticate',
      authMessages: [const OhosAuthMessages()],
      options: const AuthenticationOptions(stickyAuth: true),
    );

    if (authenticated) {
      // 认证成功
    } else {
      // 认证失败（用户输入错误但未触发异常）
    }
  } on LocalAuthException catch (e) {
    switch (e.code) {
      case LocalAuthExceptionCode.userCanceled:
        // 用户取消，可能不需要显示错误
        break;
      case LocalAuthExceptionCode.noBiometricsEnrolled:
        // 引导用户注册生物识别
        showEnrollmentDialog();
        break;
      case LocalAuthExceptionCode.temporaryLockout:
        // 显示锁定提示，建议稍后重试
        showLockoutMessage();
        break;
      case LocalAuthExceptionCode.biometricLockout:
        // 显示永久锁定提示，引导使用其他认证方式
        showPermanentLockoutMessage();
        break;
      default:
        // 显示通用错误信息
        showErrorMessage(e.description ?? 'Authentication failed');
    }
  }
}
```

#### 5.3.2 错误分类处理

**用户可恢复的错误**:
- `userCanceled`: 静默处理或显示简单提示
- `temporaryLockout`: 提示稍后重试
- `noBiometricsEnrolled`: 引导用户注册

**系统级错误**:
- `noBiometricHardware`: 禁用生物识别功能
- `uiUnavailable`: 稍后重试或使用其他方式
- `biometricHardwareTemporarilyUnavailable`: 稍后重试

**严重错误**:
- `biometricLockout`: 强制使用其他认证方式
- `unknownError`: 记录日志，显示通用错误信息

## 6. 测试计划

### 6.1 单元测试

#### 6.1.1 Dart 层测试

**测试文件**: `test/local_auth_ohos_test.dart`

**测试用例**:
1. ✅ 测试成功认证返回 true
2. ✅ 测试认证失败返回 false
3. ✅ 测试各种错误码正确映射到 LocalAuthException
4. ✅ 测试 deviceSupportsBiometrics 方法
5. ✅ 测试 getEnrolledBiometrics 方法
6. ✅ 测试 stopAuthentication 方法

**示例测试**:
```dart
test('authenticate throws LocalAuthException on platform error', () async {
  channel.setMockMethodCallHandler((MethodCall methodCall) async {
    throw PlatformException(code: '12500002', message: 'Timeout');
  });

  expect(
    () => plugin.authenticate(
      localizedReason: 'test',
      authMessages: [],
    ),
    throwsA(isA<LocalAuthException>()
        .having((e) => e.code, 'code', LocalAuthExceptionCode.timeout)),
  );
});
```

### 6.2 集成测试

#### 6.2.1 测试场景

| 场景 | 预期结果 | 验证点 |
|------|---------|--------|
| 成功认证 | 返回 true | 用户完成认证 |
| 用户取消 | 抛出 userCanceled 异常 | 点击取消按钮 |
| 认证超时 | 抛出 timeout 异常 | 等待超时 |
| 未注册生物识别 | 抛出 noBiometricsEnrolled 异常 | 设备无注册信息 |
| 多次失败锁定 | 抛出 temporaryLockout 异常 | 连续 5 次失败 |
| 设备繁忙 | 抛出 biometricHardwareTemporarilyUnavailable 异常 | 并发认证 |
| 后台切换 (stickyAuth: true) | 恢复后继续认证 | 切换应用后返回 |
| 后台切换 (stickyAuth: false) | 抛出 systemCanceled 异常 | 切换应用后返回 |

#### 6.2.2 测试设备要求

- ✅ 支持指纹识别的 OHOS 设备
- ✅ 支持人脸识别的 OHOS 设备
- ✅ 仅支持 PIN/密码的 OHOS 设备
- ✅ 不支持任何认证的设备（模拟器）

### 6.3 兼容性测试

#### 6.3.1 OHOS 版本兼容性

| OHOS 版本 | 支持状态 | 备注 |
|-----------|---------|------|
| 3.0 | ✅ 支持 | 完整功能 |
| 3.1 | ✅ 支持 | 完整功能 |
| 3.2+ | ✅ 支持 | 完整功能 |

#### 6.3.2 Flutter 版本兼容性

| Flutter 版本 | 支持状态 | 备注 |
|-------------|---------|------|
| 3.35.0+ | ✅ 支持 | 最低要求版本 |

### 6.4 性能测试

**测试指标**:
1. 认证响应时间: < 100ms (不含用户交互)
2. 错误处理开销: < 10ms
3. 内存占用: 无明显增加

## 7. 风险评估

### 7.1 技术风险

| 风险 | 影响 | 概率 | 缓解措施 |
|------|------|------|---------|
| 错误码映射不完整 | 高 | 中 | 完整的单元测试覆盖 |
| OHOS API 变化 | 中 | 低 | 版本兼容性测试 |
| 性能回退 | 低 | 低 | 性能基准测试 |
| 内存泄漏 | 中 | 低 | 内存分析工具检测 |

### 7.2 兼容性风险

| 风险 | 影响 | 概率 | 缓解措施 |
|------|------|------|---------|
| 现有应用需要更新 | 高 | 高 | 提供详细迁移指南 |
| 第三方依赖冲突 | 中 | 低 | 语义化版本管理 |
| 旧版本 OHOS 不兼容 | 低 | 低 | 明确最低版本要求 |

### 7.3 用户体验风险

| 风险 | 影响 | 概率 | 缓解措施 |
|------|------|------|---------|
| 错误信息不友好 | 中 | 中 | 提供详细的错误描述 |
| 认证流程中断 | 高 | 低 | 完整的错误恢复机制 |

## 8. 迁移指南

### 8.1 应用开发者迁移步骤

#### 步骤 1: 更新依赖

```yaml
dependencies:
  local_auth: ^3.0.0
  local_auth_ohos: ^2.0.0  # 新版本
```

#### 步骤 2: 更新错误处理代码

**迁移前**:
```dart
try {
  await auth.authenticate(...);
} on PlatformException catch (e) {
  if (e.code == 'NotAvailable') {
    // 处理
  }
}
```

**迁移后**:
```dart
try {
  await auth.authenticate(...);
} on LocalAuthException catch (e) {
  switch (e.code) {
    case LocalAuthExceptionCode.noCredentialsSet:
      // 处理
      break;
  }
}
```

#### 步骤 3: 移除 useErrorDialogs 依赖

如果应用依赖原生错误对话框，需要实现自定义错误 UI。

**示例**:
```dart
try {
  await auth.authenticate(...);
} on LocalAuthException catch (e) {
  // 显示自定义错误对话框
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Authentication Error'),
      content: Text(_getErrorMessage(e.code)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('OK'),
        ),
      ],
    ),
  );
}

String _getErrorMessage(LocalAuthExceptionCode code) {
  switch (code) {
    case LocalAuthExceptionCode.noBiometricsEnrolled:
      return 'Please enroll biometrics in system settings';
    case LocalAuthExceptionCode.temporaryLockout:
      return 'Too many attempts. Please try again later';
    // ... 其他错误
    default:
      return 'Authentication failed';
  }
}
```

#### 步骤 4: 测试

1. 测试所有认证场景
2. 验证错误处理逻辑
3. 确认用户体验符合预期

### 8.2 常见问题

#### Q1: 为什么要从 PlatformException 改为 LocalAuthException？

**A**: 结构化异常提供了以下优势：
- 类型安全的错误码（枚举而非字符串）
- 更好的 IDE 支持和代码补全
- 统一的错误处理模式
- 更清晰的错误分类

#### Q2: 旧代码会立即崩溃吗？

**A**: 是的，如果应用捕获 `PlatformException`，在升级后将无法捕获 `LocalAuthException`，导致未处理的异常。必须更新错误处理代码。

#### Q3: 如何处理向后兼容？

**A**: 如果需要同时支持旧版本和新版本：
```dart
try {
  await auth.authenticate(...);
} on LocalAuthException catch (e) {
  // 3.0+ 错误处理
} on PlatformException catch (e) {
  // 2.x 错误处理（向后兼容）
}
```

#### Q4: useErrorDialogs 参数还能用吗？

**A**: 参数仍然存在于 `AuthenticationOptions` 中以保持接口兼容，但会被忽略。应用需要自行实现错误 UI。

## 9. 发布计划

### 9.1 版本号

- **local_auth_ohos**: 1.0.0 → 2.0.0 (Breaking Change)

### 9.2 发布检查清单

- [x] 代码实现完成
- [x] 单元测试通过
- [ ] 集成测试通过
- [ ] 性能测试通过
- [ ] 文档更新完成
- [ ] CHANGELOG 更新
- [ ] 示例应用验证
- [ ] 代码审查完成

### 9.3 发布说明模板

```markdown
## 2.0.0

**BREAKING CHANGES:**
* Adopts structured error handling using `LocalAuthException` instead of `PlatformException`
* Updates to support local_auth 3.0.0
* Removes support for `useErrorDialogs` - applications must implement their own error UI

**Migration Guide:**
* Update error handling to catch `LocalAuthException` instead of `PlatformException`
* Use `LocalAuthExceptionCode` enum values instead of string error codes
* Implement custom error dialogs if previously relying on native error UI

**Dependencies:**
* Updates `local_auth_platform_interface` to ^1.1.0

See MIGRATION_DESIGN.md for detailed migration instructions.
```

## 10. 附录

### 10.1 参考资料

- [local_auth 3.0.0 CHANGELOG](https://pub.dev/packages/local_auth/changelog)
- [local_auth_platform_interface 1.1.0 CHANGELOG](https://pub.dev/packages/local_auth_platform_interface/changelog)
- [OHOS User Authentication API](https://developer.harmonyos.com/cn/docs/documentation/doc-references-V3/js-apis-useriam-userauth-0000001478341321-V3)

### 10.2 错误码完整列表

#### LocalAuthExceptionCode 枚举值

```dart
enum LocalAuthExceptionCode {
  authInProgress,                              // 认证进行中
  uiUnavailable,                               // UI 不可用
  userCanceled,                                // 用户取消
  timeout,                                     // 超时
  systemCanceled,                              // 系统取消
  noCredentialsSet,                            // 未设置凭据
  noBiometricsEnrolled,                        // 未注册生物识别
  noBiometricHardware,                         // 无生物识别硬件
  biometricHardwareTemporarilyUnavailable,     // 硬件暂时不可用
  temporaryLockout,                            // 临时锁定
  biometricLockout,                            // 生物识别锁定
  userRequestedFallback,                       // 用户请求备用方案
  deviceError,                                 // 设备错误
  unknownError,                                // 未知错误
}
```

### 10.3 OHOS 错误码映射详情

| OHOS 错误码 | 数值 | 含义 | 映射到 |
|------------|------|------|--------|
| SUCCESS | 12500000 | 成功 | 返回 true |
| FAIL | 12500001 | 失败 | 返回 false |
| GENERAL_ERROR | 12500002 | 通用错误 | unknownError |
| CANCELED | 12500001 | 取消 | userCanceled |
| TIMEOUT | 12500002 | 超时 | timeout |
| TYPE_NOT_SUPPORT | 12500004 | 类型不支持 | noBiometricHardware |
| TRUST_LEVEL_NOT_SUPPORT | 12500005 | 信任级别不支持 | unknownError |
| BUSY | 12500006 | 繁忙 | biometricHardwareTemporarilyUnavailable |
| LOCKED | 12500009 | 锁定 | temporaryLockout |
| NOT_ENROLLED | 12500010 | 未注册 | noBiometricsEnrolled |

### 10.4 示例代码库

完整的示例代码可以在以下位置找到：
- Dart 层实现: `lib/local_auth_ohos.dart`
- 原生层实现: `ohos/src/main/ets/io/flutter/plugins/localauth/`
- 示例应用: `example/lib/main.dart`

---

**文档结束**
