/*
 * Copyright (C) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

/**
 * 位置信息
 * @param latitude 纬度值
 * @param longitude 经度
 */
export interface PositionDdd {
    latitude: number;
    longitude: number;
}

/**
 * 位置信息
 * @param latDegrees 纬度值
 * @param latMinutes 纬度时间
 * @param lonDegrees 经度
 * @param lonMinutes 经度时间
 */
export interface PositionDmm {
    latDegrees: number;
    latMinutes: number;
    lonDegrees: number;
    lonMinutes: number;
}

/**
 * 转换位置信息
 * @param latitude 纬度值
 * @param longitude 经度
 */
export interface ConvertedPosition {
    latitude: number;
    longitude: number;
}

/**
 * 预计到达时间、航路和IMO UTC时间标签
 * @param month 月份
 * @param day 日期
 * @param hours UTC小时
 * @param minutes UTC分钟
 */
export class TimeResult {
    constructor()
    month: number
    day: number
    hours: number
    minutes: number
}

/**
 * 用于处理AIS消息中的6位ASCII数据
 * @param bitsData 原始6位ASCII数据字符串
 * @param pointer 指向bits中当前字符的指针
 * @param remainder 剩余位
 * @param remainderBits 剩余位的数量
 */
export class SixbitResult {
    constructor()
    bitsData: string;
    pointer: number;
    remainder: number
    remainderBits: number
}

/**
 * ais_state 消息解析器状态
 * @param msgid 消息ID
 * @param sequence VDM消息序列号
 * @param total 消息的总部分数
 * @param num 最后存储的部分编号
 * @param channel AIS信道字符
 * @param sixState sixbit解析器状态
 */
export class AisState {
    constructor()
    msgid: number
    sequence: number
    total: number
    num: number
    channel: number
    sixState: SixbitResult
}

/**
 * SOTDMA 位置报告
 * @param msgid MessageID
 * @param repeat 重复的
 * @param userid 用户ID/船舶识别码
 * @param navStatus 航行状态
 * @param rot 转弯速率
 * @param sog 地面速度
 * @param posAcc 位置精度
 * @param longitude 经度以 1/10000 分为单位
 * @param latitude 纬度以 1/10000 分为单位
 * @param cog 地面课程
 * @param aismsgTemp 正确航向
 * @param utcSec UTC秒数
 * @param regional 区域数据段
 * @param spare 备用的
 * @param raim RAIM 标志
 * @param syncState ITDMA 同步状态
 * @param slotTimeout ITDMA 时隙超时
 * @param subMessage ITDMA 子消息
 * @returns 是否成功
 */
export class Aismsg1 {
    constructor()
    msgid: number
    repeat: number
    userid: bigint
    navStatus: number
    rot: number
    sog: number
    posAcc: number
    longitude: number
    latitude: number
    cog: number
    aismsgTemp: number
    utcSec: number
    regional: number
    spare: number
    raim: number
    syncState: number
    slotTimeout: number
    subMessage: number;
}

/**
 * SOTDMA 位置报告
 * @param msgid MessageID
 * @param repeat 重复的
 * @param userid 用户ID/船舶识别码
 * @param navStatus 航行状态
 * @param rot 转弯速率
 * @param sog 地面速度
 * @param posAcc 位置精度
 * @param longitude 经度以 1/10000 分为单位
 * @param latitude 纬度以 1/10000 分为单位
 * @param cog 地面课程
 * @param aismsgTemp 正确航向
 * @param utcSec UTC秒数
 * @param regional 区域数据段
 * @param spare 备用的
 * @param raim RAIM 标志
 * @param syncState ITDMA 同步状态
 * @param slotTimeout ITDMA 时隙超时
 * @param subMessage ITDMA 子消息
 * @returns 是否成功
 */
export class Aismsg2 {
    constructor()
    msgid: number
    repeat: number
    userid: bigint
    navStatus: number
    rot: number
    sog: number
    posAcc: number
    longitude: number
    latitude: number
    cog: number
    aismsgTemp: number
    utcSec: number
    regional: number
    spare: number
    raim: number
    syncState: number
    slotTimeout: number
    subMessage: number;
}

