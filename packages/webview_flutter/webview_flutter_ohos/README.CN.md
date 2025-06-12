> 模板版本: v0.0.1

<p align="center">
  <h1 align="center"> <code>webview_flutter</code> </h1>
</p>



本项目基于 [webview_flutter_android@3.15.0](https://pub.dev/packages/webview_flutter_android/versions/3.15.0) 开发。

## 1. 安装与使用

### 1.1 安装方式

进入到工程目录并在 pubspec.yaml 中添加以下依赖：

<!-- tabs:start -->

#### pubspec.yaml

```yaml
...

flutter:
  plugin:
    implements: webview_flutter
    platforms:
      ohos:
        package: io.flutter.plugins.webviewflutter
        pluginClass: WebViewFlutterPlugin
        dartPluginClass: OhosWebViewPlatform
dependencies:
  flutter:
    sdk: flutter
  webview_flutter_platform_interface:
    git:
      url: https://gitcode.com/openharmony-tpc/flutter_packages.git
      path: packages/webview_flutter/webview_flutter_platform_interface

...
```

执行命令

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 使用案例

使用案例详见 [ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/tree/br_3.7.12-ohos-1.1.1/packages/webview_flutter/webview_flutter_ohos/example/lib/main.dart)

## 2. 约束与限制

### 2.1 兼容性

在以下版本中已测试通过

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

## 3. 属性

> [!TIP] "Platform"列表示该属性在原三方库上支持的平台。

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

### WebViewWidget

| Name            | Description                                  | Type | ohos Support |
|-----------------|----------------------------------------------|------|-------------------|
| controller | 控制宿主平台提供的WebView | WebViewController | yes               |
| layoutDirection | 布局方向 | TextDirection | yes               |

### JavaScriptMode

| Name                        | Description              | Type | ohos Support |
| --------------------------- | ------------------------ | ---- | ------------ |
| JavaScriptMode.disabled     | JavaScript执行已禁用     | enum | yes          |
| JavascriptMode.unrestricted | JavaScript的执行不受限制 | enum | yes          |

### JavaScriptLogLevel

| Name                       | Description                                            | Type | ohos Support |
| -------------------------- | ------------------------------------------------------ | ---- | ------------ |
| JavaScriptLogLevel.error   | 表示通过`console.error`方法的“error”事件记录了错误消息 | enum | yes          |
| JavaScriptLogLevel.warning | 表示使用`console.twarning`方法记录了警告消息           | enum | yes          |
| JavaScriptLogLevel.debug   | 表示使用`console.debug `方法记录了调试消息             | enum | yes          |
| JavaScriptLogLevel.info    | 表示使用`console.info`方法记录了一条信息性消息         | enum | yes          |
| JavaScriptLogLevel.log     | 表示使用`console.log `方法记录了日志消息               | enum | yes          |

### LoadRequestMethod

| Name                   | Description   | Type | ohos Support |
| ---------------------- | ------------- | ---- | ------------ |
| LoadRequestMethod.get  | HTTP GET方法  | enum | yes          |
| LoadRequestMethod.post | HTTP POST方法 | enum | yes          |

### NavigationDecision

| Name                        | Description  | Type | ohos Support |
| --------------------------- | ------------ | ---- | ------------ |
| NavigationDecision.prevent  | 阻止导航发生 | enum | yes          |
| NavigationDecision.navigate | 允许导航发生 | enum | yes          |

### WebResourceErrorType

| Name                                                   | Description                          | Type | ohos Support |
| ------------------------------------------------------ | ------------------------------------ | ---- | ------------ |
| WebResourceErrorType.authentication                    | 服务器上的用户身份验证失败           | enum | yes          |
| WebResourceErrorType.badUrl                            | URL格式错误                          | enum | yes          |
| WebResourceErrorType.connect                           | 无法连接到服务器                     | enum | yes          |
| WebResourceErrorType.failedSslHandshake                | 执行SSL握手失败                      | enum | yes          |
| WebResourceErrorType.file                              | Generic file error.                  | enum | yes          |
| WebResourceErrorType.fileNotFound                      | 通用文件错误                         | enum | yes          |
| WebResourceErrorType.hostLookup                        | 服务器或代理主机名查找失败           | enum | yes          |
| WebResourceErrorType.io                                | 无法读取或写入服务器                 | enum | yes          |
| WebResourceErrorType.proxyAuthentication               | 代理上的用户身份验证失败             | enum | yes          |
| WebResourceErrorType.redirectLoop                      | 重定向太多                           | enum | yes          |
| WebResourceErrorType.timeout                           | 连接超时                             | enum | yes          |
| WebResourceErrorType.tooManyRequests                   | 加载期间请求太多                     | enum | yes          |
| WebResourceErrorType.unknown                           | 一般错误                             | enum | yes          |
| WebResourceErrorType.unsafeResource                    | 安全浏览取消了资源加载               | enum | yes          |
| WebResourceErrorType.unsupportedAuthScheme             | 不支持的身份验证方案（非基本或摘要） | enum | yes          |
| WebResourceErrorType.unsupportedScheme                 | 不支持的URI方案                      | enum | yes          |
| WebResourceErrorType.webContentProcessTerminated       | web内容进程已终止                    | enum | yes          |
| WebResourceErrorType.webViewInvalidated                | web视图已无效                        | enum | yes          |
| WebResourceErrorType.javaScriptExceptionOccurred       | 发生JavaScript异常                   | enum | yes          |
| WebResourceErrorType.javaScriptResultTypeIsUnsupported | 无法返回JavaScript执行的结果         | enum | yes          |

## 4. API

> [!TIP] "Platform"列表示该属性在原三方库上支持的平台。

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

| Name                                       | Description                                                  | Type     | ohos Support |
| ------------------------------------------ | ------------------------------------------------------------ | -------- | ------------ |
| HttpAuthRequest                            | 定义webview通过[HttpAuthRequestCallback]接收到的待定HTTP身份验证请求的参数 | class    | yes          |
| JavaScriptAlertDialogRequest               | 定义支持`PlatformWebViewController.setOnJavaScriptAlertDialog的参数` | class    | yes          |
| JavaScriptConfirmDialogRequest             | 定义支持“PlatformWebViewController.setOnJavaScriptConfirmDialog”的参数 | class    | yes          |
| JavaScriptConsoleMessage                   | 表示写入JavaScript控制台的控制台消息                         | class    | yes          |
| JavaScriptMessage                          | 在[WebView]中运行的JavaScript代码发送的消息                  | class    | yes          |
| JavaScriptTextInputDialogRequest           | 定义支持`PlatformWebViewController.setOnJavaScriptTextInputDialog的参数` | class    | yes          |
| NavigationRequest                          | 定义待定导航回调的参数                                       | class    | yes          |
| NavigationRequestCallback                  | 报告待处理导航请求的回调签名                                 | function | yes          |
| PageEventCallback                          | 用于报告由本机web视图触发的页面事件的回调签名                | function | yes          |
| PlatformNavigationDelegateCreationParams   | 指定用于创建[PlatformNavigationDelegate]的创建参数的对象     | class    | yes          |
| PlatformWebViewControllerCreationParams    | web视图控制器平台实现的接口                                  | class    | yes          |
| PlatformWebViewCookieManagerCreationParams | 指定用于创建[PlatformWebViewCookieManager]的创建参数的对象   | class    | yes          |
| PlatformWebViewPermissionRequest           | web内容请求访问受保护资源时的权限请求                        | class    | yes          |
| PlatformWebViewWidgetCreationParams        | 指定用于创建[WebViewWidgetDelegate]的创建参数的对象          | class    | yes          |
| ProgressCallback                           | 报告页面加载进度的回调签名                                   | function | yes          |
| UrlChange                                  | web视图url更改的详细信息                                     | class    | yes          |
| WebResourceError                           | 当发生web资源加载错误时，在`WebView.onWebResourceError`中返回错误 | class    | yes          |
| WebResourceErrorCallback                   | 报告资源加载错误的回调的签名                                 | function | yes          |
| WebViewCookie                              | 可以为所有web视图全局设置的cookie                            | class    | yes          |
| WebViewCredential                          | 定义webview接收到的未决[HttpAuthRequest]的响应参数           | class    | yes          |
| WebViewPermissionResourceType              | 可能需要权限的资源类型                                       | class    | yes          |
| WebViewPlatform                            | WebView平台实现的接口                                        | class    | yes          |

### WebViewController

| Name                           | Description                                                  | Type     | ohos Support |
| ------------------------------ | ------------------------------------------------------------ | -------- | ------------ |
| fromPlatformCreationParams     | 根据创建参数为特定对象构造一个[WebViewController]            | function | yes          |
| fromPlatform                   | 从特定平台实现构建[WebViewController]                        | function | yes          |
| loadFile                       | 加载位于指定[绝对文件路径]上的文件                           | function | yes          |
| loadFlutterAsset               | 加载pubspec.yaml文件中指定的Flutter资源                      | function | yes          |
| loadHtmlString                 | 加载提供的HTML字符串                                         | function | yes          |
| loadRequest                    | 发出特定的HTTP请求并在Web视图中加载响应                      | function | yes          |
| currentUrl                     | 返回WebView正在显示的当前URL                                 | function | yes          |
| canGoBack                      | 检查是否有历史记录项                                         | function | yes          |
| canGoForward                   | 检查是否有转发历史记录项                                     | function | yes          |
| goBack                         | 回到这个WebView的历史                                        | function | yes          |
| goForward                      | 在这个WebView的历史中前进                                    | function | yes          |
| reload                         | 重新加载当前URL                                              | function | yes          |
| setNavigationDelegate          | 设置包含以下回调方法的[NavigationDelegate]                   | function | yes          |
| clearCache                     | 清除WebView使用的所有缓存                                    | function | yes          |
| clearLocalStorage              | 清除WebView使用的本地存储                                    | function | yes          |
| runJavaScript                  | 在当前页面的上下文中运行给定的JavaScript                     | function | yes          |
| runJavaScriptReturningResult   | 在当前页面的上下文中运行给定的JavaScript，并返回结果         | function | yes          |
| addJavaScriptChannel           | 将新的JavaScript频道添加到已启用的频道集中                   | function | yes          |
| removeJavaScriptChannel        | 从已启用的频道集中删除具有匹配名称的JavaScript频道           | function | yes          |
| getTitle                       | 当前加载页面的标题                                           | function | yes          |
| scrollTo                       | 设置此视图的滚动位置                                         | function | yes          |
| scrollBy                       | 移动此视图的滚动位置                                         | function | yes          |
| getScrollPosition              | 返回此视图的当前滚动位置                                     | function | yes          |
| enableZoom                     | 是否支持使用屏幕上的缩放控件和手势进行缩放                   | function | yes          |
| setBackgroundColor             | 设置此视图的当前背景颜色                                     | function | yes          |
| setJavaScriptMode              | 设置WebView使用的JavaScript执行模式                          | function | yes          |
| setUserAgent                   | 设置用于HTTP“User-Agent:”请求标头的值                        | function | yes          |
| setOnConsoleMessage            | 设置一个回调，通知主机应用程序写入JavaScript控制台的任何日志消息 | function | yes          |
| setOnJavaScriptAlertDialog     | 设置一个回调，通知宿主应用程序网页要显示JavaScript alert（）对话框 | function | yes          |
| setOnJavaScriptConfirmDialog   | 设置一个回调，通知宿主应用程序网页要显示JavaScript confirm（）对话框 | function | yes          |
| setOnJavaScriptTextInputDialog | 设置一个回调，通知宿主应用程序网页要显示JavaScript prompt（）对话框 | function | yes          |
| getUserAgent                   | 获取用于HTTP“User-Agent:”请求标头的值                        | function | yes          |

### NavigationDelegate

| Name                       | Description                                        | Type     | ohos Support |
| -------------------------- | -------------------------------------------------- | -------- | ------------ |
| fromPlatformCreationParams | 根据特定平台的创建参数构造一个[NavigationDelegate] | function | yes          |
| fromPlatform               | 从特定的平台实现构造一个[NavigationDelegate]       | function | yes          |

## 5. 遗留问题

无

## 6. 其他

## 7. 开源协议

本项目基于 [BSD-3-Clause](https://gitcode.com/openharmony-tpc/flutter_packages/blob/br_3.7.12-ohos-1.1.1/packages/webview_flutter/webview_flutter_ohos/LICENSE) ，请自由地享受和参与开源。
