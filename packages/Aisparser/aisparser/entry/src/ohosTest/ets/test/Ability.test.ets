import { hilog } from '@kit.PerformanceAnalysisKit';
import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect } from '@ohos/hypium';
import { Aisparser, SixbitResult, TimeResult, AisState, Aismsg1, Aismsg2, Aismsg3, Aismsg4, Aismsg5, Aismsg6, Aismsg7, Aismsg8, Aismsg9, Aismsg10, Aismsg11, Aismsg12, Aismsg13, Aismsg14, Aismsg15, Aismsg16, Aismsg17, Aismsg18, Aismsg19, Aismsg20, Aismsg21, Aismsg22, Aismsg23, Aismsg24  } from '@ohos/aisparser'

export default function abilityTest() {
  describe('ActsAisparserTest', () => {
    // Defines a test suite. Two parameters are supported: test suite name and test suite function.
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
      // This API supports only one parameter: preset action function.
    })
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: preset action function.
    })
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: clear action function.
    })
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
      // This API supports only one parameter: clear action function.
    })

    it('getTimetagTest', 0, () => {
      let sixbitResult = new SixbitResult()
      sixbitResult.bitsData = '0123456789ABCDEF0123456789ABCDEF0123456789ABCDEF';
      sixbitResult.pointer = 0;
      sixbitResult.remainder = 0;
      sixbitResult.remainderBits = 0;
      let datetime = new TimeResult()
      let result = Aisparser.getTimetag(sixbitResult, datetime);
      expect(result).assertEqual(0);
      expect(datetime.hours).assertEqual(4);
      expect(datetime.day).assertEqual(0);
      expect(datetime.month).assertEqual(0);
      expect(datetime.minutes).assertEqual(8);
    })

    it('convSignTest', 0, () => {
      let result = Aisparser.convSign(0x200, 0x3FF);
      expect(result).assertEqual(-1);
    })

    it('ais2AsciiTest', 0, () => {
      let result = Aisparser.ais2Ascii(0x10);
      expect(result).assertEqual('P');
    })

    it('pos2DddTest', 0, () => {
      let lat = 36000000;
      let lon = 120000000;
      let result = Aisparser.pos2Ddd(lat, lon);
      expect(result.latitude).assertEqual(60);
      expect(result.longitude).assertEqual(200);
    })

    it('pos2DmmTest', 0, () => {
      let lat1 = 36543210;
      let lon1 = 120123450;
      let result = Aisparser.pos2Dmm(lat1, lon1);
      expect(result.latDegrees).assertEqual(60);
      expect(result.latMinutes).assertEqual(54.321);
      expect(result.lonDegrees).assertEqual(200);
      expect(result.lonMinutes).assertEqual(12.345);
    })

    it('convPosTest', 0, () => {
      let positiveLat = 3150000;
      let positiveLon = 12130000;
      let result = Aisparser.convPos(positiveLat, positiveLon);
      expect(result.latitude).assertEqual(3150000);
      expect(result.longitude).assertEqual(12130000);
    })

    it('assembleVdmTest', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 22;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 65;
      let sixbitAis = new SixbitResult();
      sixbitAis.bitsData = 'B3aEOK?P00PD2wVMdLDRhgvL289?';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 3;
      sixbitAis.remainderBits = 3;
      aisState.sixState = sixbitAis;
      let str = '!AIVDM,1,1,,A,13aEOK?P00PD2wVMdLDRhgvL289?,0*26';
      aisState.sixState = sixbitAis;
      const result3 = Aisparser.assembleVdm(aisState, str);
      expect(result3).assertEqual(5);
      expect(str).assertEqual('!AIVDM,1,1,,A,13aEOK?P00PD2wVMdLDRhgvL289?,0*26');
    })

    it('parseAis1Test', 0, () => {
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
      expect(result).assertEqual(0);
      expect(aisMsg1.msgid).assertEqual(1);
      expect(aisMsg1.repeat).assertEqual(0);
      expect(aisMsg1.userid).assertEqual(BigInt(69256212));
      expect(aisMsg1.navStatus).assertEqual(6);
      expect(aisMsg1.rot).assertEqual(28);
      expect(aisMsg1.sog).assertEqual(521);
      expect(aisMsg1.posAcc).assertEqual(0);
      expect(aisMsg1.longitude).assertEqual(135266);
      expect(aisMsg1.latitude).assertEqual(5343008);
      expect(aisMsg1.cog).assertEqual(2304);
      expect(aisMsg1.aismsgTemp).assertEqual(33);
      expect(aisMsg1.utcSec).assertEqual(1);
      expect(aisMsg1.regional).assertEqual(8);
      expect(aisMsg1.spare).assertEqual(1);
      expect(aisMsg1.raim).assertEqual(0);
      expect(aisMsg1.syncState).assertEqual(0);
      expect(aisMsg1.slotTimeout).assertEqual(1);
      expect(aisMsg1.subMessage).assertEqual(4487);
    });

    it('parseAis2Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 7;
      aisState.sequence = 0;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 65;
      let sixbitAis= new SixbitResult();
      sixbitAis.bitsData= 'ABCDEFGHIJKLMNOPQRSTUVWXYZ01';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 0;
      sixbitAis.remainderBits = 0;
      aisState.sixState = sixbitAis;
      let aisMsg2 = new Aismsg2();
      let result = Aisparser.parseAis2(aisState, aisMsg2);
      expect(result).assertEqual(0);
      expect(aisMsg2.msgid).assertEqual(7);
      expect(aisMsg2.repeat).assertEqual(1);
      expect(aisMsg2.userid).assertEqual(BigInt(86299733));
      expect(aisMsg2.navStatus).assertEqual(6);
      expect(aisMsg2.rot).assertEqual(93);
      expect(aisMsg2.sog).assertEqual(537);
      expect(aisMsg2.posAcc).assertEqual(0);
      expect(aisMsg2.longitude).assertEqual(-46734417);
      expect(aisMsg2.latitude).assertEqual(33038730);
      expect(aisMsg2.cog).assertEqual(914);
      expect(aisMsg2.aismsgTemp).assertEqual(0);
      expect(aisMsg2.utcSec).assertEqual(19);
      expect(aisMsg2.regional).assertEqual(39);
      expect(aisMsg2.spare).assertEqual(1);
      expect(aisMsg2.raim).assertEqual(1);
      expect(aisMsg2.syncState).assertEqual(9);
      expect(aisMsg2.slotTimeout).assertEqual(7);
      expect(aisMsg2.subMessage).assertEqual(28608);
    })

    it('parseAis3Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 7;
      aisState.sequence = 0;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 65;
      let sixbitAis= new SixbitResult();
      sixbitAis.bitsData= '1234567890123456789012345678';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 0;
      sixbitAis.remainderBits = 0;
      aisState.sixState = sixbitAis;
      let aisMsg3 = new Aismsg3();
      let result = Aisparser.parseAis3(aisState, aisMsg3);
      expect(result).assertEqual(0);
      expect(aisMsg3.msgid).assertEqual(7);
      expect(aisMsg3.repeat).assertEqual(0);
      expect(aisMsg3.userid).assertEqual(BigInt(69256212));
      expect(aisMsg3.navStatus).assertEqual(6);
      expect(aisMsg3.rot).assertEqual(28);
      expect(aisMsg3.sog).assertEqual(521);
      expect(aisMsg3.posAcc).assertEqual(0);
      expect(aisMsg3.longitude).assertEqual(135266);
      expect(aisMsg3.latitude).assertEqual(5343008);
      expect(aisMsg3.cog).assertEqual(2304);
      expect(aisMsg3.aismsgTemp).assertEqual(33);
      expect(aisMsg3.utcSec).assertEqual(1);
      expect(aisMsg3.regional).assertEqual(8);
      expect(aisMsg3.spare).assertEqual(1);
      expect(aisMsg3.raim).assertEqual(0);
      expect(aisMsg3.syncState).assertEqual(0);
      expect(aisMsg3.slotIncrement).assertEqual(1304);
      expect(aisMsg3.numSlots).assertEqual(3);
      expect(aisMsg3.keep).assertEqual(1);
    })

    it('parseAis4Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 7;
      aisState.sequence = 0;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 65;
      let sixbitAis= new SixbitResult();
      sixbitAis.bitsData= '1234567890123456789012345678';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 0;
      sixbitAis.remainderBits = 0;
      aisState.sixState = sixbitAis;
      let aisMsg4 = new Aismsg4();
      let result = Aisparser.parseAis4(aisState, aisMsg4);
      expect(result).assertEqual(0);
      expect(aisMsg4.msgid).assertEqual(7);
      expect(aisMsg4.repeat).assertEqual(0);
      expect(aisMsg4.userid).assertEqual(BigInt(69256212));
      expect(aisMsg4.utcYear).assertEqual(114);114
      expect(aisMsg4.utcMonth).assertEqual(0);
      expect(aisMsg4.utcDay).assertEqual(18);
      expect(aisMsg4.utcHour).assertEqual(0);
      expect(aisMsg4.utcMinute).assertEqual(1);
      expect(aisMsg4.utcSecond).assertEqual(2);
      expect(aisMsg4.posAcc).assertEqual(0);
      expect(aisMsg4.longitude).assertEqual(25700547);
      expect(aisMsg4.latitude).assertEqual(-58572796);
      expect(aisMsg4.posType).assertEqual(2);
      expect(aisMsg4.spare).assertEqual(49);
      expect(aisMsg4.raim).assertEqual(0);
      expect(aisMsg4.syncState).assertEqual(0);
      expect(aisMsg4.slotTimeout).assertEqual(1);
      expect(aisMsg4.subMessage).assertEqual(4487);
    })

    it('parseAis5Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 7;
      aisState.sequence = 0;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 65;
      let sixbitAis= new SixbitResult();
      sixbitAis.bitsData= '12345678901234567890123456789012345678901234567890123456789012345678901';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 0;
      sixbitAis.remainderBits = 0;
      aisState.sixState = sixbitAis;
      let aisMsg5 = new Aismsg5();
      let result = Aisparser.parseAis5(aisState, aisMsg5);

      expect(result).assertEqual(0);
      expect(aisMsg5.msgid).assertEqual(7);
      expect(aisMsg5.repeat).assertEqual(0);
      expect(aisMsg5.userid).assertEqual(BigInt(69256212));
      expect(aisMsg5.version).assertEqual(1);
      expect(aisMsg5.imo).assertEqual(BigInt(566764544));
      expect(aisMsg5.callsign).assertEqual('P 1AQ!2');
      expect(aisMsg5.name).assertEqual('BP@P 1AQ!2BP@P 1AQ!2');
      expect(aisMsg5.shipType).assertEqual(9);
      expect(aisMsg5.dimBow).assertEqual(0);
      expect(aisMsg5.dimStern).assertEqual(66);
      expect(aisMsg5.dimPort).assertEqual(3);
      expect(aisMsg5.dimStarboard).assertEqual(4);
      expect(aisMsg5.posType).assertEqual(1);
      expect(aisMsg5.eta).assertEqual(BigInt(287176));
      expect(aisMsg5.draught).assertEqual(36);
      expect(aisMsg5.dest).assertEqual('@DHLPTX\\ $@DHLPTX\\ $');
      expect(aisMsg5.dte).assertEqual(0);
      expect(aisMsg5.spare).assertEqual(0);
    })

    it('parseAis6Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 8;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 66;
      let sixbitAis = new SixbitResult();
      sixbitAis.bitsData = 'D13HOI:0P0000VOHLCnHQKwvL05Ip00000000000000000000000000000000';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 0;
      sixbitAis.remainderBits = 0;
      aisState.sixState = sixbitAis;
      let aisMsg6 = new Aismsg6();
      let result = Aisparser.parseAis6(aisState, aisMsg6);
      expect(result).assertEqual(0);
      expect(aisMsg6.msgid).assertEqual(8);
      expect(aisMsg6.repeat).assertEqual(1);
      expect(aisMsg6.userid).assertEqual(BigInt(269539453));
      expect(aisMsg6.sequence).assertEqual(2);
      expect(aisMsg6.destination).assertEqual(BigInt(310411264));
      expect(aisMsg6.retransmit).assertEqual(0);
      expect(aisMsg6.spare).assertEqual(0);
      expect(aisMsg6.appid).assertEqual(9);
      expect(aisMsg6.data.bitsData).assertEqual('D13HOI:0P0000VOHLCnHQKwvL05Ip00000000000000000000000000000000');
      expect(aisMsg6.data.remainder).assertEqual(2);
      expect(aisMsg6.data.remainderBits).assertEqual(2);
    })

    it('parseAis7Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 7;
      aisState.sequence = 0;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 65;
      let sixbitAis = new SixbitResult();
      sixbitAis.bitsData = '123456789012';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 0;
      sixbitAis.remainderBits = 0;
      aisState.sixState = sixbitAis;
      let aisMsg7 = new Aismsg7();
      let result = Aisparser.parseAis7(aisState, aisMsg7);
      expect(result).assertEqual(0);
      expect(aisMsg7.msgid).assertEqual(7);
      expect(aisMsg7.repeat).assertEqual(0);
      expect(aisMsg7.userid).assertEqual(BigInt(69256212));
      expect(aisMsg7.spare).assertEqual(1);
      expect(aisMsg7.destidOne).assertEqual(BigInt(566764544));
      expect(aisMsg7.sequenceOne).assertEqual(1);
      expect(aisMsg7.destidTwo).assertEqual(BigInt(0));
      expect(aisMsg7.sequenceTwo).assertEqual(0);
      expect(aisMsg7.destidThree).assertEqual(BigInt(0));
      expect(aisMsg7.sequenceThree).assertEqual(0);
      expect(aisMsg7.destidFour).assertEqual(BigInt(0));
      expect(aisMsg7.sequenceFour).assertEqual(0);
      expect(aisMsg7.numAcks).assertEqual(1);
    })

    it('parseAis8Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 8;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 66;
      let sixbitAis = new SixbitResult();
      sixbitAis.bitsData = 'D13HOI:0P0000VOHLCnHQKwvL05Ip00000000000000000000000000000000';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 0;
      sixbitAis.remainderBits = 0;
      aisState.sixState = sixbitAis;
      let aisMsg8 = new Aismsg8();
      let result = Aisparser.parseAis8(aisState, aisMsg8);
      expect(result).assertEqual(0);
      expect(aisMsg8.msgid).assertEqual(8);
      expect(aisMsg8.repeat).assertEqual(1);
      expect(aisMsg8.userid).assertEqual(BigInt(269539453));
      expect(aisMsg8.spare).assertEqual(2);
      expect(aisMsg8.appid).assertEqual(18946);
      expect(aisMsg8.data.bitsData).assertEqual('D13HOI:0P0000VOHLCnHQKwvL05Ip00000000000000000000000000000000');
      expect(aisMsg8.data.remainder).assertEqual(0);
      expect(aisMsg8.data.remainderBits).assertEqual(4);
    })

    it('parseAis9Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 9;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 65; // 'A'
      let sixbitAis = new SixbitResult();
      sixbitAis.bitsData = '91b55vi02;HgvP400l4q@000t400';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 1;
      sixbitAis.remainderBits = 2;
      aisState.sixState = sixbitAis;
      let aisMsg9 = new Aismsg9();
      let result = Aisparser.parseAis9(aisState, aisMsg9);
      expect(result).assertEqual(0);
      expect(aisMsg9.msgid).assertEqual(9);
      expect(aisMsg9.repeat).assertEqual(1);
      expect(aisMsg9.userid).assertEqual(BigInt(151429445));
      expect(aisMsg9.altitude).assertEqual(4017);
      expect(aisMsg9.sog).assertEqual(0);
      expect(aisMsg9.posAcc).assertEqual(1);
      expect(aisMsg9.longitude).assertEqual(23879668);
      expect(aisMsg9.latitude).assertEqual(1048628);
      expect(aisMsg9.cog).assertEqual(313);
      expect(aisMsg9.utcSec).assertEqual(16);
      expect(aisMsg9.regional).assertEqual(0);
      expect(aisMsg9.dte).assertEqual(0);
      expect(aisMsg9.spare).assertEqual(0);
      expect(aisMsg9.assigned).assertEqual(0);
      expect(aisMsg9.raim).assertEqual(0);
      expect(aisMsg9.commState).assertEqual(0);
      expect(aisMsg9.sotdma.syncState).assertEqual(0);
      expect(aisMsg9.sotdma.slotTimeout).assertEqual(3);
      expect(aisMsg9.sotdma.subMessage).assertEqual(12352);
      expect(aisMsg9.itdma.syncState).assertEqual(0);
      expect(aisMsg9.itdma.slotInc).assertEqual(0);
      expect(aisMsg9.itdma.numSlots).assertEqual(0);
      expect(aisMsg9.itdma.keepFlag).assertEqual(0);
    })

    it('parseAis10Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 10;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 65;
      let sixbitAis = new SixbitResult();
      sixbitAis.bitsData = '402OC0vP00H0';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 1;
      sixbitAis.remainderBits = 3;
      aisState.sixState = sixbitAis;
      let aisMsg10 = new Aismsg10();
      let result = Aisparser.parseAis10(aisState, aisMsg10);
      expect(result).assertEqual(0);
      expect(aisMsg10.msgid).assertEqual(10);
      expect(aisMsg10.repeat).assertEqual(0);
      expect(aisMsg10.userid).assertEqual(BigInt(570430441));
      expect(aisMsg10.spareOne).assertEqual(2);
      expect(aisMsg10.destination).assertEqual(BigInt(32768000));
      expect(aisMsg10.spareTwo).assertEqual(3);
    })

    it('parseAis11Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 11;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 65; // 'A'
      let sixbitAis = new SixbitResult();
      sixbitAis.bitsData = '91b55vi02;HgvP400l4q@000t400';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 2;
      sixbitAis.remainderBits = 3;
      aisState.sixState = sixbitAis;
      let aisMsg11 = new Aismsg11();
      let result = Aisparser.parseAis11(aisState, aisMsg11);
      expect(result).assertEqual(0);
      expect(aisMsg11.msgid).assertEqual(11);
      expect(aisMsg11.repeat).assertEqual(1);
      expect(aisMsg11.userid).assertEqual(BigInt(75714722));
      expect(aisMsg11.utcYear).assertEqual(16226);
      expect(aisMsg11.utcMonth).assertEqual(0);
      expect(aisMsg11.utcDay).assertEqual(0);
      expect(aisMsg11.utcHour).assertEqual(17);
      expect(aisMsg11.utcMinute).assertEqual(27);
      expect(aisMsg11.utcSecond).assertEqual(5);
      expect(aisMsg11.posAcc).assertEqual(1);
      expect(aisMsg11.longitude).assertEqual(-1571840);
      expect(aisMsg11.latitude).assertEqual(6825768);
      expect(aisMsg11.posType).assertEqual(0);
      expect(aisMsg11.spare).assertEqual(0);
      expect(aisMsg11.raim).assertEqual(0);
      expect(aisMsg11.syncState).assertEqual(0);
      expect(aisMsg11.slotTimeout).assertEqual(1);
      expect(aisMsg11.subMessage).assertEqual(14368);
    })

    it('parseAis12Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 12;
      aisState.sequence = 1;
      aisState.total = 2;
      aisState.num = 1;
      aisState.channel = 67;
      let sixbitAis = new SixbitResult();
      sixbitAis.bitsData = '<3aEOK?P00PD2wVMdLDRhgvL289?HELLO WORLD';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 1;
      sixbitAis.remainderBits = 1;
      aisState.sixState = sixbitAis;
      let aisMsg12 = new Aismsg12();
      let result = Aisparser.parseAis12(aisState, aisMsg12);
      expect(result).assertEqual(0);
      expect(aisMsg12.msgid).assertEqual(12);
      expect(aisMsg12.repeat).assertEqual(2);
      expect(aisMsg12.userid).assertEqual(BigInt(404564670));
      expect(aisMsg12.sequence).assertEqual(3);
      expect(aisMsg12.destination).assertEqual(BigInt(435159044));
      expect(aisMsg12.retransmit).assertEqual(0);
      expect(aisMsg12.spare).assertEqual(0);
      expect(aisMsg12.message).assertEqual('JA_3N6NJQXW?NADD\',J.NO_3/1N');
    })

    it('parseAis13Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 13;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 68;
      let sixbitAis= new SixbitResult();
      sixbitAis.bitsData= '91b55vi02;HgvP400l4q@000t400';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 1;
      sixbitAis.remainderBits = 3;
      aisState.sixState = sixbitAis;
      let aisMsg13 = new Aismsg13();
      let result = Aisparser.parseAis13(aisState, aisMsg13);
      expect(result).assertEqual(0);
      expect(aisMsg13.msgid).assertEqual(13);
      expect(aisMsg13.repeat).assertEqual(0);
      expect(aisMsg13.userid).assertEqual(BigInt(612585634));
      expect(aisMsg13.spare).assertEqual(3);
      expect(aisMsg13.destidOne).assertEqual(BigInt(1032323350));
      expect(aisMsg13.sequenceOne).assertEqual(3);
      expect(aisMsg13.destidTwo).assertEqual(BigInt(100614176));
      expect(aisMsg13.sequenceTwo).assertEqual(0);
      expect(aisMsg13.destidThree).assertEqual(BigInt(6825768));
      expect(aisMsg13.sequenceThree).assertEqual(0);
      expect(aisMsg13.destidFour).assertEqual(BigInt(7688));
      expect(aisMsg13.sequenceFour).assertEqual(0);
      expect(aisMsg13.numAcks).assertEqual(4);
    })

    it('parseAis14Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 14;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 65;
      let sixbitAis= new SixbitResult();
      sixbitAis.bitsData= '/ >3aEOK?P00PD2wVMdLDRhgvL289?TEST MESSAG';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 2;
      sixbitAis.remainderBits = 2;
      aisState.sixState = sixbitAis;
      let aisMsg14 = new Aismsg14();
      let result = Aisparser.parseAis14(aisState, aisMsg14);
      expect(result).assertEqual(0);
      expect(aisMsg14.msgid).assertEqual(14);
      expect(aisMsg14.repeat).assertEqual(2);
      expect(aisMsg14.userid).assertEqual(BigInt(4345094377));
      expect(aisMsg14.spare).assertEqual(1);
      expect(aisMsg14.message).assertEqual('U=,>@@BAPK>Y611RKB?90H $>QVN_=5VNM');
    })

    it('parseAis22Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 22;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 65; // 'A'
      let sixbitAis= new SixbitResult();
      sixbitAis.bitsData= 'B3aEOK?P00PD2wVMdLDRhgvL289?';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 3;
      sixbitAis.remainderBits = 3;
      aisState.sixState = sixbitAis;
      let aisMsg22 = new Aismsg22();
      let result = Aisparser.parseAis22(aisState, aisMsg22);
      expect(result).assertEqual(0);
      expect(aisMsg22.msgid).assertEqual(22);
      expect(aisMsg22.repeat).assertEqual(1);
      expect(aisMsg22.userid).assertEqual(BigInt(688343727));
      expect(aisMsg22.spareOne).assertEqual(1);
      expect(aisMsg22.channelA).assertEqual(1743);
      expect(aisMsg22.channelB).assertEqual(2048);
      expect(aisMsg22.txrxMode).assertEqual(0);
      expect(aisMsg22.power).assertEqual(0);
      expect(aisMsg22.neLongitude).assertEqual(66177);
      expect(aisMsg22.neLatitude).assertEqual(65127);
      expect(aisMsg22.addressedOne).assertEqual(BigInt(271063027));
      expect(aisMsg22.swLongitude).assertEqual(111045);
      expect(aisMsg22.swLatitude).assertEqual(17797);
      expect(aisMsg22.addressedTwo).assertEqual(BigInt(454840876));
      expect(aisMsg22.addressed).assertEqual(1);
      expect(aisMsg22.bwA).assertEqual(1);
      expect(aisMsg22.bwB).assertEqual(1);
      expect(aisMsg22.tzSize).assertEqual(7);
      expect(aisMsg22.spareTwo).assertEqual(BigInt(0));
    })

    it('parseAis23Test', 0, () => {
      let aisState = new AisState();
      aisState.msgid = 23;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 65;
      let sixbitAis= new SixbitResult();
      sixbitAis.bitsData= 'G3aEOK?P00PD2wVMdLDRhgvL289?';
      sixbitAis.pointer = 0;
      sixbitAis.remainder = 3;
      sixbitAis.remainderBits = 3;
      aisState.sixState = sixbitAis;
      let aisMsg23 = new Aismsg23();
      let result = Aisparser.parseAis23(aisState, aisMsg23);
      expect(result).assertEqual(0);
      expect(aisMsg23.msgid).assertEqual(23);
      expect(aisMsg23.repeat).assertEqual(1);
      expect(aisMsg23.userid).assertEqual(BigInt(730286767));
      expect(aisMsg23.spareOne).assertEqual(2);
      expect(aisMsg23.neLongitude).assertEqual(-45267456);
      expect(aisMsg23.neLatitude).assertEqual(32000);
      expect(aisMsg23.swLongitude).assertEqual(82111000);
      expect(aisMsg23.swLatitude).assertEqual(-55443728);
      expect(aisMsg23.stationType).assertEqual(3);
      expect(aisMsg23.shipType).assertEqual(138);
      expect(aisMsg23.spareTwo).assertEqual(BigInt(1139071));
      expect(aisMsg23.txrxMode).assertEqual(3);
      expect(aisMsg23.reportInterval).assertEqual(3);
      expect(aisMsg23.quietTime).assertEqual(8);
      expect(aisMsg23.spareThree).assertEqual(4);
    })

    it('parseais15Test', 0, () => {
      let aisState = new AisState();
      let sixbitResult = new SixbitResult();
      let aisMsg15 = new Aismsg15();
      aisState.msgid = 15;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 97;
      sixbitResult.bitsData = 'A3aEOK?P00Pkllk';
      sixbitResult.pointer = 0;
      sixbitResult.remainder = 0;
      sixbitResult.remainderBits = 0;
      aisState.sixState = sixbitResult;
      let result = Aisparser.parseAis15(aisState, aisMsg15);
      expect(result).assertEqual(0);
      expect(aisMsg15.msgid).assertEqual(15);
      expect(aisMsg15.repeat).assertEqual(1);
      expect(aisMsg15.userid).assertEqual(BigInt(70931837));
      expect(aisMsg15.spareOne).assertEqual(2);
      expect(aisMsg15.destidOne).assertEqual(BigInt(870318088));
      expect(aisMsg15.msgidOneOne).assertEqual(12);
      expect(aisMsg15.offsetOneOne).assertEqual(3917);
      expect(aisMsg15.spareTwo).assertEqual(0);
      expect(String.fromCharCode(aisMsg15.msgidOneTwo)).assertEqual('3');
      expect(aisMsg15.offsetOneTwo).assertEqual(0);
      expect(aisMsg15.spareThree).assertEqual(0);
      expect(aisMsg15.destidTwo).assertEqual(BigInt(0));
      expect(aisMsg15.msgidTwoOne).assertEqual(0);
      expect(aisMsg15.offsetTwoOne).assertEqual(0);
      expect(aisMsg15.spareFour).assertEqual(0);
      expect(aisMsg15.numReqs).assertEqual(2);
    })

    it('parseais16Test', 0, () => {
      let aisState = new AisState();
      let sixbitResult = new SixbitResult();
      let aisMsg16 = new Aismsg16();
      aisState.msgid = 16;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 98;
      sixbitResult.bitsData = 'lkjusydtcbegstxc';
      sixbitResult.pointer = 0;
      sixbitResult.remainder = 0;
      sixbitResult.remainderBits = 0;
      aisState.sixState = sixbitResult;
      let result = Aisparser.parseAis16(aisState, aisMsg16);
      expect(result).assertEqual(0);
      expect(aisMsg16.msgid).assertEqual(16);
      expect(aisMsg16.repeat).assertEqual(3);
      expect(aisMsg16.userid).assertEqual(BigInt(322747899));
      expect(aisMsg16.spareOne).assertEqual(3);
      expect(aisMsg16.destidA).assertEqual(BigInt(993832619));
      expect(aisMsg16.offsetA).assertEqual(1790);
      expect(aisMsg16.incrementA).assertEqual(1023);
      expect(aisMsg16.destidB).assertEqual(BigInt(0));
      expect(aisMsg16.offsetB).assertEqual(0);
      expect(aisMsg16.incrementB).assertEqual(0);
      expect(aisMsg16.spareTwo).assertEqual(0);
      expect(aisMsg16.numCmds).assertEqual(1);
    })

    it('parseais17Test', 0, () => {
      let aisState = new AisState();
      let sixbitResult = new SixbitResult();
      let aisMsg17 = new Aismsg17();
      aisState.msgid = 17;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 99;
      sixbitResult.bitsData = 'aestdhxuekcysld';
      sixbitResult.pointer = 0;
      sixbitResult.remainder = 0;
      sixbitResult.remainderBits = 0;
      aisState.sixState = sixbitResult;
      let result = Aisparser.parseAis17(aisState, aisMsg17);
      expect(result).assertEqual(0);
      expect(aisMsg17.msgid).assertEqual(17);
      expect(aisMsg17.repeat).assertEqual(2);
      expect(aisMsg17.userid).assertEqual(BigInt(652147891));
      expect(aisMsg17.spareOne).assertEqual(0);
      expect(aisMsg17.longitude).assertEqual(262107);
      expect(aisMsg17.latitude).assertEqual(59255);
      expect(aisMsg17.spareTwo).assertEqual(31);
      expect(String.fromCharCode(aisMsg17.msgType)).assertEqual('/');
      expect(aisMsg17.stationId).assertEqual(300);
      expect(aisMsg17.zCount).assertEqual(0);
      expect(aisMsg17.seqNum).assertEqual(0);
      expect(aisMsg17.numWords).assertEqual(0);
      expect(aisMsg17.health).assertEqual(0);
      expect(aisMsg17.data.bitsData).assertEqual("aestdhxuekcysld");
      expect(aisMsg17.data.pointer).assertEqual(aisMsg17.data.bitsData.length);
      expect(aisMsg17.data.remainder).assertEqual(0);
      expect(aisMsg17.data.remainderBits).assertEqual(0);
    })

    it('parseais18Test', 0, () => {
      let aisState = new AisState();
      let sixbitResult = new SixbitResult();
      let aisMsg18 = new Aismsg18();
      aisState.msgid = 18;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 100;
      sixbitResult.bitsData = 'qwerasdfzxcvbnmghjtyuiklopdf';
      sixbitResult.pointer = 0;
      sixbitResult.remainder = 0;
      sixbitResult.remainderBits = 0;
      aisState.sixState = sixbitResult;
      let result = Aisparser.parseAis18(aisState, aisMsg18);
      expect(result).assertEqual(0);
      expect(aisMsg18.msgid).assertEqual(18);
      expect(aisMsg18.repeat).assertEqual(3);
      expect(aisMsg18.userid).assertEqual(BigInt(670792359));
      expect(aisMsg18.regionalOne).assertEqual(187);
      expect(aisMsg18.sog).assertEqual(199);
      expect(aisMsg18.posAcc).assertEqual(1);
      expect(aisMsg18.longitude).assertEqual(368934741);
      expect(aisMsg18.latitude).assertEqual(-38420724);
      expect(aisMsg18.cog).assertEqual(3071);
      expect(aisMsg18.aismsgTemp).assertEqual(507);
      expect(String.fromCharCode(aisMsg18.utcSec)).assertEqual('#');
      expect(aisMsg18.regionalTwo).assertEqual(2);
      expect(aisMsg18.unitFlag).assertEqual(0);
      expect(aisMsg18.displayFlag).assertEqual(1);
      expect(aisMsg18.dscFlag).assertEqual(1);
      expect(aisMsg18.bandFlag).assertEqual(1);
      expect(aisMsg18.msgTwoTwoFlag).assertEqual(1);
      expect(aisMsg18.modeFlag).assertEqual(0);
      expect(aisMsg18.raim).assertEqual(1);
      expect(aisMsg18.commState).assertEqual(0);
      expect(aisMsg18.sotdma.syncState).assertEqual(1);
      expect(aisMsg18.sotdma.slotTimeout).assertEqual(5);
      expect(aisMsg18.sotdma.subMessage).assertEqual(15916);
      expect(aisMsg18.itdma.syncState).assertEqual(0);
      expect(aisMsg18.itdma.slotInc).assertEqual(0);
      expect(aisMsg18.itdma.numSlots).assertEqual(0);
      expect(aisMsg18.itdma.keepFlag).assertEqual(0);
    })

    it('parseais19Test', 0, () => {
      let aisState = new AisState();
      let sixbitResult = new SixbitResult();
      let aisMsg19 = new Aismsg19();
      aisState.msgid = 19;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 101;
      sixbitResult.bitsData = 'qwertyuiopasdfghjklzxcvbnmqwertyuiopasdfghjklzxcvbnm';
      sixbitResult.pointer = 0;
      sixbitResult.remainder = 0;
      sixbitResult.remainderBits = 0;
      aisState.sixState = sixbitResult;
      let result = Aisparser.parseAis19(aisState, aisMsg19);
      expect(result).assertEqual(0);
      expect(aisMsg19.msgid).assertEqual(19);
      expect(aisMsg19.repeat).assertEqual(3);
      expect(aisMsg19.userid).assertEqual(BigInt(670792447));
      expect(aisMsg19.regionalOne).assertEqual(-1);
      expect(aisMsg19.sog).assertEqual(455);
      expect(aisMsg19.posAcc).assertEqual(0);
      expect(aisMsg19.longitude).assertEqual(-3850791);
      expect(aisMsg19.latitude).assertEqual(61850412);
      expect(aisMsg19.cog).assertEqual(3967);
      expect(aisMsg19.aismsgTemp).assertEqual(895);
      expect(aisMsg19.utcSec).assertEqual(23);
      expect(aisMsg19.regionalTwo).assertEqual(15);
      expect(aisMsg19.name).assertEqual("U[Z<?6=^?>8;<T=6WW8Y");
      expect(String.fromCharCode(aisMsg19.shipType)).assertEqual('g');
      expect(aisMsg19.dimBow).assertEqual(383);
      expect(aisMsg19.dimStern).assertEqual(895);
      expect(aisMsg19.dimPort).assertEqual(23);
      expect(String.fromCharCode(aisMsg19.dimStarboard)).assertEqual('=');
      expect(aisMsg19.posType).assertEqual(5);
      expect(aisMsg19.raim).assertEqual(0);
      expect(aisMsg19.dte).assertEqual(1);
      expect(aisMsg19.spare).assertEqual(22);
    })

    it('parseais20Test', 0, () => {
      let aisState = new AisState();
      let sixbitResult = new SixbitResult();
      let aisMsg20 = new Aismsg20();
      aisState.msgid = 20;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 102;
      sixbitResult.bitsData = 'jahgfugfasafs';
      sixbitResult.pointer = 0;
      sixbitResult.remainder = 0;
      sixbitResult.remainderBits = 0;
      aisState.sixState = sixbitResult;
      let result = Aisparser.parseAis20(aisState, aisMsg20);
      expect(result).assertEqual(0);
      expect(aisMsg20.msgid).assertEqual(20);
      expect(aisMsg20.repeat).assertEqual(3);
      expect(aisMsg20.userid).assertEqual(BigInt(178007995));
      expect(aisMsg20.spareOne).assertEqual(3);
      expect(aisMsg20.offsetOne).assertEqual(1787);
      expect(aisMsg20.slotsOne).assertEqual(10);
      expect(aisMsg20.timeoutOne).assertEqual(4);
      expect(aisMsg20.incrementOne).assertEqual(1978);
      expect(aisMsg20.offsetTwo).assertEqual(1774);
      expect(aisMsg20.slotsTwo).assertEqual(3);
      expect(aisMsg20.timeoutTwo).assertEqual(0);
      expect(aisMsg20.incrementTwo).assertEqual(0);
      expect(aisMsg20.offsetThree).assertEqual(0);
      expect(aisMsg20.slotsThree).assertEqual(0);
      expect(aisMsg20.timeoutThree).assertEqual(0);
      expect(aisMsg20.incrementThree).assertEqual(0);
      expect(aisMsg20.offsetFour).assertEqual(0);
      expect(aisMsg20.slotsFour).assertEqual(0);
      expect(aisMsg20.timeoutFour).assertEqual(0);
      expect(aisMsg20.incrementFour).assertEqual(0);
      expect(aisMsg20.spareTwo).assertEqual(0);
      expect(aisMsg20.numCmds).assertEqual(2);
    })

    it('parseais21Test', 0, () => {
      let aisState = new AisState();
      let sixbitResult = new SixbitResult();
      let aisMsg21 = new Aismsg21();
      aisState.msgid = 21;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 104;
      sixbitResult.bitsData = 'kiagfigifiabciauiciahkiagfiaiajckanckjajyuiojh';
      sixbitResult.pointer = 0;
      sixbitResult.remainder = 0;
      sixbitResult.remainderBits = 0;
      aisState.sixState = sixbitResult;
      let result = Aisparser.parseAis21(aisState, aisMsg21);
      expect(result).assertEqual(0);
      expect(aisMsg21.msgid).assertEqual(21);
      expect(aisMsg21.repeat).assertEqual(3);
      expect(aisMsg21.userid).assertEqual(BigInt(253390779));
      expect(aisMsg21.atonType).assertEqual(3);
      expect(aisMsg21.name).assertEqual("_#]#SUW#S;#W#S!'#S_]");
      expect(aisMsg21.posAcc).assertEqual(1);
      expect(aisMsg21.longitude).assertEqual(27728498);
      expect(aisMsg21.latitude).assertEqual(-42347595);
      expect(aisMsg21.dimBow).assertEqual(243);
      expect(aisMsg21.dimStern).assertEqual(405);
      expect(aisMsg21.dimPort).assertEqual(14);
      expect(aisMsg21.dimStarboard).assertEqual(47);
      expect(aisMsg21.posType).assertEqual(15);
      expect(aisMsg21.utcSec).assertEqual(59);
      expect(aisMsg21.offPosition).assertEqual(1);
      expect(aisMsg21.regional).assertEqual(29);
      expect(aisMsg21.raim).assertEqual(1);
      expect(aisMsg21.aismsgTemp).assertEqual(1);
      expect(aisMsg21.assigned).assertEqual(1);
      expect(aisMsg21.spareOne).assertEqual(1);
      expect(aisMsg21.nameExt).assertEqual("");
      expect(aisMsg21.spareTwo).assertEqual(0);
    })

    it('parseais24Test', 0, () => {
      let aisState = new AisState();
      let sixbitResult = new SixbitResult();
      let aisMsg24 = new Aismsg24();
      aisState.msgid = 24;
      aisState.sequence = 1;
      aisState.total = 1;
      aisState.num = 1;
      aisState.channel = 103;
      sixbitResult.bitsData = 'iaghfiifkjdfjkasfjhbcjhasdf';
      sixbitResult.pointer = 0;
      sixbitResult.remainder = 0;
      sixbitResult.remainderBits = 0;
      aisState.sixState = sixbitResult;
      let result = Aisparser.parseAis24(aisState, aisMsg24);
      expect(result).assertEqual(0);
      expect(aisMsg24.msgid).assertEqual(24);
      expect(aisMsg24.repeat).assertEqual(3);
      expect(aisMsg24.userid).assertEqual(BigInt(110883003));
      expect(aisMsg24.partNumber).assertEqual(0);
      expect(aisMsg24.name).assertEqual("\\[,<+K,,:^;,,J*<,J^;");
      expect(aisMsg24.shipType).assertEqual(0);
      expect(aisMsg24.vendorId).assertEqual("");
      expect(aisMsg24.callsign).assertEqual("");
      expect(aisMsg24.dimBow).assertEqual(0);
      expect(aisMsg24.dimStern).assertEqual(0);
      expect(aisMsg24.dimPort).assertEqual(0);
      expect(aisMsg24.dimStarboard).assertEqual(0);
      expect(aisMsg24.spare).assertEqual(0);
      expect(aisMsg24.flags).assertEqual(1);
    })
  })
}