/**
 * ITDMA 岗位报告
 * @param msgid MessageID
 * @param repeat 重复的
 * @param userid 用户ID/船舶识别码
 * @param navStatus 航行状态
 * @param rot 转弯速率
 * @param sog 地面速度
 * @param posAcc 位置精度
 * @param longitude 经度以 1/10000 分为单位
 * @param latitude 纬度以 1/10000 分为单位
 * @param cog 地面课程
 * @param aismsgTemp 正确航向
 * @param utcSec UTC秒数
 * @param regional 区域数据段
 * @param spare 备用的
 * @param raim RAIM 标志
 * @param syncState ITDMA 同步状态
 * @param slotIncrement ITDMA 槽位增量
 * @param numSlots ITDMA 槽位数量
 * @param keep ITDMA 保持标志
 * @returns 是否成功
 */
export class Aismsg3 {
    constructor()
    msgid: number
    repeat: number
    userid: bigint
    navStatus: number
    rot: number
    sog: number
    posAcc: number
    longitude: number
    latitude: number
    cog: number
    aismsgTemp: number
    utcSec: number
    regional: number
    spare: number
    raim: number
    syncState: number
    slotIncrement: number
    numSlots: number
    keep: number;
}

/**
 * 基站报告
 * @param msgid MessageID
 * @param repeat 重复的
 * @param userid 用户ID / 船舶识别码
 * @param utcYear UTC 年
 * @param utcMonth UTC 月
 * @param utcDay UTC 日
 * @param utcHour UTC 时
 * @param utcMinute UTC 分
 * @param utcSecond UTC 秒
 * @param posAcc 位置精度
 * @param longitude 经度以 1/10000 分为单位
 * @param latitude 纬度以 1/10000 分为单位
 * @param posType 定位设备的类型
 * @param spare 备用的
 * @param raim RAIM 标志
 * @param syncState SOTDMA 同步状态
 * @param slotTimeout SOTDMA 时隙超时
 * @param subMessage SOTDMA 子消息
 * @returns 是否成功
 */
export class Aismsg4 {
    constructor()
    msgid: number
    repeat: number
    userid: bigint
    utcYear: number
    utcMonth: number
    utcDay: number
    utcHour: number
    utcMinute: number
    utcSecond: number
    posAcc: number
    longitude: number
    latitude: number
    posType: number
    spare: number
    raim: number
    syncState: number
    slotTimeout: number
    subMessage: number;
}


/**
 * 船舶静态数据及航行相关数据
 * @param msgid MessageID
 * @param repeat 重复的
 * @param userid 用户ID / 船舶识别码
 * @param version AIS 版本
 * @param imo 国际海事组织编号
 * @param callsign 呼号
 * @param name 船名
 * @param shipType 船舶类型及货物种类
 * @param dimBow GPS 接收器。船头方向的距离
 * @param dimStern GPS 接收器。船尾方向的距离
 * @param dimPort GPS 接收器。左舷方向的距离
 * @param dimStarboard GPS接收器。与右舷的距离
 * @param posType 定位设备的类型
 * @param eta 预计到达时间：月 日 小时 分钟
 * @param draught 船舶目的地
 * @param dest 船舶目的地
 * @param dte DTE标志
 * @param spare 备用的
 * @returns 是否成功
 */
export class Aismsg5 {
    constructor()
    msgid: number;
    repeat: number;
    userid: bigint;
    version: number;
    imo: bigint;
    callsign: string;
    name: string;
    shipType: number;
    dimBow: number;
    dimStern: number;
    dimPort: number;
    dimStarboard: number;
    posType: number;
    eta: bigint;
    draught: number;
    dest: string;
    dte: number;
    spare: number;
}

/**
 * 已处理的二进制消息
 * @param msgid MessageID
 * @param repeat Repeated
 * @param userid UserID
 * @param sequence 序列号
 * @param destination 目的船舶识别号码
 * @param retransmit 重新传输
 * @param spare 备用的
 * @param appid 应用程序 ID
 * @param data 数据包内容
 * @returns 是否成功
 */
export class Aismsg6 {
    constructor()
    msgid: number
    repeat: number
    userid: bigint
    sequence: number
    destination: bigint
    retransmit: number
    spare: number
    appid: number
    data: SixbitResult;
}

/**
 * 二进制确认消息，用于确认接收到的二进制消息
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param spare 保留位
 * @param destidOne 第一个目标MMSI
 * @param sequenceOne 第一个序列号
 * @param destidTwo 第二个目标MMSI
 * @param sequenceTwo 第二个序列号
 * @param destidThree 第三个目标MMSI
 * @param sequenceThree 第三个序列号
 * @param destidFour 第四个目标MMSI
 * @param sequenceFour 第四个序列号
 * @param numAcks 确认数量
 */
