# Flutter url_launcher 鸿蒙化需求评估报告

## 1. 插件基本信息

| 项目 | 内容 |
|------|------|
| 插件名称 | url_launcher |
| 版本 | 6.1.12 |
| 描述 | Flutter plugin for launching a URL. Supports web, phone, SMS, and email schemes. |
| 源码位置 | packages/url_launcher/url_launcher |
| 检查时间 | 2026-04-13 |

---

## 2. 判断结论

### ✅ 已支持 OHOS

**置信度**：100%

**结论说明**：
该插件已完整支持鸿蒙（OHOS）平台。从 pubspec.yaml 配置可见，已在 `flutter.plugin.platforms` 中声明了 `ohos` 平台支持，并通过 `url_launcher_ohos` 子包提供实现。

---

## 3. 现有支持情况

### 3.1 平台支持矩阵

| 平台 | 支持状态 | 实现包 | 说明 |
|------|---------|--------|------|
| Android | ✅ 已支持 | url_launcher_android | 通过 pigeon 生成消息通道 |
| iOS | ✅ 已支持 | url_launcher_ios | 原生 Objective-C 实现 |
| Linux | ✅ 已支持 | url_launcher_linux | C++ 实现 |
| macOS | ✅ 已支持 | url_launcher_macos | Objective-C 实现 |
| Windows | ✅ 已支持 | url_launcher_windows | C++ 实现 |
| Web | ✅ 已支持 | url_launcher_web | Dart 实现 |
| **OHOS** | **✅ 已支持** | **url_launcher_ohos** | **ArkTS 实现** |

### 3.2 Federated Plugin 架构

该插件采用 Federated Plugin 架构，各平台实现分离：

```
url_launcher/                    # 主包 - 统一接口层
├── lib/
│   ├── url_launcher.dart        # 入口文件
│   ├── src/legacy_api.dart      # 旧版 API (已废弃)
│   ├── src/types.dart           # 类型定义 (LaunchMode, WebViewConfiguration)
│   └── src/url_launcher_uri.dart # 新版 API (launchUrl, canLaunchUrl)

url_launcher_ohos/               # 鸿蒙平台实现
├── lib/url_launcher_ohos.dart   # Dart 平台实现
└── ohos/src/main/ets/           # ArkTS 原生实现
    └── components/plugin/
        ├── UrlLauncher.ets      # 核心功能实现
        ├── UrlLauncherPlugin.ets # 插件注册
        └── Messages.ets         # Pigeon 消息定义
```

---

## 4. 技术分析

### 4.1 平台通道使用分析

**Dart 层平台接口**：

| 接口方法 | 功能 | 平台通道类型 |
|---------|------|-------------|
| `launchUrl()` | 启动 URL | MethodChannel (via UrlLauncherPlatform) |
| `canLaunchUrl()` | 检查 URL 是否可启动 | MethodChannel |
| `closeInAppWebView()` | 关闭内置 WebView | MethodChannel |

**通信机制**：
- 使用 `url_launcher_platform_interface` 提供的 `UrlLauncherPlatform` 抽象
- 各平台实现通过 `UrlLauncherPlatform.instance` 注册

### 4.2 OHOS 原生实现分析

**核心文件**：`ohos/src/main/ets/components/plugin/UrlLauncher.ets`

**支持的 URL Scheme**：

| Scheme | 功能 | 实现方法 |
|--------|------|---------|
| `tel:` | 拨打电话 | `launchTel()` - 使用 `@ohos.telephony.call` |
| `http:` / `https:` | 打开网页 | `launchWeb()` - 使用系统浏览器 |
| `mailto:` | 发送邮件 | `launchMail()` - 使用系统邮件应用 |
| `sms:` | 发送短信 | `launchSms()` - 跳转到 MMS 应用 |
| `file:` | 打开文件 | `launchFile()` - 支持沙箱路径 |
| `store:` | 应用商店 | `launchAppGallery()` - 跳转应用详情 |
| 其他 | 自定义 scheme | `launchOther()` - 通用拉起能力 |

**平台特性**：
- 使用 ArkTS 语言开发
- 通过 `startAbility()` 拉起系统应用
- 支持 WebView 内嵌浏览（需配置 `harmony_browser_page`）
- 权限管理：请求媒体读写、包信息查询等权限

