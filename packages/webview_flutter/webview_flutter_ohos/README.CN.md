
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

使用案例详见 [ohos/example](./example)

## 2. 约束与限制

### 2.1 兼容性

在以下版本中已测试通过

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

### 2.2 权限要求

以下权限中有`system_basic` 权限，而默认的应用权限是 `normal` ，只能使用 `normal` 等级的权限，所以可能会在安装hap包时报错**9568289**，请参考 [文档](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides-V5/bm-tool-V5#ZH-CN_TOPIC_0000001884757326__%E5%AE%89%E8%A3%85hap%E6%97%B6%E6%8F%90%E7%A4%BAcode9568289-error-install-failed-due-to-grant-request-permissions-failed) 修改应用等级为 `system_basic`

####  在 entry 目录下的module.json5中添加权限

打开 `entry/src/main/module.json5`，添加：

```yaml
...
"requestPermissions": [
+  {
+    "name": "ohos.permission.INTERNET",
+    "reason": "$string:network_reason",
+    "usedScene": {
+      "abilities": [
+        "EntryAbility"
+      ],
+      "when":"inuse"
+    }
+  },
]
```

####  在 entry 目录下添加申请以上权限的原因

打开 `entry/src/main/resources/base/element/string.json`，添加：

```
...
{
  "string": [
+    {
+      "name": "network_reason",
+      "value": "使用网络"
+    },
  ]
}
```

## 3. API

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

| Name                                                         | return                       | Description                                   | Type     | ohos Support |
| ------------------------------------------------------------ | ---------------------------- | --------------------------------------------- | -------- | ------------ |
| NavigationRequestCallback([NavigationRequest](#NavigationRequest ) navigationRequest) | FutureOr<NavigationDecision> | 报告待处理导航请求的回调签名                  | function | yes          |
| PageEventCallback(String url)                                | Future<void>                 | 用于报告由本机web视图触发的页面事件的回调签名 | function | yes          |
| ProgressCallback(int progress)                               | Future<void>                 | 报告页面加载进度的回调签名                    | function | yes          |
| WebResourceErrorCallback([WebResourceError](#WebResourceError ) error) | Future<void>                 | 报告资源加载错误的回调的签名                  | function | yes          |

## 3. 属性

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

### WebViewWidget

| Name            | Description               | Type              | ohos Support |
| --------------- | ------------------------- | ----------------- | ------------ |
| controller      | 控制宿主平台提供的WebView | WebViewController | yes          |
| layoutDirection | 布局方向                  | TextDirection     | yes          |

### WebViewController

| Name                                                         | return            | Description                                                  | Type     | ohos Support |
| ------------------------------------------------------------ | ----------------- | ------------------------------------------------------------ | -------- | ------------ |
| fromPlatformCreationParams([PlatformWebViewControllerCreationParams](#PlatformWebViewControllerCreationParams) params, {void Function([WebViewPermissionRequest](#WebViewPermissionRequest) request)? onPermissionRequest}) | WebViewController | 根据创建参数为特定对象构造一个[WebViewController]            | function | yes          |
| fromPlatform([PlatformWebViewController](#PlatformWebViewController) this.platform, {void Function([WebViewPermissionRequest](#WebViewPermissionRequest) request)? onPermissionRequest}) | WebViewController | 从特定平台实现构建[WebViewController]                        | function | yes          |
| loadFile(String absoluteFilePath)                            | Future<void>      | 加载位于指定[绝对文件路径]上的文件                           | function | yes          |
| loadFlutterAsset(String key)                                 | Future<void>      | 加载pubspec.yaml文件中指定的Flutter资源                      | function | yes          |
| loadHtmlString(String html, {String? baseUrl})               | Future<void>      | 加载提供的HTML字符串                                         | function | yes          |
| loadRequest(Uri uri, { [LoadRequestMethod](#LoadRequestMethod) method = LoadRequestMethod.get,  Map<String, String> headers = const <String, String>{}, Uint8List? body}) | Future<void>      | 发出特定的HTTP请求并在Web视图中加载响应                      | function | yes          |
| currentUrl()                                                 | Future<String?>   | 返回WebView正在显示的当前URL                                 | function | yes          |
| canGoBack()                                                  | Future<bool>      | 检查是否有历史记录项                                         | function | yes          |
| canGoForward()                                               | Future<bool>      | 检查是否有转发历史记录项                                     | function | yes          |
| goBack()                                                     | Future<void>      | 回到这个WebView的历史                                        | function | yes          |
| goForward()                                                  | Future<void>      | 在这个WebView的历史中前进                                    | function | yes          |
| reload()                                                     | Future<void>      | 重新加载当前URL                                              | function | yes          |
| setNavigationDelegate([NavigationDelegate](#NavigationDelegate ) delegate) | Future<void>      | 设置包含以下回调方法的[NavigationDelegate]                   | function | yes          |
| clearCache()                                                 | Future<void>      | 清除WebView使用的所有缓存                                    | function | yes          |
| clearLocalStorage()                                          | Future<void>      | 清除WebView使用的本地存储                                    | function | yes          |
| runJavaScript(String javaScript)                             | Future<void>      | 在当前页面的上下文中运行给定的JavaScript                     | function | yes          |
| runJavaScriptReturningResult(String javaScript)              | Future<Object>    | 在当前页面的上下文中运行给定的JavaScript，并返回结果         | function | yes          |
| addJavaScriptChannel(String name, {required void Function(JavaScriptMessage) onMessageReceived}) | Future<void>      | 将新的JavaScript频道添加到已启用的频道集中                   | function | yes          |
| removeJavaScriptChannel(String javaScriptChannelName)        | Future<void>      | 从已启用的频道集中删除具有匹配名称的JavaScript频道           | function | yes          |
| getTitle()                                                   | Future<String?>   | 当前加载页面的标题                                           | function | yes          |
| scrollTo(int x, int y)                                       | Future<void>      | 设置此视图的滚动位置                                         | function | yes          |
| scrollBy(int x, int y)                                       | Future<void>      | 移动此视图的滚动位置                                         | function | yes          |
| getScrollPosition()                                          | Future<Offset>    | 返回此视图的当前滚动位置                                     | function | yes          |
| enableZoom(bool enabled)                                     | Future<void>      | 是否支持使用屏幕上的缩放控件和手势进行缩放                   | function | yes          |
| setBackgroundColor(Color color)                              | Future<void>      | 设置此视图的当前背景颜色                                     | function | yes          |
| setJavaScriptMode([JavaScriptMode](#JavaScriptMode ) javaScriptMode) | Future<void>      | 设置WebView使用的JavaScript执行模式                          | function | yes          |
| setUserAgent(String? userAgent)                              | Future<void>      | 设置用于HTTP“User-Agent:”请求标头的值                        | function | yes          |
| setOnConsoleMessage(void Function([JavaScriptConsoleMessage](#JavaScriptConsoleMessage ) message) onConsoleMessage) | Future<void>      | 设置一个回调，通知主机应用程序写入JavaScript控制台的任何日志消息 | function | yes          |
| setOnJavaScriptAlertDialog(Future<void> Function([JavaScriptAlertDialogRequest](#JavaScriptAlertDialogRequest ) request) onJavaScriptAlertDialog) | Future<void>      | 设置一个回调，通知宿主应用程序网页要显示JavaScript alert（）对话框 | function | yes          |
| setOnJavaScriptConfirmDialog(Future<bool> Function([JavaScriptConfirmDialogRequest](#JavaScriptConfirmDialogRequest ) request) onJavaScriptConfirmDialog) | Future<void>      | 设置一个回调，通知宿主应用程序网页要显示JavaScript confirm（）对话框 | function | yes          |
| setOnJavaScriptTextInputDialog(Future<String> Function([JavaScriptTextInputDialogRequest](#JavaScriptTextInputDialogRequest) request) onJavaScriptTextInputDialog) | Future<void>      | 设置一个回调，通知宿主应用程序网页要显示JavaScript prompt（）对话框 | function | yes          |
| getUserAgent()                                               | Future<String?>   | 获取用于HTTP“User-Agent:”请求标头的值                        | function | yes          |

### NavigationDelegate

| Name                       | Description                                        | Type     | ohos Support |
| -------------------------- | -------------------------------------------------- | -------- | ------------ |
| fromPlatformCreationParams | 根据特定平台的创建参数构造一个[NavigationDelegate] | function | yes          |
| fromPlatform               | 从特定的平台实现构造一个[NavigationDelegate]       | function | yes          |

### HttpAuthRequest

| Name                                                         | return       | Description                                        | Type     | ohos Support |
| ------------------------------------------------------------ | ------------ | -------------------------------------------------- | -------- | ------------ |
| onProceed([WebViewCredential](#WebViewCredential ) credential) | Future<void> | 根据特定平台的创建参数构造一个[NavigationDelegate] | function | yes          |
| onCancel()                                                   | Future<void> | 从特定的平台实现构造一个[NavigationDelegate]       | function | yes          |
| host                                                         |              | The host requiring authentication.                 | String   | yes          |
| realm                                                        |              | The realm requiring authentication.                | String   | yes          |

### JavaScriptAlertDialogRequest

| Name    | Description                                | Type   | ohos Support |
| ------- | ------------------------------------------ | ------ | ------------ |
| message | The message to be displayed in the window. | String | yes          |
| url     | The URL of the page requesting the dialog. | String | yes          |

### JavaScriptConfirmDialogRequest

| Name    | Description                                | Type   | ohos Support |
| ------- | ------------------------------------------ | ------ | ------------ |
| message | The message to be displayed in the window. | String | yes          |
| url     | The URL of the page requesting the dialog. | String | yes          |

### JavaScriptConsoleMessage

| Name    | Description                               | Type   | ohos Support |
| ------- | ----------------------------------------- | ------ | ------------ |
| level   | The severity of a JavaScript log message. | String | yes          |
| message | The message written to the console.       | String | yes          |

### JavaScriptMessage

| Name    | Description                                                  | Type   | ohos Support |
| ------- | ------------------------------------------------------------ | ------ | ------------ |
| message | The contents of the message that was sent by the JavaScript code. | String | yes          |

### JavaScriptTextInputDialogRequest

| Name        | Description                                          | Type    | ohos Support |
| ----------- | ---------------------------------------------------- | ------- | ------------ |
| message     | The message to be displayed in the window.           | String  | yes          |
| url         | The URL of the page requesting the dialog.           | String  | yes          |
| defaultText | The initial text to display in the text entry field. | String? | yes          |

### NavigationRequest

| Name        | Description                                                  | Type   | ohos Support |
| ----------- | ------------------------------------------------------------ | ------ | ------------ |
| url         | The URL of the pending navigation request.                   | String | yes          |
| isMainFrame | Indicates whether the request was made in the web site's main frame or a subframe. | bool   | yes          |

### PlatformWebViewController

| Name                                                         | return                                                  | Description                                                  | Type                                    | ohos Support |
| ------------------------------------------------------------ | ------------------------------------------------------- | ------------------------------------------------------------ | --------------------------------------- | ------------ |
| [PlatformWebViewControllerCreationParams](#PlatformWebViewControllerCreationParams) | [PlatformWebViewController](#PlatformWebViewController) | The parameters used to initialize the [PlatformWebViewController]. | PlatformWebViewControllerCreationParams | yes          |
| loadFile(String absoluteFilePath)                            | Future<void>                                            | Throws an ArgumentError if the [absoluteFilePath] does not exist. | function                                | yes          |
| loadFlutterAsset(String key)                                 | Future<void>                                            | Loads the Flutter asset specified in the pubspec.yaml file.  | function                                | yes          |
| loadHtmlString(String html, {String? baseUrl})               | Future<void>                                            | Loads the supplied HTML string.                              | function                                | yes          |
| loadRequest([LoadRequestParams](#LoadRequestParams) params)  | Future<void>                                            | Makes a specific HTTP request ands loads the response in the webview. | function                                | yes          |
| currentUrl()                                                 | Future<void>                                            | Accessor to the current URL that the WebView is displaying.  | function                                | yes          |
| canGoBack()                                                  | Future<bool>                                            | 检查是否有历史记录项                                         | function                                | yes          |
| canGoForward()                                               | Future<bool>                                            | 检查是否有转发历史记录项                                     | function                                | yes          |
| goBack()                                                     | Future<void>                                            | 回到这个WebView的历史                                        | function                                | yes          |
| goForward()                                                  | Future<void>                                            | 在这个WebView的历史中前进                                    | function                                | yes          |
| reload()                                                     | Future<void>                                            | 重新加载当前URL                                              | function                                | yes          |
| clearCache()                                                 | Future<void>                                            | 清除WebView使用的所有缓存                                    | function                                | yes          |
| clearLocalStorage()                                          | Future<void>                                            | 清除WebView使用的本地存储                                    | function                                | yes          |
| setPlatformNavigationDelegate([PlatformNavigationDelegate](#PlatformNavigationDelegate ) handler) | Future<void>                                            | Sets the [PlatformNavigationDelegate] containing the callback methods that are called during navigation events. | function                                | yes          |
| runJavaScript(String javaScript)                             | Future<void>                                            | 在当前页面的上下文中运行给定的JavaScript                     | function                                | yes          |
| runJavaScriptReturningResult(String javaScript)              | Future<Object>                                          | 在当前页面的上下文中运行给定的JavaScript，并返回结果         | function                                | yes          |
| addJavaScriptChannel(String name, {required void Function(String  JavaScriptMessage) onMessageReceived}) | Future<void>                                            | 将新的JavaScript频道添加到已启用的频道集中                   | function                                | yes          |
| removeJavaScriptChannel(String javaScriptChannelName)        | Future<void>                                            | 从已启用的频道集中删除具有匹配名称的JavaScript频道           | function                                | yes          |
| getTitle()                                                   | Future<String?>                                         | 当前加载页面的标题                                           | function                                | yes          |
| scrollTo(int x, int y)                                       | Future<void>                                            | 设置此视图的滚动位置                                         | function                                | yes          |
| scrollBy(int x, int y)                                       | Future<void>                                            | 移动此视图的滚动位置                                         | function                                | yes          |
| getScrollPosition()                                          | Future<Offset>                                          | 返回此视图的当前滚动位置                                     | function                                | yes          |
| enableZoom(bool enabled)                                     | Future<void>                                            | 是否支持使用屏幕上的缩放控件和手势进行缩放                   | function                                | yes          |
| setBackgroundColor(Color color)                              | Future<void>                                            | 设置此视图的当前背景颜色                                     | function                                | yes          |
| setJavaScriptMode([JavaScriptMode](#JavaScriptMode ) javaScriptMode) | Future<void>                                            | 设置WebView使用的JavaScript执行模式                          | function                                | yes          |
| setUserAgent(String? userAgent)                              | Future<void>                                            | 设置用于HTTP“User-Agent:”请求标头的值                        | function                                | yes          |
| setOnPlatformPermissionRequest(void Function(PlatformWebViewPermissionRequest request) onPermissionRequest) | Future<void>                                            | Sets a callback that notifies the host application that web content is requesting permission to access the specified resources. | function                                | yes          |
| setOnConsoleMessage(void Function([JavaScriptConsoleMessage](#JavaScriptConsoleMessage ) message) onConsoleMessage) | Future<void>                                            | 设置一个回调，通知主机应用程序写入JavaScript控制台的任何日志消息 | function                                | yes          |
| setOnScrollPositionChange(void Function(ScrollPositionChange scrollPositionChange)? onScrollPositionChange) | Future<void>                                            | Sets the listener for content offset changes.                | function                                | yes          |
| setOnJavaScriptAlertDialog(Future<void> Function([JavaScriptAlertDialogRequest](#JavaScriptAlertDialogRequest ) request) onJavaScriptAlertDialog) | Future<void>                                            | 设置一个回调，通知宿主应用程序网页要显示JavaScript alert（）对话框 | function                                | yes          |
| setOnJavaScriptConfirmDialog(Future<bool> Function([JavaScriptConfirmDialogRequest](#JavaScriptConfirmDialogRequest ) request) onJavaScriptConfirmDialog) | Future<void>                                            | 设置一个回调，通知宿主应用程序网页要显示JavaScript confirm（）对话框 | function                                | yes          |
| setOnJavaScriptTextInputDialog(Future<String> Function([JavaScriptTextInputDialogRequest](#JavaScriptTextInputDialogRequest) request) onJavaScriptTextInputDialog) | Future<void>                                            | 设置一个回调，通知宿主应用程序网页要显示JavaScript prompt（）对话框 | function                                | yes          |
| getUserAgent()                                               | Future<String?>                                         | 获取用于HTTP“User-Agent:”请求标头的值                        | function                                | yes          |

### PlatformWebViewControllerCreationParams

### PlatformNavigationDelegateCreationParams

### PlatformWebViewPermissionRequest

| Name  | return       | Description                                     | Type                          | ohos Support |
| ----- | ------------ | ----------------------------------------------- | ----------------------------- | ------------ |
| types |              | All resources access has been requested for.    | WebViewPermissionResourceType | yes          |
| grant | Future<void> | Grant permission for the requested resource(s). | function                      | yes          |
| deny  | Future<void> | Deny permission for the requested resource(s).  | function                      | yes          |

### LoadRequestParams

| Name    | Description                           | Type                | ohos Support |
| ------- | ------------------------------------- | ------------------- | ------------ |
| uri     | URI for the request.                  | Uri                 | yes          |
| method  | HTTP method used to make the request. | LoadRequestMethod   | yes          |
| headers | Headers for the request.              | Map<String, String> | yes          |
| body    | HTTP body for the request.            | Uint8List?          | yes          |

### PlatformNavigationDelegate

| Name    | Description                           | Type                | ohos Support |
| ------- | ------------------------------------- | ------------------- | ------------ |
| params  | URI for the request.                  | Uri                 | yes          |
| method  | HTTP method used to make the request. | LoadRequestMethod   | yes          |
| headers | Headers for the request.              | Map<String, String> | yes          |
| body    | HTTP body for the request.            | Uint8List?          | yes          |

### WebViewPermissionRequest

| Name     | return       | Description                                                  | Type                             | ohos Support |
| -------- | ------------ | ------------------------------------------------------------ | -------------------------------- | ------------ |
| platform |              | Implementation of [PlatformWebViewPermissionRequest] for the current platform | PlatformWebViewPermissionRequest | yes          |
| types    |              | All resources access has been requested for.                 | WebViewPermissionResourceType    | yes          |
| grant()  | Future<void> | Grant permission for the requested resource(s).              | function                         | yes          |
| deny()   | Future<void> | Deny permission for the requested resource(s).               | function                         | yes          |

### PlatformWebViewWidgetCreationParams

| Name               | Description                                                  | Type                                       | ohos Support |
| ------------------ | ------------------------------------------------------------ | ------------------------------------------ | ------------ |
| key                | IControls how one widget replaces another widget in the tree. | String                                     | yes          |
| controller         | The [PlatformWebViewController] that allows controlling the native web | PlatformWebViewController                  | yes          |
| layoutDirection    | The layout direction to use for the embedded WebView.        | TextDirection                              | yes          |
| gestureRecognizers | The `gestureRecognizers` specifies which gestures should be consumed by the web view. | Set<Factory<OneSequenceGestureRecognizer>> | yes          |

### UrlChange

| Name | Description                  | Type    | ohos Support |
| ---- | ---------------------------- | ------- | ------------ |
| url  | The new url of the web view. | String? | yes          |

### WebResourceError

| Name        | Description                                                  | Type   | ohos Support |
| ----------- | ------------------------------------------------------------ | ------ | ------------ |
| errorCode   | The integer code of the error (e.g. [WebViewClient.errorAuthentication]. | int    | yes          |
| description | Describes the error.                                         | String | yes          |

### WebViewCookie

| Name       | Description                     | Type   | ohos Support |
| ---------- | ------------------------------- | ------ | ------------ |
| name       | The cookie-name of the cookie.  | String | yes          |
| value      | The cookie-value of the cookie. | String | yes          |
| domain     | The domain-value of the cookie. | String | yes          |
| path = '/' | The path-value of the cookie.   | String | yes          |

### WebViewCredential

| Name     | Description    | Type   | ohos Support |
| -------- | -------------- | ------ | ------------ |
| user     | The user name. | String | yes          |
| password | The password.  | String | yes          |

### WebViewPermissionResourceType

| Name                                     | Description                            | Type  | ohos Support |
| ---------------------------------------- | -------------------------------------- | ----- | ------------ |
| WebViewPermissionResourceType.camera     | A media device that can capture video. | enums | yes          |
| WebViewPermissionResourceType.microphone | A media device that can capture audio. | enums | yes          |

### WebViewWidget

| Name            | Description               | Type              | ohos Support |
| --------------- | ------------------------- | ----------------- | ------------ |
| controller      | 控制宿主平台提供的WebView | WebViewController | yes          |
| layoutDirection | 布局方向                  | TextDirection     | yes          |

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

## 5. 遗留问题

无

## 6. 其他

## 7. 开源协议

本项目基于 [BSD-3-Clause](./LICENSE) ，请自由地享受和参与开源。



> 模板版本: v0.0.1
