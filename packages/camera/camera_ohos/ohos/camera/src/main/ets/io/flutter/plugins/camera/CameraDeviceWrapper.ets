export interface CameraDeviceWrapper {

  // createCaptureRequest(templateType: number): CaptureRequest.Builder;
  //
  // createCaptureSession(config: SessionConfiguration): void;
  //
  // createCaptureSession(
  //   outputs: List<Surface>,
  //   callback: CameraCaptureSession.StateCallback,
  //   handler: Handler): void;

  close(): void;
}