export class Aismsg7 {
    constructor()
    msgid: number
    repeat: number
    userid: bigint
    spare: number
    destidOne: bigint
    sequenceOne: number
    destidTwo: bigint
    sequenceTwo: number
    destidThree: bigint
    sequenceThree: number
    destidFour: bigint
    sequenceFour: number
    numAcks: number
}

/**
 * 二进制广播消息，用于传输自定义应用数据
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param spare 保留位
 * @param appid 应用ID
 * @param data 数据载荷
 */
export class Aismsg8 {
    constructor()
    msgid: number
    repeat: number
    userid: bigint
    spare: number
    appid: bigint
    data: SixbitResult
}

/**
 * 用于表示通信状态信息
 * @param syncState 同步状态
 * @param slotTimeout 时隙超时
 * @param subMessage 子消息
 */
export class Sotdma {
    constructor()
    syncState: number
    slotTimeout: number
    subMessage: number
}

/**
 * ITDMA通信状态结构
 * @param syncState 同步状态
 * @param slotInc 时隙增量
 * @param numSlots 时隙数量
 * @param keepFlag 保持标志
 */
export class Itdma {
    constructor()
    syncState: number
    slotInc: number
    numSlots: number
    keepFlag: number
}

/**
 * 标准搜救飞机位置报告
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param altitude 高度
 * @param sog 对地速度
 * @param posAcc 位置精度标志
 * @param longitude 经度
 * @param latitude 纬度
 * @param cog 对地航向
 * @param utcSec UTC秒
 * @param regional 区域位
 * @param dte DTE标志
 * @param spare 保留位
 * @param assigned 分配模式标志
 * @param raim RAIM标志
 * @param commState 通信状态标志
 * @param sotdma SOTDMA通信状态
 * @param itdma ITDMA通信状态
 */
export class Aismsg9 {
    constructor()
    msgid: number
    repeat: number
    userid: bigint
    altitude: number
    sog: number
    posAcc: number
    longitude: number
    latitude: number
    cog: number
    utcSec: number
    regional: number
    dte: number
    spare: number
    assigned: number
    raim: number
    commState: number
    sotdma: Sotdma
    itdma: Itdma
}

/**
 * UTC和日期询问消息，用于请求特定船只发送UTC和日期信息
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param spareOne 保留位
 * @param destination 目标MMSI
 * @param spareTwo 保留位
 */
export class Aismsg10 {
    constructor()
    msgid: number
    repeat: number
    userid: bigint
    spareOne: number
    destination: bigint
    spareTwo: number
}

/**
 * UTC和日期响应消息，提供精确的UTC时间和位置信息
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param utcYear UTC年份
 * @param utcMonth UTC月份
 * @param utcDay UTC日期
 * @param utcHour UTC小时
 * @param utcMinute UTC分钟
 * @param utcSecond UTC秒
 * @param posAcc 位置精度标志
 * @param longitude 经度
 * @param latitude 纬度
 * @param posType 定位设备类型
 * @param spare 保留位
 * @param raim RAIM标志
 * @param syncState SOTDMA同步状态
 * @param slotTimeout SOTDMA时隙超时
 * @param subMessage SOTDMA子消息
 */
export class Aismsg11 {
    constructor()
    msgid: number
    repeat: number
    userid: bigint
    utcYear: number
    utcMonth: number
    utcDay: number
    utcHour: number
    utcMinute: number
    utcSecond: number
    posAcc: number
    longitude: number
    latitude: number
    posType: number
    spare: number
    raim: number
    syncState: number
    slotTimeout: number
    subMessage: number
}

/**
 * 寻址安全相关消息，用于在两个特定船舶之间交换安全相关信息
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param sequence 消息序列号
 * @param destination 目标MMSI
 * @param retransmit 重传标志
 * @param spare 保留位
 * @param message 消息内容
 */
export class Aismsg12 {
    constructor()
    msgid: number
    repeat: number
    userid: bigint
    sequence: number
    destination: bigint
    retransmit: number
    spare: number
    message: string
}

