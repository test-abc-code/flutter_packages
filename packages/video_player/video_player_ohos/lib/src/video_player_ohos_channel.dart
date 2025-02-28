import 'package:flutter/services.dart';

class VideoPlayerOhosChannel {
  static final channel = MethodChannel('plugins.flutter.io/video_player_ohos');

  static Future<int> getFileFdByPath(String? path) async {
    int fileFd = -1;
    if (path == null) {
      return fileFd;
    }
    fileFd = await channel.invokeMethod('getFileFdByPath', {
      'filePath': path,
    });
    return fileFd;
  }
}
