
// const BRAND: string = Build.BRAND;
// const MODEL: string = Build.MODEL;
const BRAND: string = 'Build.BRAND';// 暂时写成string，后面要改
const MODEL: string = 'Build.MODEL'; // 暂时写成string，后面要改

export class DeviceInfo {

  public getBrand(): string {
    return BRAND;
  }

  public getModel(): string {
    return MODEL;
  }
}