export enum CameraState {
  /** Idle, showing preview and not capturing anything. */
  STATE_PREVIEW,

  /** Starting and waiting for autofocus to complete. */
  STATE_WAITING_FOCUS,

  /** Start performing autoexposure. */
  STATE_WAITING_PRECAPTURE_START,

  /** waiting for autoexposure to complete. */
  STATE_WAITING_PRECAPTURE_DONE,

  /** Capturing an image. */
  STATE_CAPTURING,
}