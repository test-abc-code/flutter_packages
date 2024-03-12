import image from '@ohos.multimedia.image';
import { EventChannel } from '@ohos/flutter_ohos';
import { CameraCaptureProperties } from '../types/CameraCaptureProperties';
import { ImageStreamReaderUtils } from './ImageStreamReaderUtils';
import { ArrayList, HashMap } from '@kit.ArkTS';
import { Size } from '@kit.ArkUI';

export class ImageStreamReader {
  private readonly dartImageFormat: number;
  private readonly imageReceiver: image.ImageReceiver;
  private readonly imageStreamReaderUtils: ImageStreamReaderUtils;

  constructor(size: Size, imageFormat: number, maxImages: number) {
    this.dartImageFormat = imageFormat;
    this.imageReceiver =
      image.createImageReceiver(size, imageFormat, maxImages);
    this.imageStreamReaderUtils = new ImageStreamReaderUtils();
  }

  public onImageAvailable(
    _image: image.Image,
    captureProps: CameraCaptureProperties,
    imageStreamSink: EventChannel): void {
    try {
      let imageBuffer: HashMap<string, object> = new HashMap();

      // imageBuffer.set('planes', parsePlanesForYuvOrJpeg(_image));
      // imageBuffer.set('width', _image.size.width);
      // imageBuffer.set('height', _image.size.height);
      // imageBuffer.set('format', this.dartImageFormat);
      // imageBuffer.set('lensAperture', captureProps.getLastLensAperture());
      // imageBuffer.set('sensorExposureTime', captureProps.getLastSensorSensitivity());
      // let sensorSensitivity: number = captureProps.getLastSensorSensitivity();
      // imageBuffer.set('sensorSensitivity', sensorSensitivity == null ? null : sensorSensitivity);
    } catch (e) {
    }
  }

  public parsePlanesForYuvOrJpeg(_image: image.Image): ArrayList<HashMap<string, object>> {
    let planes: ArrayList<HashMap<string, object>> = new ArrayList();
    return planes;
  }
}