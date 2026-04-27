/*
 * Copyright (c) 2023 Hunan OpenValley Digital Industry Development Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/src/ohos_webview.g.dart',
    dartTestOut: 'test/test_ohos_webview.g.dart',
    dartOptions: DartOptions(
      copyrightHeader: <String>[
        'Copyright (c) 2023 Hunan OpenValley Digital Industry Development Co., Ltd.',
        'Licensed under the Apache License, Version 2.0 (the "License");',
        'you may not use this file except in compliance with the License.',
        'You may obtain a copy of the License at',
        '',
        '    http://www.apache.org/licenses/LICENSE-2.0',
        '',
        'Unless required by applicable law or agreed to in writing, software',
        'distributed under the License is distributed on an "AS IS" BASIS,',
        'WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.',
        'See the License for the specific language governing permissions and',
        'limitations under the License.',
      ],
    ),
  ),
)
@HostApi(dartHostTestHandler: 'TestInstanceManagerHostApi')
abstract class InstanceManagerHostApi {
  void clear();
}

enum FileChooserMode { open, openMultiple, save }

enum ConsoleMessageLevel { debug, error, log, tip, warning, unknown }

class WebResourceRequestData {
  WebResourceRequestData({
    required this.url,
    required this.isForMainFrame,
    this.isRedirect,
    required this.hasGesture,
    required this.method,
    required this.requestHeaders,
  });

  String url;
  bool isForMainFrame;
  bool? isRedirect;
  bool hasGesture;
  String method;
  Map<String?, String?> requestHeaders;
}

class WebResourceResponseData {
  WebResourceResponseData(this.statusCode);

  int statusCode;
}

class WebResourceErrorData {
  WebResourceErrorData(this.errorCode, this.description);

  int errorCode;
  String description;
}

class WebViewPoint {
  WebViewPoint(this.x, this.y);

  int x;
  int y;
}

class ConsoleMessage {
  late int lineNumber;
  late String message;
  late ConsoleMessageLevel level;
  late String sourceId;
}

@HostApi(dartHostTestHandler: 'TestOhosObjectHostApi')
abstract class OhosObjectHostApi {
  void dispose(int identifier);
}

@FlutterApi()
abstract class OhosObjectFlutterApi {
  void dispose(int identifier);
}

@HostApi(dartHostTestHandler: 'TestCookieManagerHostApi')
abstract class CookieManagerHostApi {
  void attachInstance(int instanceIdentifier);
  void setCookie(int identifier, String url, String value);
  @async
  bool removeAllCookies(int identifier);
  void setAcceptThirdPartyCookies(
    int identifier,
    int webViewIdentifier,
    bool accept,
  );
}

@HostApi(dartHostTestHandler: 'TestWebViewHostApi')
abstract class WebViewHostApi {
  void create(int instanceId);
  void loadData(
    int instanceId,
    String data,
    String? mimeType,
    String? encoding,
  );
  void loadDataWithBaseUrl(
    int instanceId,
    String? baseUrl,
    String data,
    String? mimeType,
    String? encoding,
    String? historyUrl,
  );
  void loadUrl(int instanceId, String url, Map<String, String> headers);
  void postUrl(int instanceId, String url, Uint8List data);
  String? getUrl(int instanceId);
  bool canGoBack(int instanceId);
  bool canGoForward(int instanceId);
  void goBack(int instanceId);
  void goForward(int instanceId);
  void reload(int instanceId);
  void clearCache(int instanceId, bool includeDiskFiles);
  @async
  String? evaluateJavascript(int instanceId, String javascriptString);
  String? getTitle(int instanceId);
  void scrollTo(int instanceId, int x, int y);
  void scrollBy(int instanceId, int x, int y);
  int getScrollX(int instanceId);
  int getScrollY(int instanceId);
  WebViewPoint getScrollPosition(int instanceId);
  void setWebContentsDebuggingEnabled(bool enabled);
  void setWebViewClient(int instanceId, int webViewClientInstanceId);
  void addJavaScriptChannel(int instanceId, int javaScriptChannelInstanceId);
  void removeJavaScriptChannel(int instanceId, int javaScriptChannelInstanceId);
  void setDownloadListener(int instanceId, int? listenerInstanceId);
  void setWebChromeClient(int instanceId, int? clientInstanceId);
  void setBackgroundColor(int instanceId, int color);
}

@FlutterApi()
abstract class WebViewFlutterApi {
  void create(int identifier);
  void onScrollChanged(
    int webViewInstanceId,
    int left,
    int top,
    int oldLeft,
    int oldTop,
  );
}

@HostApi(dartHostTestHandler: 'TestWebSettingsHostApi')
abstract class WebSettingsHostApi {
  void create(int instanceId, int webViewInstanceId);
  void setDomStorageEnabled(int instanceId, bool flag);
  void setJavaScriptCanOpenWindowsAutomatically(int instanceId, bool flag);
  void setSupportMultipleWindows(int instanceId, bool support);
  void setJavaScriptEnabled(int instanceId, bool flag);
  void setUserAgentString(int instanceId, String? userAgentString);
  void setMediaPlaybackRequiresUserGesture(int instanceId, bool require);
  void setSupportZoom(int instanceId, bool support);
  void setLoadWithOverviewMode(int instanceId, bool overview);
  void setUseWideViewPort(int instanceId, bool use);
  void setDisplayZoomControls(int instanceId, bool enabled);
  void setBuiltInZoomControls(int instanceId, bool enabled);
  void setAllowFileAccess(int instanceId, bool enabled);
  void setTextZoom(int instanceId, int textZoom);
  void setBackgroundColor(int instanceId, int color);
  void setAllowFullScreenRotate(int instanceId, bool enabled);
  String getUserAgentString(int instanceId);
}

@HostApi(dartHostTestHandler: 'TestJavaScriptChannelHostApi')
abstract class JavaScriptChannelHostApi {
  void create(int instanceId, String channelName);
}

@FlutterApi()
abstract class JavaScriptChannelFlutterApi {
  void postMessage(int instanceId, String message);
}

@HostApi(dartHostTestHandler: 'TestWebViewClientHostApi')
abstract class WebViewClientHostApi {
  void create(int instanceId);
  void setSynchronousReturnValueForShouldOverrideUrlLoading(
    int instanceId,
    bool value,
  );
}

@FlutterApi()
abstract class WebViewClientFlutterApi {
  void onPageStarted(int instanceId, int webViewInstanceId, String url);
  void onPageFinished(int instanceId, int webViewInstanceId, String url);
  void onReceivedHttpError(
    int instanceId,
    int webViewInstanceId,
    WebResourceRequestData request,
    WebResourceResponseData response,
  );
  void onReceivedRequestError(
    int instanceId,
    int webViewInstanceId,
    WebResourceRequestData request,
    WebResourceErrorData error,
  );
  void onReceivedError(
    int instanceId,
    int webViewInstanceId,
    int errorCode,
    String description,
    String failingUrl,
  );
  void requestLoading(
    int instanceId,
    int webViewInstanceId,
    WebResourceRequestData request,
  );
  void urlLoading(int instanceId, int webViewInstanceId, String url);
  void doUpdateVisitedHistory(
    int instanceId,
    int webViewInstanceId,
    String url,
    bool isReload,
  );
  void onReceivedHttpAuthRequest(
    int instanceId,
    int webViewInstanceId,
    int httpAuthHandlerInstanceId,
    String host,
    String realm,
  );
}

@HostApi(dartHostTestHandler: 'TestDownloadListenerHostApi')
abstract class DownloadListenerHostApi {
  void create(int instanceId);
}

@FlutterApi()
abstract class DownloadListenerFlutterApi {
  void onDownloadStart(
    int instanceId,
    String url,
    String userAgent,
    String contentDisposition,
    String mimetype,
    int contentLength,
  );
}

@HostApi(dartHostTestHandler: 'TestWebChromeClientHostApi')
abstract class WebChromeClientHostApi {
  void create(int instanceId);
  void setSynchronousReturnValueForOnShowFileChooser(
    int instanceId,
    bool value,
  );
  void setSynchronousReturnValueForOnConsoleMessage(int instanceId, bool value);
  void setSynchronousReturnValueForOnJsAlert(int instanceId, bool value);
  void setSynchronousReturnValueForOnJsConfirm(int instanceId, bool value);
  void setSynchronousReturnValueForOnJsPrompt(int instanceId, bool value);
}

@HostApi(dartHostTestHandler: 'TestAssetManagerHostApi')
abstract class FlutterAssetManagerHostApi {
  List<String> list(String path);
  String getAssetFilePathByName(String name);
}

@FlutterApi()
abstract class WebChromeClientFlutterApi {
  void onProgressChanged(int instanceId, int webViewInstanceId, int progress);
  @async
  List<String> onShowFileChooser(
    int instanceId,
    int webViewInstanceId,
    int paramsInstanceId,
  );
  void onPermissionRequest(int instanceId, int requestInstanceId);
  void onShowCustomView(
    int instanceId,
    int viewIdentifier,
    int callbackIdentifier,
  );
  void onHideCustomView(int instanceId);
  void onGeolocationPermissionsShowPrompt(
    int instanceId,
    int paramsInstanceId,
    String origin,
  );
  void onGeolocationPermissionsHidePrompt(int identifier);
  void onConsoleMessage(int instanceId, ConsoleMessage message);
  @async
  void onJsAlert(int instanceId, String url, String message);
  @async
  bool onJsConfirm(int instanceId, String url, String message);
  @async
  String onJsPrompt(
    int instanceId,
    String url,
    String message,
    String defaultValue,
  );
}

@HostApi(dartHostTestHandler: 'TestWebStorageHostApi')
abstract class WebStorageHostApi {
  void create(int instanceId);
  void deleteAllData(int instanceId);
}

@FlutterApi()
abstract class FileChooserParamsFlutterApi {
  void create(
    int instanceId,
    bool isCaptureEnabled,
    List<String> acceptTypes,
    FileChooserMode mode,
    String? filenameHint,
  );
}

@HostApi(dartHostTestHandler: 'TestPermissionRequestHostApi')
abstract class PermissionRequestHostApi {
  void grant(int instanceId, List<String> resources);
  void deny(int instanceId);
}

@FlutterApi()
abstract class PermissionRequestFlutterApi {
  void create(int instanceId, List<String> resources);
}

@HostApi(dartHostTestHandler: 'TestCustomViewCallbackHostApi')
abstract class CustomViewCallbackHostApi {
  void onCustomViewHidden(int identifier);
}

@FlutterApi()
abstract class CustomViewCallbackFlutterApi {
  void create(int identifier);
}

@FlutterApi()
abstract class ViewFlutterApi {
  void create(int identifier);
}

@HostApi(dartHostTestHandler: 'TestGeolocationPermissionsCallbackHostApi')
abstract class GeolocationPermissionsCallbackHostApi {
  void invoke(int instanceId, String origin, bool allow, bool retain);
}

@FlutterApi()
abstract class GeolocationPermissionsCallbackFlutterApi {
  void create(int instanceId);
}

@HostApi(dartHostTestHandler: 'TestHttpAuthHandlerHostApi')
abstract class HttpAuthHandlerHostApi {
  bool useHttpAuthUsernamePassword(int instanceId);
  void cancel(int instanceId);
  void proceed(int instanceId, String username, String password);
}

@FlutterApi()
abstract class HttpAuthHandlerFlutterApi {
  void create(int instanceId);
}
