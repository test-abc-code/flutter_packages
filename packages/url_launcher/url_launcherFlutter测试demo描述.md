# url_launcher Flutter 测试 Demo 描述文档

## 概述

本文档基于 `Flutter+url_launcher+接口规格说明.md` 接口规格文档生成，为 url_launcher 插件提供测试 Demo 验证方案。

---

## Demo 总览

| Demo 数量 | 覆盖接口数量 | 生成日期 |
|----------|------------|---------|
| 6 个      | 8 个        | 2026-04-13 |

---

## 测试 Demo 描述列表

| 序号 | 测试 Demo 名称 | 测试 Demo 描述 | 测试 Demo 步骤 | 测试 Demo 预期结果 | 对应函数接口 |
|-----|--------------|--------------|--------------|-----------------|------------|
| 1 | URL 启动功能 Demo | 验证基本的 URL 启动功能，包括 http/https URL 的启动能力。通过输入 URL 字符串，调用 launchUrl 函数打开浏览器或应用。 | 1. 创建 Demo 页面（StatefulWidget），添加 URL 输入框（TextField）、启动按钮（ElevatedButton）和结果展示区域（Text）<br>2. 用户在输入框中输入 URL（如 https://flutter.dev）<br>3. 点击启动按钮，调用 `launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)`，传入参数为解析后的 Uri 对象<br>4. 调用后通过 `setState()` 更新 `_isLaunching = true` 显示加载状态<br>5. 等待 Future 返回结果，通过 `setState()` 更新 `_result = result ? "启动成功" : "启动失败"` 和 `_isLaunching = false`<br>6. 在结果区域展示返回结果 | 1. 输入有效 URL 后点击按钮，系统浏览器/应用被拉起<br>2. 结果区域显示 "启动成功"<br>3. 无异常崩溃<br>4. 加载指示器正确显示和隐藏 | `launchUrl(Uri url, {LaunchMode mode, WebViewConfiguration webViewConfiguration, String? webOnlyWindowName}): Future<bool>` |
| 2 | URL 可启动检查 Demo | 验证 canLaunchUrl 功能，检查设备是否能够处理指定 URL。支持检查各种 scheme 如 http、https、tel、sms 等。 | 1. 创建 Demo 页面，添加 URL 输入框、检查按钮和结果显示区域<br>2. 用户输入要检查的 URL<br>3. 点击检查按钮，调用 `canLaunchUrl(Uri.parse(url))`<br>4. 通过 `setState()` 更新 `_isChecking = true` 显示检查中状态<br>5. 等待 Future 返回，通过 `setState()` 更新 `_canLaunch = result` 和 `_isChecking = false`<br>6. 在结果区域使用 `SelectableText` 显示 "可以启动" 或 "无法启动" | 1. 输入 http/https URL 显示 "可以启动"（大多数情况下）<br>2. 输入无效 scheme 显示 "无法启动"<br>3. 结果区域文本支持复制<br>4. 检查过程有加载指示器 | `canLaunchUrl(Uri url): Future<bool>` |
| 3 | 内置 WebView 启动 Demo | 验证 inAppWebView 模式下的 URL 启动。在支持的平台（Android/iOS/OHOS）上以内置 WebView 方式打开网页，并测试 WebView 关闭功能。 | 1. 创建 Demo 页面，添加 URL 输入框、启动 WebView 按钮、关闭 WebView 按钮<br>2. 用户输入 http/https URL<br>3. 点击启动按钮，调用 `launchUrl(Uri.parse(url), mode: LaunchMode.inAppWebView, webViewConfiguration: WebViewConfiguration(enableJavaScript: true, enableDomStorage: true))`<br>4. 通过 `setState()` 更新状态显示 "WebView 已启动"<br>5. 点击关闭按钮，调用 `closeInAppWebView()`<br>6. 通过 `setState()` 更新状态显示 "WebView 已关闭" | 1. 启动 WebView 后，内置浏览器页面被拉起<br>2. 状态文本更新正确<br>3. 点击关闭按钮后 WebView 被关闭<br>4. Android/iOS/OHOS 上可观测到 WebView 行为，其他平台显示平台限制说明 | `launchUrl(Uri url, {LaunchMode mode, WebViewConfiguration webViewConfiguration}): Future<bool>`<br>`closeInAppWebView(): Future<void>` |
| 4 | String 版 URL 启动 Demo | 验证 launchUrlString 功能，用于处理 Dart Uri 类认为无效但平台可能接受的 URL 字符串。与 launchUrl 功能相同但接受 String 参数。 | 1. 创建 Demo 页面，添加 URL 输入框、启动按钮、结果显示区域<br>2. 用户输入 URL 字符串（可尝试一些特殊格式）<br>3. 点击启动按钮，调用 `launchUrlString(urlString, mode: LaunchMode.externalApplication)`<br>4. 通过 `setState()` 更新 `_callCount++`（调用计数器）<br>5. 在 Future 的 `.then()` 中通过 `setState()` 更新 `_callbackCount++`（回调计数器）和结果<br>6. 添加 `if (!mounted) return` 检查防止页面销毁后更新状态<br>7. 展示双计数器和结果 | 1. Text('调用次数: $_callCount') 正确显示点击次数<br>2. Text('回调次数: $_callbackCount') 与调用次数一致（链路正常）<br>3. 页面销毁后无 setState 错误<br>4. 结果显示正确 | `launchUrlString(String urlString, {LaunchMode mode, WebViewConfiguration webViewConfiguration, String? webOnlyWindowName}): Future<bool>` |
| 5 | 多种 Scheme 支持 Demo | 综合验证 url_launcher 对不同 URL scheme 的支持，包括电话、短信、邮件等特殊 scheme 的启动能力。 | 1. 创建 Demo 页面，添加多个按钮：拨打电话、发送短信、发送邮件、打开网页<br>2. 点击"拨打电话"按钮：构造 `tel:+1234567890` URI，调用 `launchUrl()`<br>3. 点击"发送短信"按钮：构造 `sms:+1234567890?body=Hello` URI，调用 `launchUrl()`<br>4. 点击"发送邮件"按钮：构造 `mailto:test@example.com?subject=Test` URI，调用 `launchUrl()`<br>5. 点击"打开网页"按钮：构造 `https://flutter.dev` URI，调用 `launchUrl()`<br>6. 每个操作通过 `setState()` 更新对应的计数器和结果文本<br>7. 使用 `try/catch` 包裹调用，错误时显示错误信息 | 1. 点击各按钮后，对应的系统应用（电话、短信、邮件、浏览器）被拉起<br>2. 各操作计数器正确累加<br>3. 错误时 UI 显示错误信息，无崩溃<br>4. 鸿蒙设备上 store: scheme 也可正常拉起应用商店 | `launchUrl(Uri url, {LaunchMode mode}): Future<bool>` |
| 6 | 完整生命周期 Demo | 展示 url_launcher 的完整使用流程，包括检查、启动、关闭的完整链路。结合多个 API 展示典型使用场景。 | 1. 创建 Demo 页面，包含：URL 输入框、检查按钮、启动按钮、关闭按钮、状态显示区域<br>2. **检查阶段**：点击检查按钮，调用 `canLaunchUrl()`，通过 `setState()` 更新 `_checkResult`，显示是否可以启动<br>3. **启动阶段**：若检查通过，点击启动按钮，调用 `launchUrl()`，通过 `setState()` 更新 `_launchCallCount++` 和 `_isLaunching = true`<br>4. 在 Future 回调中通过 `setState()` 更新 `_launchCallbackCount++`、`_launchResult` 和 `_isLaunching = false`<br>5. 检查 `if (!mounted) return` 后更新 UI<br>6. **关闭阶段**：若使用 inAppWebView 模式，点击关闭按钮，调用 `closeInAppWebView()`，更新状态<br>7. 所有异步操作使用 `try/catch` 包裹，错误通过 `setState()` 显示 | 1. 检查结果显示正确（可以/不可以启动）<br>2. 启动调用计数器和回调计数器保持一致<br>3. 页面导航离开后无 setState 警告<br>4. 完整流程可顺利执行<br>5. 加载状态和结果状态正确切换<br>6. 错误时 UI 显示友好提示 | `canLaunchUrl(Uri url): Future<bool>`<br>`launchUrl(Uri url, {LaunchMode mode}): Future<bool>`<br>`closeInAppWebView(): Future<void>` |