/**
 * 安全相关确认消息
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 发送方MMSI标识
 * @param spare 保留位
 * @param destidOne 目标1的MMSI标识
 * @param sequenceOne 目标1的序列号
 * @param destidTwo 目标2的MMSI标识
 * @param sequenceTwo 目标2的序列号
 * @param destidThree 目标3的MMSI标识
 * @param sequenceThree 目标3的序列号
 * @param destidFour 目标4的MMSI标识
 * @param sequenceFour 目标4的序列号
 * @param numAcks 确认消息的数量
 */
export class Aismsg13 {
    constructor()
    msgid: number
    repeat: number
    userid: bigint
    spare: number
    destidOne: bigint
    sequenceOne: number
    destidTwo: bigint
    sequenceTwo: number
    destidThree: bigint
    sequenceThree: number
    destidFour: bigint
    sequenceFour: number
    numAcks: number
}

/**
 * 安全相关广播消息
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param spare 保留位
 * @param message 安全消息内容
 */
export class Aismsg14 {
    constructor()
    msgid: number
    repeat: number
    userid: bigint
    spare: number
    message: string
}

/**
 * 用于请求其他船只发送特定消息的询问消息
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 发送方MMSI标识
 * @param spareOne 保留位
 * @param destidOne 第一个目标MMSI
 * @param msgidOneOne 第一个目标的第一条消息ID
 * @param offsetOneOne 第一个目标第一条消息的时隙偏移
 * @param spareTwo 保留位
 * @param msgidOneTwo 第一个目标的第二条消息ID
 * @param offsetOneTwo 第一个目标第二条消息的时隙偏移
 * @param spareThree 保留位
 * @param destidTwo 第二个目标MMSI
 * @param msgidTwoOne 第二个目标的第一条消息ID
 * @param offsetTwoOne 第二个目标第一条消息的时隙偏移
 * @param spareFour 保留位
 * @param numReqs 询问请求的数量
 */
export class Aismsg15 {
    constructor();
    msgid: number;
    repeat: number;
    userid: bigint;
    spareOne: number;
    destidOne: bigint;
    msgidOneOne: number;
    offsetOneOne: number;
    spareTwo: number;
    msgidOneTwo: number;
    offsetOneTwo: number;
    spareThree: number;
    destidTwo: bigint;
    msgidTwoOne: number;
    offsetTwoOne: number;
    spareFour: number;
    numReqs: number;
}

/**
 * 基站分配给移动站的指定模式命令，用于分配时隙和增量
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param spareOne 保留位
 * @param destidA 目标A的MMSI标识
 * @param offsetA 目标A的时隙偏移量
 * @param incrementA 目标A的时隙增量
 * @param destidB 目标B的MMSI标识
 * @param offsetB 目标B的时隙偏移量
 * @param incrementB 目标B的时隙增量
 * @param spareTwo 保留位
 * @param numCmds 接收到的命令数量
 */
export class Aismsg16 {
    constructor();
    msgid: number;
    repeat: number;
    userid: bigint;
    spareOne: number;
    destidA: bigint;
    offsetA: number;
    incrementA: number;
    destidB: bigint;
    offsetB: number;
    incrementB: number;
    spareTwo: number;
    numCmds: number;
}

/**
 * GNSS二进制广播消息，用于传输差分GNSS修正数据
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param spareOne 保留位
 * @param longitude 经度
 * @param latitude 纬度
 * @param spareTwo 保留位
 * @param msgType 消息类型
 * @param stationId 基站ID
 * @param zCount 计数
 * @param seqNum 序列号
 * @param numWords 数据字数量
 * @param health 参考站健康状态
 * @param data 数据载荷
 */
export class Aismsg17 {
    constructor();
    msgid: number;
    repeat: number;
    userid: bigint;
    spareOne: number;
    longitude: bigint;
    latitude: bigint;
    spareTwo: number;
    msgType: number;
    stationId: number;
    zCount: number;
    seqNum: number;
    numWords: number;
    health: number;
    data: SixbitResult;
}

/**
 * B类船舶的标准载波感知位置报告，根据IEC 62287标准
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param regionalOne 区域位
 * @param sog 对地速度
 * @param posAcc 位置精度标志
 * @param longitude 经度
 * @param latitude 纬度
 * @param cog 对地航向
 * @param aismsgTemp 真航向
 * @param utcSec UTC秒
 * @param regionalTwo 区域位
 * @param unitFlag B类CS标志
 * @param displayFlag 集成消息14显示标志
 * @param dscFlag DSC能力标志
 * @param bandFlag 海事频段操作标志
 * @param msgTwoTwoFlag 消息22频率管理标志
 * @param modeFlag 自主模式标志
 * @param raim RAIM标志
 * @param commState 通信状态标志
 * @param sotdma SOTDMA通信状态
 * @param itdma ITDMA通信状态
 */
