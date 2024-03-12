export interface CameraProperties {

  getCameraId(): number;

  getCameraName(): string;

  // getControlAutoExposureAvailableTargetFpsRanges(): Range<number>[];

  // getControlAutoExposureCompensationRange(): Range<number>;

  getControlAutoExposureCompensationStep(): number;

  getControlAutoFocusAvailableModes(): number[];

  getControlMaxRegionsAutoExposure(): number;

  getControlMaxRegionsAutoFocus(): number;

  getDistortionCorrectionAvailableModes(): number[];

  getFlashInfoAvailable(): boolean;

  getLensFacing(): number;

  getLensInfoMinimumFocusDistance(): number;

  getScalerAvailableMaxDigitalZoom(): number;

  getScalerMinZoomRatio(): number;

  getScalerMaxZoomRatio(): number;

  // getSensorInfoActiveArraySize(): Rect;
  //
  // getSensorInfoPixelArraySize(): Rect;
  //
  // getSensorInfoPreCorrectionActiveArraySize(): Rect;

  getSensorOrientation(): number;

  getHardwareLevel(): number;

  getAvailableNoiseReductionModes(): number[];
}