---

## 接口覆盖矩阵

| 序号 | 接口名称 | 所在 Demo | 覆盖状态 |
|-----|---------|----------|---------|
| 1 | `launchUrl(Uri url, {...}): Future<bool>` | Demo 1, 3, 5, 6 | ✅ 已覆盖 |
| 2 | `canLaunchUrl(Uri url): Future<bool>` | Demo 2, 6 | ✅ 已覆盖 |
| 3 | `closeInAppWebView(): Future<void>` | Demo 3, 6 | ✅ 已覆盖 |
| 4 | `launchUrlString(String urlString, {...}): Future<bool>` | Demo 4 | ✅ 已覆盖 |
| 5 | `canLaunchUrlString(String urlString): Future<bool>` | - | ⚠️ 未单独覆盖（与 canLaunchUrl 功能重复）|
| 6 | `launch(String urlString, {...}): Future<bool>` (deprecated) | - | ⚠️ 不覆盖（已废弃）|
| 7 | `canLaunch(String urlString): Future<bool>` (deprecated) | - | ⚠️ 不覆盖（已废弃）|
| 8 | `closeWebView(): Future<void>` (deprecated) | - | ⚠️ 不覆盖（已废弃）|

---

## 注意事项

### 双计数器诊断模式

对于所有异步 Demo（涉及 `Future` 或回调），均实现了双计数器：

```dart
// State 中声明
int _callCount = 0;      // 调用动作执行次数
int _callbackCount = 0;  // 回调实际触发次数

// 调用前
setState(() => _callCount++);

// 回调中
if (!mounted) return;
setState(() => _callbackCount++);
```

**诊断规则**：
- `_callCount > 0 && _callbackCount = 0` → 调用成功但回调未触发
- `_callCount = _callbackCount > 0` → 链路完全正常

### 平台限制说明

| 功能 | 支持平台 | 说明 |
|------|---------|------|
| `LaunchMode.inAppWebView` | Android, iOS, OHOS | 其他平台将回退到外部浏览器 |
| `LaunchMode.externalNonBrowserApplication` | iOS 10+ | 其他平台将回退到 externalApplication |
| `tel:` scheme | 移动端 | Web 平台不支持 |
| `sms:` scheme | 移动端 | Web 平台不支持 |

### 权限要求

- **Android**：部分设备需要 `QUERY_ALL_PACKAGES` 权限才能准确返回 `canLaunchUrl` 结果
- **iOS**：需要在 Info.plist 中配置 `LSApplicationQueriesSchemes`
- **OHOS**：自动处理，无需额外配置

---

**文档生成时间**：2026-04-13
