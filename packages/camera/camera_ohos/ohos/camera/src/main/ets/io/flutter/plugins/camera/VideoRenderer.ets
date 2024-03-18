export class VideoRenderer {
  private rotation: number = 0;

  public setRotation(rotation: number): void {
    this.rotation = rotation;
  }

  close() {

    // todo 待实现
    throw new Error('Method not implemented.');
  }
}