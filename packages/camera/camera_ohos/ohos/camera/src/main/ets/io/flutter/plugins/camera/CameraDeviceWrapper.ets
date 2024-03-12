import { List } from '@kit.ArkTS';
import { camera } from '@kit.CameraKit';

export interface CameraDeviceWrapper {

  createCaptureRequest(templateType: number): void;

  // createCaptureSession(config: SessionConfiguration): void;

  createCaptureSession(): void;

  close(): void;
}