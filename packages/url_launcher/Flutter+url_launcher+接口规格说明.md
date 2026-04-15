# Flutter url_launcher 接口规格说明

## 1. 三方库概述

| 属性 | 内容 |
|------|------|
| **库名称** | url_launcher |
| **版本** | 6.1.12 |
| **描述** | Flutter plugin for launching a URL. Supports web, phone, SMS, and email schemes. |
| **仓库** | https://github.com/flutter/packages/tree/main/packages/url_launcher/url_launcher |

---

## 2. 入口文件与分析范围

### 2.1 入口文件

- **主入口**：`lib/url_launcher.dart`
- **分析范围**：
  - `lib/src/legacy_api.dart` - 旧版 API（已废弃）
  - `lib/src/types.dart` - 类型定义
  - `lib/src/url_launcher_uri.dart` - URI 版 API
  - `lib/src/url_launcher_string.dart` - String 版 API
  - `lib/src/type_conversion.dart` - 类型转换工具

### 2.2 导出链

```
url_launcher.dart
├── export 'src/legacy_api.dart'
├── export 'src/types.dart'
└── export 'src/url_launcher_uri.dart'
    └── import 'src/url_launcher_string.dart'
        └── import 'src/types.dart'
```

---

## 3. 枚举规格说明

### LaunchMode

**位置**：`lib/src/types.dart`

**描述**：定义 URL 启动模式的枚举

| 枚举值 | 说明 |
|--------|------|
| `platformDefault` | 由平台实现决定如何启动 URL |
| `inAppWebView` | 在内置 WebView 中加载 URL（如 Safari View Controller）|
| `externalApplication` | 传递给操作系统，由其他应用程序处理 |
| `externalNonBrowserApplication` | 传递给操作系统，由非浏览器应用程序处理（iOS 10+）|

---

## 4. 类规格说明

### 4.1 WebViewConfiguration

**位置**：`lib/src/types.dart`

**类型**：普通类 (`@immutable`)

**描述**：`LaunchMode.inAppWebView` 的附加配置选项

#### 构造函数

| 构造函数 | 参数 | 说明 |
|---------|------|------|
| `WebViewConfiguration()` | `enableJavaScript = true`, `enableDomStorage = true`, `headers = const <String, String>{}` | 创建 WebView 配置 |

#### 属性

| 属性名 | 类型 | 说明 |
|--------|------|------|
| `enableJavaScript` | `bool` | 是否启用 JavaScript（默认 true）|
| `enableDomStorage` | `bool` | 是否启用 DOM storage（默认 true）|
| `headers` | `Map<String, String>` | 传递给加载请求的附加 headers |

---

## 5. 函数规格说明

### 5.1 新版 API（推荐使用）

#### launchUrl

**位置**：`lib/src/url_launcher_uri.dart`

**签名**：
```dart
Future<bool> launchUrl(
  Uri url, {
  LaunchMode mode = LaunchMode.platformDefault,
  WebViewConfiguration webViewConfiguration = const WebViewConfiguration(),
  String? webOnlyWindowName,
})
```

**描述**：将 URI 传递给底层平台处理

**参数**：

| 参数名 | 类型 | 必需 | 说明 |
|--------|------|------|------|
| `url` | `Uri` | ✅ | 要启动的 URI |
| `mode` | `LaunchMode` | ❌ | 启动模式（默认 platformDefault）|
| `webViewConfiguration` | `WebViewConfiguration` | ❌ | WebView 配置（inAppWebView 模式下使用）|
| `webOnlyWindowName` | `String?` | ❌ | Web 平台专用：目标窗口名（如 "_blank"）|

**返回值**：`Future<bool>` - 启动成功返回 true，失败返回 false 或抛出异常

**平台支持说明**：
- `platformDefault`：所有平台支持
- `inAppWebView`：仅 iOS 和 Android 支持
- `externalApplication`：所有平台支持
- `externalNonBrowserApplication`：仅 iOS 10+ 支持

**抛出异常**：
- `ArgumentError`：当使用 `inAppWebView` 模式但 URL 不是 http(s) 时

---

#### canLaunchUrl

**位置**：`lib/src/url_launcher_uri.dart`

**签名**：
```dart
Future<bool> canLaunchUrl(Uri url)
```

**描述**：检查指定的 URL 是否可以被设备上的某个应用处理

**参数**：

| 参数名 | 类型 | 必需 | 说明 |
|--------|------|------|------|
| `url` | `Uri` | ✅ | 要检查的 URI |

**返回值**：`Future<bool>` - 如果可以验证有处理程序可用则返回 true

**注意**：
- Android/iOS：需要应用配置权限才能查询，否则可能始终返回 false
- Web：除少数特定 scheme（如 http(s)）外，通常返回 false

---

#### closeInAppWebView

**位置**：`lib/src/url_launcher_uri.dart`

**签名**：
```dart
Future<void> closeInAppWebView()
```

