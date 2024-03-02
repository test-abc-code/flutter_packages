import { BinaryMessenger, EventChannel, JSONMethodCodec, MethodCall, TextureRegistry } from '@ohos/flutter_ohos';
import MethodChannel, {
  MethodCallHandler,
  MethodResult
} from '@ohos/flutter_ohos/src/main/ets/plugin/common/MethodChannel';

export class MethodCallHandlerImpl implements MethodCallHandler {
  private messenger: BinaryMessenger;
  private methodChannel: MethodChannel;
  private imageStreamChannel: EventChannel;

  constructor(messenger: BinaryMessenger, textureRegistry: TextureRegistry) {
    this.messenger = messenger

    this.methodChannel = new MethodChannel(messenger, 'plugins.flutter.io/camera_ohos', JSONMethodCodec.INSTANCE);
    this.imageStreamChannel = new EventChannel(messenger, 'plugins.flutter.io/camera_android/imageStream');
    this.methodChannel.setMethodCallHandler(this);
  }

  onMethodCall(call: MethodCall, result: MethodResult): void {
    switch (call.method) {
      case 'availableCameras':

        break;
      default:
        break;
    }
  }

  stopListening() {
    this.methodChannel.setMethodCallHandler(null);
  }
}