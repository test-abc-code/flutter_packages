export class Timeout {
  private timeoutMs: number;
  private timeStarted: number;

  static create(timeoutMs: number): Timeout {
    return new Timeout(timeoutMs)
  }

  constructor(timeoutMs: number) {
    this.timeoutMs = timeoutMs;
    // this.timeStarted = SystemClock.elapsedRealtime();
    this.timeStarted = 1;
  }

  getIsExpired():boolean{
    // return (SystemClock.elapsedRealtime() - timeStarted) > timeoutMs;
    return false;
  }
}