export class Aismsg18 {
    constructor();
    msgid: number;
    repeat: number;
    userid: bigint;
    regionalOne: number;
    sog: number;
    posAcc: number;
    longitude: bigint;
    latitude: bigint;
    cog: number;
    aismsgTemp: number;
    utcSec: number;
    regionalTwo: number;
    unitFlag: number;
    displayFlag: number;
    dscFlag: number;
    bandFlag: number;
    msgTwoTwoFlag: number;
    modeFlag: number;
    raim: number;
    commState: number;
    sotdma: Sotdma;
    itdma: Itdma;
}

/**
 * B类船舶的扩展设备位置报告，包含更多船舶信息
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param regionalOne 区域位
 * @param sog 对地速度
 * @param posAcc 位置精度标志
 * @param longitude 经度
 * @param latitude 纬度
 * @param cog 对地航向
 * @param aismsgTemp 真航向
 * @param utcSec UTC秒
 * @param regionalTwo 区域位
 * @param name 船舶名称
 * @param shipType 船舶和货物类型
 * @param dimBow GPS天线距船艏距离
 * @param dimStern GPS天线距船艉距离
 * @param dimPort GPS天线距左舷距离
 * @param dimStarboard GPS天线距右舷距离
 * @param posType 定位设备类型
 * @param raim RAIM标志
 * @param dte DTE标志
 * @param spare 保留位
 */
export class Aismsg19 {
    constructor();
    msgid: number;
    repeat: number;
    userid: bigint;
    regionalOne: number;
    sog: number;
    posAcc: number;
    longitude: bigint;
    latitude: bigint;
    cog: number;
    aismsgTemp: number;
    utcSec: number;
    regionalTwo: number;
    name: string;
    shipType: number;
    dimBow: number;
    dimStern: number;
    dimPort: number;
    dimStarboard: number;
    posType: number;
    raim: number;
    dte: number;
    spare: number;
}

/**
 * 数据链路管理消息，用于管理数据链路时隙分配
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param spareOne 保留位
 * @param offsetOne 时隙偏移1
 * @param slotsOne 时隙数量1
 * @param timeoutOne 超时时间1
 * @param incrementOne 时隙增量1
 * @param offsetTwo 时隙偏移2
 * @param slotsTwo 时隙数量2
 * @param timeoutTwo 超时时间2
 * @param incrementTwo 时隙增量2
 * @param offsetThree 时隙偏移3
 * @param slotsThree 时隙数量3
 * @param timeoutThre 超时时间3
 * @param incrementThree 时隙增量3
 * @param offsetFour 时隙偏移4
 * @param slotsFour 时隙数量4
 * @param timeoutFou 超时时间4
 * @param incrementFour 时隙增量4
 * @param spareTwo 保留位
 * @param numCmds 接收到的命令数量
 */
export class Aismsg20 {
    constructor();
    msgid: number;
    repeat: number;
    userid: bigint;
    spareOne: number;
    offsetOne: number;
    slotsOne: number;
    timeoutOne: number;
    incrementOne: number;
    offsetTwo: number;
    slotsTwo: number;
    timeoutTwo: number;
    incrementTwo: number;
    offsetThree: number;
    slotsThree: number;
    timeoutThree: number;
    incrementThree: number;
    offsetFour: number;
    slotsFour: number;
    timeoutFour: number;
    incrementFour: number;
    spareTwo: number;
    numCmds: number;
}

/**
 * 助航设备报告，包含助航设备的详细信息
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param atonType 助航设备类型
 * @param name 助航设备名称，ASCII编码
 * @param posAcc 位置精度标志
 * @param longitude 经度，单位1/10000分钟
 * @param latitude 纬度，单位1/10000分钟
 * @param dimBow GPS天线距船艏距离，单位米
 * @param dimStern GPS天线距船艉距离，单位米
 * @param dimPort GPS天线距左舷距离，单位米
 * @param dimStarboard GPS天线距右舷距离，单位米
 * @param posType 定位设备类型
 * @param utcSec UTC秒
 * @param offPosition 离位标志
 * @param regional 区域位
 * @param raim RAIM标志
 * @param aismsgTemp 虚拟/伪助航设备标志
 * @param assigned 分配模式标志
 * @param spareOne 保留位
 * @param nameExt 扩展名称，ASCII编码
 * @param spareTwo 保留位
 */
