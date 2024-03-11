import { Size } from '@kit.ArkUI';

// import { DeviceOrientation } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/systemchannels/PlatformChannel';


export enum DeviceOrientation {
  PORTRAIT_UP = "DeviceOrientation.portraitUp",
  PORTRAIT_DOWN = "DeviceOrientation.portraitDown",
  LANDSCAPE_LEFT = "DeviceOrientation.landscapeLeft",
  LANDSCAPE_RIGHT = "DeviceOrientation.landscapeRight",
} // 等flutter embedding修改后，使用flutter里的


export class CameraRegionUtils {
  // public static convertPointToMeteringRectangle(
  //   boundaries: Size, x: number, y: number, orientation: DeviceOrientation): MeteringRectangle {
  //   assertFalse(boundaries.width > 0 && boundaries.height > 0);
  //   assertFalse(x >= 0 && x <= 1);
  //   assertFalse(y >= 0 && y <= 1);
  //
  //   let oldX: number = x, oldY = y;
  //   switch (orientation) {
  //     case DeviceOrientation.PORTRAIT_UP:
  //       y = 1 - oldX;
  //       x = oldY;
  //       break;
  //     case DeviceOrientation.PORTRAIT_DOWN:
  //       x = 1 - oldY;
  //       y = oldX;
  //       break;
  //     case DeviceOrientation.LANDSCAPE_LEFT:
  //
  //       break;
  //     case DeviceOrientation.LANDSCAPE_RIGHT:
  //       x = 1 - x;
  //       y = 1 - y;
  //       break;
  //   }
  //
  //   let targetX:number =
  // }
}