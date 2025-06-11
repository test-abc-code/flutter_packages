> Template version: v0.0.1

<p align="center">
  <h1 align="center"> <code>video_player_ohos</code> </h1>
</p>






This project is based on [video_player_android 2.4.10 ](https://pub.dev/packages/video_player_android/versions/2.4.10)

## 1. Installation and Usage

### 1.1 Installation

Go to the project directory and add the following dependencies in pubspec.yaml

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

Execute Command

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 Usage

For use cases [ohos/example](https://gitcode.com/openharmony-tpc/flutter_packages/blob/master/packages/video_player/video_player_ohos/example/lib/main.dart)

## 2. Constraints

### 2.1 Compatibility

This document is verified based on the following versions:

1. Flutter: 3.7.12-ohos-1.0.6; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;
2. Flutter: 3.22.1-ohos-1.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.0.13.200; ROM: 5.1.0.120 SP3;

## 3. API

> [!TIP] The **Platform** column indicates the platform where the properties are supported in the original third-party library.

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; **partially** means some capabilities of this property are supported. The usage method is the same on different platforms and the effect is the same as that of iOS or Android.

| Name             | Description                                                  | Type     | ohos Support |
| ---------------- | ------------------------------------------------------------ | -------- | ------------ |
| init             | Initializes the platform interface and disposes all existing players. | function | yes          |
| dispose          | Clears one video.                                            | function | yes          |
| create           | Creates an instance of a video player and returns its textureId. | function | yes          |
| setLooping       | Sets the looping attribute of the video.                     | function | yes          |
| play             | Starts the video playback.                                   | function | yes          |
| pause            | Stops the video playback.                                    | function | yes          |
| setVolume        | Sets the volume to a range between 0.0 and 1.0.              | function | yes          |
| setPlaybackSpeed | Sets the playback speed to a [speed] value indicating the playback rate. | function | yes          |
| seekTo           | Sets the video position to a [Duration] from the start.      | function | yes          |
| getPosition      | Gets the video position as [Duration] from the start.        | function | yes          |
| videoEventsFor   | Returns a Stream of [VideoEventType]s.                       | Stream   | yes          |
| setMixWithOthers | Sets the audio mode to mix with other sources                | function | yes          |

## 5. Known Issues

## 6. **Others**

## 7. **License**

This project is licensed under [The MIT License (MIT)](https://gitcode.com/openharmony-tpc/flutter_packages/tree/master/packages/video_player/video_player_ohos/LICENSE).