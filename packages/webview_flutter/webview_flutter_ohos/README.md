> Template version: v0.0.1

<p align="center">
  <h1 align="center"> <code>webview_flutter</code> </h1>
</p>



This project is based on [webview_flutter_android@3.15.0](https://pub.dev/packages/webview_flutter_android/versions/3.15.0).

## 1. Installation and Usage

### 1.1 Installation

Go to the project directory and add the following dependencies in pubspec.yaml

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

Execute Command

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 Usage

For use cases [ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/tree/br_3.7.12-ohos-1.1.1/packages/webview_flutter/webview_flutter_ohos/example/lib/main.dart)

## 2. Constraints

### 2.1 Compatibility

This document is verified based on the following versions:

1. Flutter: 3.7.12-ohos-1.1.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

## 3. Properties

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

### WebViewWidget

| Name            | Description                                       | Type              | ohos Support |
| --------------- | ------------------------------------------------- | ----------------- | ------------ |
| controller      | Controls a WebView provided by the host platform. | WebViewController | yes          |
| layoutDirection | layoutDirection                                   | TextDirection     | yes          |

### JavaScriptMode

| Name                        | Description                             | Type | ohos Support |
| --------------------------- | --------------------------------------- | ---- | ------------ |
| JavaScriptMode.disabled     | JavaScript execution is disabled.       | enum | yes          |
| JavascriptMode.unrestricted | JavaScript execution is not restricted. | enum | yes          |

### JavaScriptLogLevel

| Name                       | Description                                                  | Type | ohos Support |
| -------------------------- | ------------------------------------------------------------ | ---- | ------------ |
| JavaScriptLogLevel.error   | Indicates an error message was logged via an "error" event of the `console.error` method. | enum | yes          |
| JavaScriptLogLevel.warning | Indicates a warning message was logged using the `console.warning`  method. | enum | yes          |
| JavaScriptLogLevel.debug   | Indicates a debug message was logged using the `console.debug` method. | enum | yes          |
| JavaScriptLogLevel.info    | Indicates an informational message was logged using the `console.info` method. | enum | yes          |
| JavaScriptLogLevel.log     | Indicates a log message was logged using the `console.log` method. | enum | yes          |

### LoadRequestMethod

| Name                   | Description       | Type | ohos Support |
| ---------------------- | ----------------- | ---- | ------------ |
| LoadRequestMethod.get  | HTTP GET method.  | enum | yes          |
| LoadRequestMethod.post | HTTP POST method. | enum | yes          |

### NavigationDecision

| Name                        | Description                               | Type | ohos Support |
| --------------------------- | ----------------------------------------- | ---- | ------------ |
| NavigationDecision.prevent  | Prevent the navigation from taking place. | enum | yes          |
| NavigationDecision.navigate | Allow the navigation to take place.       | enum | yes          |

### WebResourceErrorType

| Name                                                   | Description                                               | Type | ohos Support |
| ------------------------------------------------------ | --------------------------------------------------------- | ---- | ------------ |
| WebResourceErrorType.authentication                    | User authentication failed on server.                     | enum | yes          |
| WebResourceErrorType.badUrl                            | Malformed URL.                                            | enum | yes          |
| WebResourceErrorType.connect                           | Failed to connect to the server.                          | enum | yes          |
| WebResourceErrorType.failedSslHandshake                | Failed to perform SSL handshake.                          | enum | yes          |
| WebResourceErrorType.file                              | Generic file error.                                       | enum | yes          |
| WebResourceErrorType.fileNotFound                      | File not found.                                           | enum | yes          |
| WebResourceErrorType.hostLookup                        | Server or proxy hostname lookup failed.                   | enum | yes          |
| WebResourceErrorType.io                                | Failed to read or write to the server.                    | enum | yes          |
| WebResourceErrorType.proxyAuthentication               | User authentication failed on proxy.                      | enum | yes          |
| WebResourceErrorType.redirectLoop                      | Too many redirects.                                       | enum | yes          |
| WebResourceErrorType.timeout                           | Connection timed out.                                     | enum | yes          |
| WebResourceErrorType.tooManyRequests                   | Too many requests during this load.                       | enum | yes          |
| WebResourceErrorType.unknown                           | Generic error.                                            | enum | yes          |
| WebResourceErrorType.unsafeResource                    | Resource load was canceled by Safe Browsing.              | enum | yes          |
| WebResourceErrorType.unsupportedAuthScheme             | Unsupported authentication scheme (not basic or digest).  | enum | yes          |
| WebResourceErrorType.unsupportedScheme                 | Unsupported URI scheme.                                   | enum | yes          |
| WebResourceErrorType.webContentProcessTerminated       | The web content process was terminated.                   | enum | yes          |
| WebResourceErrorType.webViewInvalidated                | The web view was invalidated.                             | enum | yes          |
| WebResourceErrorType.javaScriptExceptionOccurred       | A JavaScript exception occurred.                          | enum | yes          |
| WebResourceErrorType.javaScriptResultTypeIsUnsupported | The result of JavaScript execution could not be returned. | enum | yes          |

## 4. API

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

| Name                                       | Description                                                  | Type     | ohos Support |
| ------------------------------------------ | ------------------------------------------------------------ | -------- | ------------ |
| HttpAuthRequest                            | Defines the parameters of a pending HTTP authentication request received by the webview through a [HttpAuthRequestCallback]. | class    | yes          |
| JavaScriptAlertDialogRequest               | Defines the parameters that support `PlatformWebViewController.setOnJavaScriptAlertDialog`. | class    | yes          |
| JavaScriptConfirmDialogRequest             | Defines the parameters that support `PlatformWebViewController.setOnJavaScriptConfirmDialog`. | class    | yes          |
| JavaScriptConsoleMessage                   | Represents a console message written to the JavaScript console. | class    | yes          |
| JavaScriptMessage                          | A message that was sent by JavaScript code running in a [WebView]. | class    | yes          |
| JavaScriptTextInputDialogRequest           | Defines the parameters that support `PlatformWebViewController.setOnJavaScriptTextInputDialog`. | class    | yes          |
| NavigationRequest                          | Defines the parameters of the pending navigation callback.   | class    | yes          |
| NavigationRequestCallback                  | Signature for callbacks that report a pending navigation request. | function | yes          |
| PageEventCallback                          | Signature for callbacks that report page events triggered by the native web view. | function | yes          |
| PlatformNavigationDelegateCreationParams   | Object specifying creation parameters for creating a [PlatformNavigationDelegate]. | class    | yes          |
| PlatformWebViewControllerCreationParams    | Interface for a platform implementation of a web view controller. | class    | yes          |
| PlatformWebViewCookieManagerCreationParams | Object specifying creation parameters for creating a [PlatformWebViewCookieManager]. | class    | yes          |
| PlatformWebViewPermissionRequest           | Permissions request when web content requests access to protected resources. | class    | yes          |
| PlatformWebViewWidgetCreationParams        | Object specifying creation parameters for creating a [WebViewWidgetDelegate]. | class    | yes          |
| ProgressCallback                           | Signature for callbacks that report loading progress of a page. | function | yes          |
| UrlChange                                  | Details of the change to a web view's url.                   | class    | yes          |
| WebResourceError                           | Error returned in `WebView.onWebResourceError` when a web resource loading error has occurred. | class    | yes          |
| WebResourceErrorCallback                   | Signature for callbacks that report a resource loading error. | function | yes          |
| WebViewCookie                              | A cookie that can be set globally for all web views          | class    | yes          |
| WebViewCredential                          | Defines the response parameters of a pending [HttpAuthRequest] received by the webview. | class    | yes          |
| WebViewPermissionResourceType              | Types of resources that can require permissions.             | class    | yes          |
| WebViewPlatform                            | Interface for a platform implementation of a WebView.        | class    | yes          |

### WebViewController

| Name                           | Description                                                  | Type     | ohos Support |
| ------------------------------ | ------------------------------------------------------------ | -------- | ------------ |
| fromPlatformCreationParams     | Constructs a [WebViewController] from creation params for a specific | function | yes          |
| fromPlatform                   | Constructs a [WebViewController] from a specific platform implementation. | function | yes          |
| loadFile                       | Loads the file located on the specified [absoluteFilePath].  | function | yes          |
| loadFlutterAsset               | Loads the Flutter asset specified in the pubspec.yaml file.  | function | yes          |
| loadHtmlString                 | Loads the supplied HTML string.                              | function | yes          |
| loadRequest                    | Makes a specific HTTP request and loads the response in the webview. | function | yes          |
| currentUrl                     | Returns the current URL that the WebView is displaying.      | function | yes          |
| canGoBack                      | Checks whether there's a back history item.                  | function | yes          |
| canGoForward                   | Checks whether there's a forward history item.               | function | yes          |
| goBack                         | Goes back in the history of this WebView.                    | function | yes          |
| goForward                      | Goes forward in the history of this WebView.                 | function | yes          |
| reload                         | Reloads the current URL.                                     | function | yes          |
| setNavigationDelegate          | Sets the [NavigationDelegate] containing the callback methods that are | function | yes          |
| clearCache                     | Clears all caches used by the WebView.                       | function | yes          |
| clearLocalStorage              | Clears the local storage used by the WebView.                | function | yes          |
| runJavaScript                  | Runs the given JavaScript in the context of the current page. | function | yes          |
| runJavaScriptReturningResult   | Runs the given JavaScript in the context of the current page, and returns the result. | function | yes          |
| addJavaScriptChannel           | Adds a new JavaScript channel to the set of enabled channels. | function | yes          |
| removeJavaScriptChannel        | Removes the JavaScript channel with the matching name from the set of enabled channels. | function | yes          |
| getTitle                       | The title of the currently loaded page.                      | function | yes          |
| scrollTo                       | Sets the scrolled position of this view.                     | function | yes          |
| scrollBy                       | Moves the scrolled position of this view.                    | function | yes          |
| getScrollPosition              | Returns the current scroll position of this view.            | function | yes          |
| enableZoom                     | Whether to support zooming using the on-screen zoom controls and gestures. | function | yes          |
| setBackgroundColor             | Sets the current background color of this view.              | function | yes          |
| setJavaScriptMode              | Sets the JavaScript execution mode to be used by the WebView. | function | yes          |
| setUserAgent                   | Sets the value used for the HTTP `User-Agent:` request header. | function | yes          |
| setOnConsoleMessage            | Sets a callback that notifies the host application on any log messages written to the JavaScript console. | function | yes          |
| setOnJavaScriptAlertDialog     | Sets a callback that notifies the host application that the web page wants to display a JavaScript alert() dialog. | function | yes          |
| setOnJavaScriptConfirmDialog   | Sets a callback that notifies the host application that the web page wants to display a JavaScript confirm() dialog. | function | yes          |
| setOnJavaScriptTextInputDialog | Sets a callback that notifies the host application that the web page wants to display a JavaScript prompt() dialog. | function | yes          |
| getUserAgent                   | Gets the value used for the HTTP `User-Agent:` request header. | function | yes          |

### NavigationDelegate

| Name                       | Description                                                  | Type     | ohos Support |
| -------------------------- | ------------------------------------------------------------ | -------- | ------------ |
| fromPlatformCreationParams | Constructs a [NavigationDelegate] from creation params for a specific platform | function | yes          |
| fromPlatform               | Constructs a [NavigationDelegate] from a specific platform implementation. | function | yes          |

## 5. Known Issues

not

## 6. Others

## 7. License

This project is licensed under  [BSD-3-Clause](https://gitcode.com/openharmony-tpc/flutter_packages/blob/br_3.7.12-ohos-1.1.1/packages/webview_flutter/webview_flutter_ohos/LICENSE) .

