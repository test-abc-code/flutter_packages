> 模板版本: v0.0.1

<p align="center">
  <h1 align="center"> <code>video_player_ohos</code> </h1>
</p>





本项目基于 [video_player_android 2.4.10 ](https://pub.dev/packages/video_player_android/versions/2.4.10) 开发。

## 1. 安装与使用

### 1.1 安装方式

进入到工程目录并在 pubspec.yaml 中添加以下依赖：

<!-- tabs:start -->

#### pubspec.yaml

```yaml
...

dependencies:
  file_picker_ohos:
    git:
      url: https://gitcode.com/openharmony-tpc/flutter_packages.git
      path: packages/video_player/video_player_ohos

...
```

执行命令

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 使用案例

使用案例详见 [ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/video_player/video_player_ohos/example/lib/main.dart)

## 2. 约束与限制

### 2.1 兼容性

在以下版本中已测试通过

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;
2. Flutter: 3.22.1-ohos-1.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

## 3. API

> [!TIP] "Platform"列表示该属性在原三方库上支持的平台。

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性；no 则表示不支持；partially 表示部分支持。使用方法跨平台一致，效果对标 iOS 或 Android 的效果。

| Name             | Description                            | Type     | ohos Support |
| ---------------- | -------------------------------------- | -------- | ------------ |
| init             | 初始化平台接口并释放所有现有播放器     | function | yes          |
| dispose          | 清除一个视频                           | function | yes          |
| create           | 创建视频播放器实例并返回其 textureId。 | function | yes          |
| setLooping       | 设置视频的循环属性                     | function | yes          |
| play             | 开始播放视频                           | function | yes          |
| pause            | 停止视频播放                           | function | yes          |
| setVolume        | 设置音量                               | function | yes          |
| setPlaybackSpeed | 设置播放速率                           | function | yes          |
| seekTo           | 设置视频位置                           | function | yes          |
| getPosition      | 获取视频位置                           | function | yes          |
| videoEventsFor   | 获取视频流                             | Stream   | yes          |
| setMixWithOthers | 将音频模式设置为与其他源混合           | function | yes          |

## 5. 遗留问题

## 6. 其他

## 7. 开源协议

本项目基于 [The MIT License (MIT)](https://gitcode.com/openharmony-tpc/flutter_packages/tree/master/packages/video_player/video_player_ohos/LICENSE) ，请自由地享受和参与开源。