### 4.3 Dart 代码平台判断分析

**检查平台判断代码**：

在 `lib/src/legacy_api.dart` 中发现 iOS 特定的平台判断：

```dart
// 第89行：iOS 状态栏亮度设置（仅 iOS 平台）
if (statusBarBrightness != null &&
    defaultTargetPlatform == TargetPlatform.iOS && ...) {
  // iOS 特定逻辑
}
```

**评估结果**：
- ✅ 该判断是 iOS 特有的 UI 样式调整，不影响 OHOS 功能
- ✅ OHOS 不受 `statusBarBrightness` 参数影响，属于合理差异
- ✅ 无需要添加 `TargetPlatform.ohos` 分支的强制需求

---

## 5. 依赖项分析

**主包依赖**：

| 依赖包 | 版本 | 鸿蒙支持状态 | 说明 |
|--------|------|-------------|------|
| flutter | SDK | ✅ 支持 | Flutter SDK 已支持鸿蒙 |
| url_launcher_platform_interface | ^2.1.0 | ✅ 支持 | 平台接口定义，纯 Dart |
| url_launcher_android | ^6.0.13 | ✅ 支持 | Android 实现 |
| url_launcher_ios | ^6.0.13 | ✅ 支持 | iOS 实现 |
| url_launcher_linux | >=2.0.0 <4.0.0 | ✅ 支持 | Linux 实现 |
| url_launcher_macos | >=2.0.0 <4.0.0 | ✅ 支持 | macOS 实现 |
| url_launcher_web | ^2.0.0 | ✅ 支持 | Web 实现 |
| url_launcher_windows | >=2.0.0 <4.0.0 | ✅ 支持 | Windows 实现 |
| **url_launcher_ohos** | **git** | **✅ 已支持** | **鸿蒙实现（本仓库）** |

**鸿蒙子包依赖**：

| 依赖包 | 来源 | 说明 |
|--------|------|------|
| @ohos/flutter_ohos | SDK | Flutter OHOS 引擎 |
| @ohos.telephony.call | 系统 | 拨打电话能力 |
| @ohos.app.ability | 系统 | Ability 管理 |
| @ohos.file.fileuri | 系统 | 文件 URI 处理 |
| @ohos.bundle.bundleManager | 系统 | 包管理 |
| @ohos.i18n | 系统 | 国际化/电话号码格式化 |

---

## 6. 总结与建议

### 6.1 评估结论

| 检查项 | 结果 |
|--------|------|
| 是否需要鸿蒙化 | ❌ 不需要 - 已完整支持 |
| OHOS 实现完整性 | ✅ 完整 - 支持所有主要功能 |
| 依赖项鸿蒙支持 | ✅ 全部支持 |
| 代码质量 | ✅ 良好 - 遵循 Flutter 和鸿蒙开发规范 |
| 文档完整性 | ✅ 完整 - 包含 README.CN.md 中文文档 |

### 6.2 功能对比

| 功能 | Android | iOS | OHOS | 状态 |
|------|---------|-----|------|------|
| 启动 HTTP/HTTPS URL | ✅ | ✅ | ✅ | 一致 |
| 拨打电话 (tel:) | ✅ | ✅ | ✅ | 一致 |
| 发送短信 (sms:) | ✅ | ✅ | ✅ | 一致 |
| 发送邮件 (mailto:) | ✅ | ✅ | ✅ | 一致 |
| 打开文件 (file:) | ✅ | ✅ | ✅ | 一致 |
| 内置 WebView | ✅ | ✅ | ✅ | 一致 |
| 关闭 WebView | ✅ | ✅ | ✅ | 一致 |
| canLaunch 检查 | ✅ | ✅ | ✅ | 一致 |
| 应用商店跳转 | ❌ | ❌ | ✅ | OHOS 特有 |

### 6.3 改进建议

1. **WebView 增强**：当前 OHOS 实现需要用户在 headers 中指定 `harmony_browser_page` 才能使用内置 WebView，建议考虑更自动化的方案
2. **错误处理**：部分错误信息使用中文 Toast 提示，建议统一多语言支持
3. **测试覆盖**：建议增加更多的集成测试用例

---

**报告生成时间**：2026-04-13  
**评估结果**：✅ 已支持鸿蒙，无需额外适配
