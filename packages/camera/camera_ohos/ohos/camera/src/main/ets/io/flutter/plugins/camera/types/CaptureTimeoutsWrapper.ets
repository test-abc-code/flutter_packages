import { Timeout } from './Timeout';

export class CaptureTimeoutsWrapper {
  private preCaptureFocusing: Timeout;
  private preCaptureMetering: Timeout;
  private preCaptureFocusingTimeoutMs: number;
  private preCaptureMeteringTimeoutMs: number;

  constructor(preCaptureFocusingTimeoutMs: number, preCaptureMeteringTimeoutMs: number) {
    this.preCaptureFocusingTimeoutMs = preCaptureFocusingTimeoutMs;
    this.preCaptureMeteringTimeoutMs = preCaptureMeteringTimeoutMs;
    this.preCaptureFocusing = Timeout.create(preCaptureFocusingTimeoutMs);
    this.preCaptureMetering = Timeout.create(preCaptureMeteringTimeoutMs);
  }

  reset(): void {
    this.preCaptureFocusing = Timeout.create(this.preCaptureFocusingTimeoutMs);
    this.preCaptureMetering = Timeout.create(this.preCaptureMeteringTimeoutMs);
  }

  getPreCaptureFocusing(): Timeout {
    return this.preCaptureFocusing;
  }

  getPreCaptureMetering(): Timeout {
    return this.preCaptureMetering;
  }
}