Aliyun SLS SDK for Dart
==========

| package             | pub                                                                                                                  | likes                                                                                                                | popularity                                                                                                                     | pub points                                                                                                                 |
|---------------------|----------------------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------|
| aliyun_log_dart_sdk | [![pub package](https://img.shields.io/pub/v/aliyun_log_dart_sdk.svg)](https://pub.dev/packages/aliyun_log_dart_sdk) | [![likes](https://img.shields.io/pub/likes/aliyun_log_dart_sdk)](https://pub.dev/packages/aliyun_log_dart_sdk/score) | [![popularity](https://img.shields.io/pub/popularity/aliyun_log_dart_sdk)](https://pub.dev/packages/aliyun_log_dart_sdk/score) | [![pub points](https://img.shields.io/pub/points/aliyun_log_dart_sdk)](https://pub.dev/packages/aliyun_log_dart_sdk/score) |


Aliyun Cloud Log Service (SLS) official plugin supports Android、iOS、OHOS platforms for data collection, with OHOS supporting only armeabi-v7a and arm64-v8a architectures.

#### Usage

- Login [Aliyun Cloud SLS Console](https://sls.console.aliyun.com/lognext/profile),and create or obtain endpoint,project,logstore,AK and other information.
- According [pub.dev](https://pub.dev/packages/aliyun_log_dart_sdk/install)The installation instructions above configure the project.
- Initialize the SLS Dart SDK using endpoint, project, logstore, and other information.

```dart
import 'package:aliyun_log_dart_sdk/aliyun_log_dart_sdk.dart';
  AliyunLogDartSdk? _aliyunLogSdk;

  void _initProducer() async {
    LogProducerConfiguration configuration = LogProducerConfiguration(
        endpoint: 'your endpoint', project: 'your project', logstore: 'your logstore'
    ); // endpoint、project、logstore  Android and iOS support dynamic updates, but currently Not supported on OHOS dynamic updates
    configuration.accessKeyId = 'your access key id';
    configuration.accessKeySecret = 'your access key secret';
    configuration.securityToken = 'your access key token'; // Required when using AK obtained through STS method
    _aliyunLogSdk = AliyunLogDartSdk();
    LogProducerResult result = await _aliyunLogSdk!.initProducer(configuration);
  }

```

##### Send logs
Custom business logs can be reported using the addLog method.
```dart
LogProducerResult code = await _aliyunLogSdk!.addLog({
    'str': 'str value',
    'int': 12,
    'double': 12.12,
    'boolean': true,
    'map': {'key': 'value', 'inntt': 3333},
    'array': ['a1', 'a2'],
    'null': null,
    'content': '中文'
});
```
Only when `code == LogProducerResult.ok` does it indicate that addLog was successful. For other cases,please refer to the subsequent documentation for error code explanations.

##### Configuration Parameters Description
Configuration parameters are defined in the LogProducerConfiguration class:

| Configuration Parameter | Parameter Description | Value Range |
| ---------------------- | ------------------------------------------------ | ------------------------------------------------------------ |
| endpoint               | Entrance to the region where the project is located                           | Typically available on the project overview page. See more details at：[Service entrance](https://help.aliyun.com/document_detail/29008.html)。 |
| project                | Resource management unit of log service                           | [Project Introduction](https://help.aliyun.com/document_detail/48873.html) |
| logstore               | Data collection, storage, and query unit in log services             | [Logstore Introduction](https://help.aliyun.com/document_detail/48874.html) |
| accesskeyId            | Accessing the log service requires the use of an AccessKey for authentication  | [AccessKey Introduction](https://help.aliyun.com/document_detail/28628.html) |
| accessKeySecret        | Accessing the log service requires the use of an AccessKey for authentication  | [AccessKey Introduction](https://help.aliyun.com/document_detail/28628.html) |
| securityToken          | Accessing the log service requires the use of an AccessKey for authentication  | Needed solely for Access Key obtained via STS approac[AccessKey Introduction](https://help.aliyun.com/document_detail/28628.html) |
| debuggable             | Whether to enable debug mode                                 | The default is false, indicating it is turned off. It is recommended to enable it when encountering data collection issues.      |
| connectTimeout         | Network connection timeout (**Not supported on OHOS**)                                 | Default is 10 seconds. Generally, it is not recommended to modify it.                               |
| sendTimeout            | Network send timeout (**Not supported on OHOS**)                                  | Default is 15 seconds. Generally, it is not recommended to modify it.                               |
| ntpTimeOffset          | Device time offset from standard time (**Not supported on OHOS**)                                 | Default is 0 seconds. It is not recommended to modify it. The SDK already supports time correction.          |
| maxLogDelayTime        | Difference between log time and local machine time (**Not supported on OHOS**)                                 | Default is 7 days. If the time difference exceeds this value, the log will be processed based on the dropDelayLog parameter. It is not recommended to modify it. |
| dropDelayLog           | Processing strategy for logs exceeding maxLogDelayTime (**Not supported on OHOS**)            | Default is false, indicating it is not dropped. `__time__` will be reset to the current time.          |
| dropUnauthorizedLog    | Whether to drop authorization failed logs (**Not supported on OHOS**)                          | Default is false, not discarded.                                       |
| source                 | `__source__` Value of the field                 | Default to Android, iOS, OHOS.                                  |
| topic                  | `__topic__` Value of the field                  | Default value is not set.                                        |
| _tags                  | `__tag__:xxx:yyy` Value of the field            | Default value is not set.Needs to be set through the `LogProducerConfiguration.addTag()` or `AliyunLogDartSdk.addTag()` method. |
| packetLogBytes         | Size of each log packet to be sent (**Not supported on OHOS**)                      | Integer, value range from 1 to 5242880, unit in bytes. Default is 1024 * 1024.       |
| packetLogCount         | Maximum number of logs per transmission packet (**Not supported on OHOS**)               | Integer, value range from 1 to 4096, default is 1024.                             |
| packetTimeout          | Timeout period for log packets awaiting transmission,sent immediately when timeout occurs (**Not supported on OHOS**)       | Integer, in milliseconds, default to 3000.                               |
| persistent             | Whether to enable the breakpoint resume feature (**Not supported on OHOS**)         | Default is false. Recommended to enable.        |
| persistentForceFlush   | Whether to force a refresh every time addLog is `addLog`; Suggest opening it in high reliability scenarios. (**Not supported on OHOS**) | Default is false. Generally not recommended to enable, as it may have some impact on performance.         |
| persistentFilePath     | Breakpoint resume binlog cache path (**Not supported on OHOS**)                         | Default is an empty string. The configured path must exist, and the paths corresponding to **different AliyunLogDartSdk instances must be different**. |
| persistentMaxFileCount | Number of rolled persistent files, advised to set to 10. (**Not supported on OHOS**)                 | Default is 10.                      |
| persistentMaxFileSize  | Size per persistent file. (**Not supported on OHOS**)                   | Default is 1 MB.                          |
| persistentMaxLogCount  | Maximum number of cached logs, not recommended to exceed 1M. (**Not supported on OHOS**)                   | Default is 65536。               |

##### Dynamic configuration parameters
##### SDK support status for dynamic parameter updates:

- All platforms (Android, iOS, OHOS) support dynamic updates: source、topic、tag、AK。
- Only Android and iOS support dynamic updates: endpoint、project、logstore。
- OHOS does not support dynamic updates： endpoint、project、logstore。


- Update on Android and iOS endpoit、project、logstore：
```dart
await _aliyunLogSdk!.setEndpoint('https://cn-hangzhou.log.aliyuncs.com');
await _aliyunLogSdk!.setProject('yuanbo-test-2');
await _aliyunLogSdk!.setLogstore('test2');
```

**Note：**：Updating endpoint, project, and logstore in OHOS will result in errors.
```dart
The message "ohos sdk does not support setEndpoint/setProject/setLogstore now" will be displayed on the screen, and the error log "ohos sdk does not support setEndpoint/setProject/setLogstore now" will also be output.
```

- Update AccessKey
```dart
// securityToken is an optional value, required only when the AccessKey is obtained through the STS method.
await _aliyunLogSdk!.setAccessKey('your accesskey id', 'your accesskey secret', securityToken: 'your accesskey token');
```

- Update source, topic, tag
```dart
await _aliyunLogSdk!.setSource('flutter');
await _aliyunLogSdk!.setTopic('flutter-test');
await _aliyunLogSdk!.addTag('tag1', 'value1');
await _aliyunLogSdk!.addTag('tag2', 'value2');
```

- Other parameters dynamic configuration (Supported on Android and iOS, not supported on OHOS)
```dart
LogProducerConfiguration configuration = LogProducerConfiguration();
configuration.dropDelayLog = true;
configuration.dropUnauthorizedLog = true;
// Other parameters of LogProducerConfiguration can also be set in this way.
await _aliyunLogSdk!.updateConfiguration(configuration);
```
**Note：**`AliyunLogDartSdk.updateConfiguration()` Dynamic configuration of breakpoint resume related parameters is not supported in OHOS, nor is dynamic configuration of other parameters. Calling these methods in OHOS will result in errors.
```dart
The message "ohos sdk does not support updateConfiguration now" will be displayed on the screen, and the error log "ohos sdk does not support updateConfiguration now" will also be output.
```

##### Set log send callback
The SDK supports setting a log send callback. Corresponding callback information will be generated when log sending succeeds or fails. We can use this callback information to monitor the SDK's operation status or update the SDK's parameter configuration.

```dart
_aliyunLogSdk!.setLogCallback((resultCode, errorMessage, logBytes, compressedBytes) {
  // Parameter configuration error, parameters need to be updated.
  if (LogProducerResult.parametersInvalid == resultCode) {
    // Such as updating endpoint configuration
    _aliyunLogSdk!.setEndpoint('your endpoint');
    // AK not configured, or configuration errors will also trigger parametersInvalid.
    _aliyunLogSdk!.setAccessKey('your access key id', 'your access key secret', securityToken: 'your token');
  }

  // Authorization expired, need to update AK
  if (LogProducerResult.sendUnauthorized == resultCode) {
    _aliyunLogSdk!.setAccessKey('your access key id', 'your access key secret', securityToken: 'your token');
  }
});
```

##### Enable breakpoint resume (Supported on Android and iOS, not supported on OHOS. When this interface is called in OHOS, OHOS will not perform any processing)
**Note：** The timing for enabling the breakpoint resume feature must be decided during the initialization of AliyunLogDartSdk. After the SDK initialization is completed, dynamic modification of breakpoint resume related configuration information is not supported.

```dart
configuration.persistent = true; // Enable breakpoint resume
configuration.persistentFilePath = 'flutter/demo'; // binlog storage cache directory
configuration.persistentForceFlush = false; // Disable force flush. It is recommended to turn it off, as enabling it may have some impact on performance.
configuration.persistentMaxFileCount = 10; // Number of cache files, default is 10
configuration.persistentMaxFileSize = 1024 * 1024; // Size per persistent file, default is 1 MB
configuration.persistentMaxLogCount = 64 * 1024; // Number of cached logs, default is 64K
_aliyunLogSdk = AliyunLogDartSdk();
LogProducerResult result = await _aliyunLogSdk!.initProducer(configuration);
```

##### Error code description
| Error Code        | Description                    | Solution                                                             |
|:------------------|:-------------------------------|:--------------------------------------------------------------------|
| ok                | success                           |                                                                     |
| invalid           | SDK has been destroyed or invalid | SDK initialization failed or destroyed (destroy() method called actively) |
| writeError        | Data write error                   | 同 sendQuotaError                                                   |
| dropError         | Cache is full                       | Disk or memory cache is full, logs cannot be written.              |
| sendNetworkError  | Network error                       | Check network connection status                                    |
| sendQuotaError    | Project write Quota is full          | Project write traffic has reached the upper limit. Please contact SLS for support. |
| sendUnauthorized  | AK authorization expired or invalid | AK expired, invalid, or AK permission policy configuration is incorrect |
| sendServerError   | Service error                     | Service fault                                                        |
| sendDiscardError  | Data discarded                    | SDK will automatically resend the data                              |
| sendTimeError     | Device time is different from server time | Device time is different from server time. SDK will automatically fix this issue. |
| sendExitBuffered  | SDK is destroyed, and cached data has not been sent | It is possible that data loss may occur. It is recommended to enable the breakpoint resume feature to avoid data loss. |
| parametersInvalid | SDK initialization parameters are invalid | Generally, it is caused by not configuring AK or endpoint, project, or logstore configuration errors. |
| persistentError   | Failed to write cached data to disk | Cache file path configuration is incorrect, or cache file is full, or system disk space is insufficient. |
| unknown           | Unknown error                     | It is unlikely to occur. If it does, please submit a bug report. |
