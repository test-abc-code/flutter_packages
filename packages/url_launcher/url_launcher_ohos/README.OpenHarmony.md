> 模板版本: v0.0.1

<p align="center">
  <h1 align="center"> <code>url_launcher</code> </h1>
</p>

This project is based on [url_launcher@6.1.12](https://pub.dev/packages/url_launcher/versions/6.1.12) 开发。

## 1. Installation and Usage

### 1.1 Installation

Go to the project directory and add the following dependencies in pubspec.yaml

<!-- tabs:start -->

#### pubspec.yaml

```yaml
...

dependencies:
  url_launcher:
   git:
     url: "https://gitcode.com/openharmony-tpc/flutter_packages.git"
     path: "packages/url_launcher/url_launcher"

...
```

Execute Command

```bash
flutter pub get
```

<!-- tabs:end -->

## 2. Constraints

For use cases [packages/url_launcher/url_launcher_ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/url_launcher/url_launcher_ohos/example/lib/main.dart)

## 2. Constraints

### 2.1 Compatibility

This document is verified based on the following versions:

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;
2. Flutter: 3.22.1-ohos-1.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

## 3. Properties

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

### Filters

| Name            | Description  | Type | ohos Support |
|-----------------|--------------|------|-------------|
| PreferredLaunchMode.platformDefault    | Leaves the decision of how to launch the URL to the platform | enum | yes  |
| PreferredLaunchMode.inAppWebView | Loads the URL in an in-app web view | enum | yes  |
| PreferredLaunchMode.externalApplication  | Passes the URL to the OS to be handled by another application. | enum | yes  |
| PreferredLaunchMode.externalNonBrowserApplication  | Passes the URL to the OS to be handled by another non-browser application. | enum | yes  |


### Parameters

| Name               | Description  | Type      | ohos Support |
|--------------------|-------------------------|-------------------------|-------------------|
| url                | Jump address | String   | yes               |
| useSafariVC        | Whether or not to open the URL in the Safari view controller   | bool  | yes              |
| useWebView         | If set to null or false, open the URL in the device's default browser; otherwise, launch the URL in the WebView. | bool     | yes     |
| enableJavaScript   | If set to true, JavaScript is enabled in the WebView | bool  | yes       | 
| enableDomStorage   | When this value is set to true, the WebView enables DOM storage | bool    | yes       | 
| universalLinksOnly | Used to control whether web pages are opened only through Universal Links  | bool    | yes       |
| headers            | The request header parameter when opening a URL on a web page | Map<String, String> headers             | yes       |
| webOnlyWindowName  | Set the window title | String?            | yes       | 
| options            | The type of argument when launchUrl is called | LaunchOptions | yes       | 

## 4. API

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

| Name  | Description  | Type       | ohos Support |
|---------------------|-------|----------|--------------------|
| canLaunch | Returns `true` if this platform is able to launch [url].   | function  | yes               |
| launch    | Passes [url] to the underlying platform for handling. | function   | yes               |
| launchUrl | Passes [url] to the underlying platform for handling. | function  | yes               |
| closeWebView | Closes the WebView, if one was opened earlier by [launch]. | function | yes               |

## 5. Known Issues

- [ ]  Ohos does not support jumping to the App Store at this time: [issue#14](https://gitcode.com/openharmony-sig/fluttertpc_file_picker/issues/14)

## 6. Others

## 7. License

This project is licensed under [The MIT License (MIT)](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/url_launcher/url_launcher_ohos/LICENSE) 