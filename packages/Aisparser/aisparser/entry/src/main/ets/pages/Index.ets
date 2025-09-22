import { Aisparser, SixbitResult, TimeResult, AisState, Aismsg1} from '@ohos/aisparser'

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  @State timeResultText: string = '等待解析...';
  private uiContext: UIContext = this.getUIContext();
  build() {
    Row() {
    Column() {
      Text(this.message)
        .id('HelloWorld')
        .fontSize($r('app.float.page_text_font_size'))
        .fontWeight(FontWeight.Bold)
      Button('getTimetag')
        .margin({ bottom: 10 })
        .onClick(() => {
          let sixbitResult = new SixbitResult()
          sixbitResult.bitsData = '0123456789ABCDEF0123456789ABCDEF0123456789ABCDEF';
          sixbitResult.pointer = 1;
          sixbitResult.remainder = 6;
          sixbitResult.remainderBits = 3;
          let datetime = new TimeResult()
          let result = Aisparser.getTimetag(sixbitResult, datetime);
          if (result == 0) {
            this.uiContext.showAlertDialog({
              title: 'Timetag解析结果',
              message: `解析成功！
          月份: ${datetime.month}
          日期: ${datetime.day}
          小时: ${datetime.hours}
          分钟: ${datetime.minutes}
          完整时间: ${datetime.month}月${datetime.day}日 ${datetime.hours}:${datetime.minutes}`,
              confirm: {
                value: '确定',
                action: () => console.info('点击确认')
              },
              cancel: () => console.info('点击取消')
            });
          } else {
            this.timeResultText = `解析失败，result: ${result}`;
          }
        })
      Button('convSignTest')
        .margin({ bottom: 10 })
        .onClick(() => {
          let result = Aisparser.convSign(0x200, 0x3FF);
            this.uiContext.showAlertDialog({
              title: '提示',
              message: `补码转换正确
              转码结果：${result}`,
              confirm: {
                value: '确定',
                action: () => console.info('点击确认')
              },
              cancel: () => console.info('点击取消')
            });
        })
      Button('parseAis1')
        .margin({ bottom: 10 })
        .onClick(() => {
          let aisState = new AisState();
          aisState.msgid = 1;
          aisState.sequence = 0;
          aisState.total = 1;
          aisState.num = 1;
          aisState.channel = 65;
          let sixbitAis = new SixbitResult();
          sixbitAis.bitsData = '1234567890123456789012345678';
          sixbitAis.pointer = 0;
          sixbitAis.remainder = 0;
          sixbitAis.remainderBits = 0;
          aisState.sixState = sixbitAis;
          let aisMsg1 = new Aismsg1();
          let result = Aisparser.parseAis1(aisState, aisMsg1);
          if (result == 0) {
            this.uiContext.showAlertDialog({
              title: '提示',
              message: `将AIS消息1解析为Aismsg1成功
            MMSI: ${aisMsg1.userid}
            消息ID: ${aisMsg1.msgid}
            重复指示：${aisMsg1.repeat}
            位置: ${(aisMsg1.latitude / 10000 / 60).toFixed(4)}°, ${(aisMsg1.longitude / 10000 / 60).toFixed(4)}°
            位置精度：${aisMsg1.posAcc}
            转向率：${aisMsg1.rot}
            对地航速: ${(aisMsg1.sog / 10).toFixed(1)} 节
            对地航向: ${(aisMsg1.cog / 10).toFixed(1)}°
            船首向: ${aisMsg1.aismsgTemp}°
            状态: ${aisMsg1.navStatus}
            UTC时间秒: ${aisMsg1.utcSec}秒
            RTM标志：${aisMsg1.raim}
            时间超时：${aisMsg1.slotTimeout}
            子消息：${aisMsg1.subMessage}
            区域保留位：${aisMsg1.regional}
            备用位：${aisMsg1.spare}`,
              confirm: {
                value: '确定',
                action: () => console.info('点击确认')
              },
              cancel: () => console.info('点击取消')
            });
          }
        })
    }
    .width('100%')
    }
    .height('100%')
  }
}