export class Aismsg21 {
    constructor();
    msgid: number;
    repeat: number;
    userid: bigint;
    atonType: number;
    name: string;
    posAcc: number;
    longitude: bigint;
    latitude: bigint;
    dimBow: number;
    dimStern: number;
    dimPort: number;
    dimStarboard: number;
    posType: number;
    utcSec: number;
    offPosition: number;
    regional: number;
    raim: number;
    aismsgTemp: number;
    assigned: number;
    spareOne: number;
    nameExt: string;
    spareTwo: number;
}

/**
 * 信道管理消息，用于管理AIS信道分配
 * 如果消息针对地理区域，则通过NE和SW位置定义其两个角落
 * 如果是分配消息，目标MMSI将存储在addressedOne和addressedTwo中
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param spareOne 保留位
 * @param channelA M.1084信道A频率
 * @param channelB M.1084信道B频率
 * @param txrxMode 收发模式
 * @param power 功率级别
 * @param neLongitude 东北角经度
 * @param neLatitude 东北角纬度
 * @param addressedOne 目标MMSI
 * @param swLongitude 西南角经度
 * @param swLatitude 西南角纬度
 * @param addressedTwo 目标MMSI
 * @param addressed 寻址标志
 * @param bwA 信道A带宽
 * @param bwB 信道B带宽
 * @param tzSize 过渡区大小
 * @param spareTwo 保留位
 */
export class Aismsg22 {
    constructor()
    msgid: number;
    repeat: number;
    userid: bigint;
    spareOne: number;
    channelA: number;
    channelB: number;
    txrxMode: number;
    power: number;
    neLongitude: number;
    neLatitude: number;
    addressedOne: bigint;
    swLongitude: number;
    swLatitude: number;
    addressedTwo: bigint;
    addressed: number;
    bwA: number;
    bwB: number;
    tzSize: number;
    spareTwo: bigint;
}

/**
 * 分配命令，用于分配一个地理区域。该地理区域由两个角点定义，分别存储在NE和SW位置。
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param spareOne 保留位
 * @param neLongitude 东北角经度
 * @param neLatitude 东北角纬度
 * @param swLongitude 西南角经度
 * @param swLatitude 西南角纬度
 * @param stationType 基站类型
 * @param shipType 船舶和货物类型
 * @param spareTwo 保留位
 * @param txrxMode 收发模式
 * @param reportInterval 报告间隔
 * @param quietTime 静默时间
 * @param spareThree 保留位
 */
export class Aismsg23 {
    constructor()
    msgid: number;
    repeat: number;
    userid: bigint;
    spareOne: number;
    neLongitude: number;
    neLatitude: number;
    swLongitude: number;
    swLatitude: number;
    stationType: number;
    shipType: number;
    spareTwo: bigint;
    txrxMode: number;
    reportInterval: number;
    quietTime: number;
    spareThree: number;
}

/**
 * B类船舶静态数据报告，分为24A和24B两部分
 * 24A部分包含船舶名称，24B部分包含船舶尺寸、呼号等信息
 * @param msgid 消息标识符
 * @param repeat 转发次数
 * @param userid 用户ID
 * @param partNumber 部分编号
 * @param name 船舶名称
 * @param shipType 船舶和货物类型
 * @param vendorId 供应商ID
 * @param callsign 呼号
 * @param dimBow GPS天线距船艏距离
 * @param dimStern GPS天线距船艉距离
 * @param dimPort GPS天线距左舷距离
 * @param dimStarboard GPS天线距右舷距离
 * @param spare 保留位
 * @param flags A/B部分接收标志位
 */
export class Aismsg24 {
    constructor();
    msgid: number;
    repeat: number;
    userid: bigint;
    partNumber: number;
    name: string;
    shipType: number;
    vendorId: string;
    callsign: string;
    dimBow: number;
    dimStern: number;
    dimPort: number;
    dimStarboard: number;
    spare: number;
    flags: number;
}

/**
 * 获取时间戳
 * @param state 消息解析器的状态
 * @param datetime ETA、塞亚水域以及国际海事组织 UTC 时间标记
 */