**描述**：关闭之前通过 `launchUrl` 使用 `inAppWebView` 模式打开的内置 WebView

**返回值**：`Future<void>`

---

#### launchUrlString

**位置**：`lib/src/url_launcher_string.dart`

**签名**：
```dart
Future<bool> launchUrlString(
  String urlString, {
  LaunchMode mode = LaunchMode.platformDefault,
  WebViewConfiguration webViewConfiguration = const WebViewConfiguration(),
  String? webOnlyWindowName,
})
```

**描述**：`launchUrl` 的 String 版本，用于处理 Dart Uri 类认为无效但平台认为有效的 URL

**参数**：

| 参数名 | 类型 | 必需 | 说明 |
|--------|------|------|------|
| `urlString` | `String` | ✅ | 要启动的 URL 字符串 |
| `mode` | `LaunchMode` | ❌ | 启动模式 |
| `webViewConfiguration` | `WebViewConfiguration` | ❌ | WebView 配置 |
| `webOnlyWindowName` | `String?` | ❌ | Web 平台专用 |

**返回值**：`Future<bool>`

**警告**：仅在不常见情况下使用，通常情况下应使用 `launchUrl` 以确保 URL 有效性

---

#### canLaunchUrlString

**位置**：`lib/src/url_launcher_string.dart`

**签名**：
```dart
Future<bool> canLaunchUrlString(String urlString)
```

**描述**：`canLaunchUrl` 的 String 版本

**参数**：

| 参数名 | 类型 | 必需 | 说明 |
|--------|------|------|------|
| `urlString` | `String` | ✅ | 要检查的 URL 字符串 |

**返回值**：`Future<bool>`

---

### 5.2 旧版 API（已废弃）

#### launch

**位置**：`lib/src/legacy_api.dart`

**签名**：
```dart
@Deprecated('Use launchUrl instead')
Future<bool> launch(
  String urlString, {
  bool? forceSafariVC,
  bool forceWebView = false,
  bool enableJavaScript = false,
  bool enableDomStorage = false,
  bool universalLinksOnly = false,
  Map<String, String> headers = const <String, String>{},
  Brightness? statusBarBrightness,
  String? webOnlyWindowName,
})
```

**描述**：解析并启动 URL 字符串（旧版 API，已废弃）

**弃用说明**：请使用 `launchUrl` 替代

---

#### canLaunch

**位置**：`lib/src/legacy_api.dart`

**签名**：
```dart
@Deprecated('Use canLaunchUrl instead')
Future<bool> canLaunch(String urlString)
```

**描述**：检查 URL 字符串是否可以被处理（旧版 API，已废弃）

**弃用说明**：请使用 `canLaunchUrl` 替代

---

#### closeWebView

**位置**：`lib/src/legacy_api.dart`

**签名**：
```dart
@Deprecated('Use closeInAppWebView instead')
Future<void> closeWebView()
```

**描述**：关闭当前 WebView（旧版 API，已废弃）

**弃用说明**：请使用 `closeInAppWebView` 替代

---

## 6. Link Widget 规格说明

### Link

**位置**：`lib/link.dart` (通过 url_launcher_platform_interface 导出)

**描述**：一个 Widget，使用底层平台的 "Link" 功能打开 URL

**典型用法**：
```dart
Link(
  uri: Uri.parse('https://flutter.dev'),
  builder: (context, followLink) => ElevatedButton(
    onPressed: followLink,
    child: Text('Open Link'),
  ),
)
```

**注意**：该 Widget 通过 `url_launcher_platform_interface` 的 `LinkDelegate` 机制实现

---

## 7. 支持的 URL Scheme

| Scheme | 用途 | 示例 |
|--------|------|------|
| `http:` / `https:` | 网页浏览 | `https://flutter.dev` |
| `tel:` | 拨打电话 | `tel:+1234567890` |
| `sms:` | 发送短信 | `sms:+1234567890?body=hello` |
| `mailto:` | 发送邮件 | `mailto:test@example.com` |
| `file:` | 打开文件 | `file:///path/to/file.pdf` |

---

## 8. 平台特定行为

### 8.1 Android
- `forceWebView`：在 WebView 中打开
- `enableJavaScript` / `enableDomStorage`：控制 WebView 设置
- `headers`：可传递给浏览器或 WebView

### 8.2 iOS
- `forceSafariVC`：在 Safari View Controller 中打开
- `universalLinksOnly`：仅当 URL 是 universal link 时启动
- `statusBarBrightness`：设置打开链接后的状态栏亮度

### 8.3 Web
- `webOnlyWindowName`：指定目标窗口（"_blank", "_self" 等）

### 8.4 OHOS（鸿蒙）
- 支持 `store:` scheme 跳转应用商店
- WebView 需要配置 `harmony_browser_page` header
- 支持沙箱路径文件打开

---

**文档生成时间**：2026-04-13  
**分析范围**：url_launcher v6.1.12