export const getTimetag: (state: object, datetime: object) => number;

/**
 * 转换标志信息
 * @param signBit 符号位
 * @param value 值指针指向值
 */
export const convSign: (signBit: number, value: number) => number;

/**
 * 转换位置信息
 * @param value 需要转换的 6 位数值
 */
export const ais2Ascii: (value: number) => string;

/**
 * 将 1/10000 分钟的位置转换为有符号的十进制（DD.DDDDDD）坐标格式
 * @param latitude 以1/10000 的格式标注纬度值
 * @param longitude 以 1/10000 的格式标注经度
 */
export const pos2Ddd: (latitude: number, longitude: number) => PositionDdd ;

/**
 * 将 1/10000 分钟的位置转换为有符号的十进制（DD.MM.MMMM）度分格式
 * @param latitude 以 1/10000 的格式标注纬度值
 * @param longitude 以 1/10000 的格式标注经度
 */
export const pos2Dmm: (latitude: number, longitude: number) => PositionDmm;

/**
 * 将未加符号的 1/10000 分钟位置转换为有符号形式
 * @param latitude 指向无符号纬度的指针
 * @param longitude 指向无符号经度的指针
 */
export const convPos: (latitude: number, longitude: number) => ConvertedPosition;

/**
 * 对 AIVDM/AIVDO 语句中的6位数据进行重新组装和提取
 * @param state 消息解析器的状态
 * @param str 字符串是否为 AIS消息
 */
export const assembleVdm: (state: object, str: string) => number;

/**
 * 解析ais消息类型Aismsg1
 * @param state 消息解析器的状态
 * @param result SOTDMA 位置报告
 */
export const parseAis1: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg2
 * @param state 消息解析器的状态
 * @param result SOTDMA 位置报告
 */
export const parseAis2: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg3
 * @param state 消息解析器的状态
 * @param result ITDMA 岗位报告
 */
export const parseAis3: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg4
 * @param state 消息解析器的状态
 * @param result 基站报告
 */
export const parseAis4: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg5
 * @param state 消息解析器的状态
 * @param result 船舶静态数据及航行相关数据
 */
export const parseAis5: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg6
 * @param state 消息解析器的状态
 * @param result 已处理的二进制消息
 */
export const parseAis6: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg7
 * @param state 消息解析器的状态
 * @param result 已处理的二进制消息
 */
export const parseAis7: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg8
 * @param state 消息解析器的状态
 * @param result 已处理的二进制消息
 */
export const parseAis8: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg9
 * @param state 消息解析器的状态
 * @param result 已处理的二进制消息
 */
export const parseAis9: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg10
 * @param state 消息解析器的状态
 * @param result 已处理的二进制消息
 */
export const parseAis10: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg11
 * @param state 消息解析器的状态
 * @param result 已处理的二进制消息
 */
export const parseAis11: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg12
 * @param state 消息解析器的状态
 * @param result 已处理的二进制消息
 */
export const parseAis12: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg13
 * @param state 消息解析器的状态
 * @param result 已处理的二进制消息
 */
export const parseAis13: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg14
 * @param state 消息解析器的状态
 * @param result 已处理的二进制消息
 */
export const parseAis14: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg15
 * @param state 消息解析器的状态
 * @param result 已处理的二进制消息
 */
export const parseAis15: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg16
 * @param state 消息解析器的状态
 * @param result 分配模式命令
 */
export const parseAis16: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg17
 * @param state 消息解析器的状态
 * @param result 已处理的二进制消息
 */
export const parseAis17: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg18
 * @param state 消息解析器的状态
 * @param result B类船舶位置报告
 */
export const parseAis18: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg19
 * @param state 消息解析器的状态
 * @param result 已处理的二进制消息
 */
export const parseAis19: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg20
 * @param state 消息解析器的状态
 * @param result 数据链路管理消息
 */
export const parseAis20: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg21
 * @param state 消息解析器的状态
 * @param result 助航设备位置报告
 */
export const parseAis21: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg22
 * @param state 消息解析器的状态
 * @param result 信道管理
 */
export const parseAis22: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg23
 * @param state 消息解析器的状态
 * @param result 已处理的二进制消息
 */
export const parseAis23: (state: object, result: object) => number;

/**
 * 解析ais消息类型Aismsg24
 * @param state 消息解析器的状态
 * @param result 静态数据报告
 */
export const parseAis24: (state: object, result: object) => number;