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

#include <aki/jsbind.h>
#include <string.h>
#include "securec.h"

extern "C" {
#include "../thirdparty/vdm_parse.h"
}

typedef struct {
    std::string     bitsData;
    int             pointer;
    unsigned char   remainder;
    unsigned char   remainderBits;
} SixbitResult;

typedef struct {
    int8_t    month;
    int8_t    day;
    int8_t    hours;
    int8_t    minutes;
} TimeResult;

typedef struct {
    uint8_t         msgid;
    unsigned int    sequence;
    unsigned int    total;
    unsigned int    num;
    int8_t          channel;
    SixbitResult    sixState;
} AisState;

typedef struct {
    int8_t            msgid;
    int8_t            repeat;
    unsigned long     userid;
    int8_t            navStatus;
    uint8_t           rot;
    int               sog;
    int8_t            posAcc;
    long              longitude;
    long              latitude;
    int               cog;
    int               aismsgTemp;
    int8_t            utcSec;
    int8_t            regional;
    int8_t            spare;
    int8_t            raim;
    int8_t            syncState;
    int8_t            slotTimeout;
    int               subMessage;
} Aismsg1;

typedef struct {
    int8_t            msgid;
    int8_t            repeat;
    unsigned long     userid;
    int8_t            navStatus;
    uint8_t           rot;
    int               sog;
    int8_t            posAcc;
    long              longitude;
    long              latitude;
    int               cog;
    int               aismsgTemp;
    int8_t            utcSec;
    int8_t            regional;
    int8_t            spare;
    int8_t            raim;
    int8_t            syncState;
    int8_t            slotTimeout;
    int               subMessage;
} Aismsg2;

typedef struct {
    int8_t            msgid;
    int8_t            repeat;
    unsigned long     userid;
    int8_t            navStatus;
    uint8_t           rot;
    int               sog;
    uint8_t           posAcc;
    int               longitude;
    int               latitude;
    int               cog;
    int               aismsgTemp;
    int8_t            utcSec;
    int8_t            regional;
    int8_t            spare;
    int8_t            raim;
    int8_t            syncState;
    int               slotIncrement;
    int8_t            numSlots;
    int8_t            keep;
} Aismsg3;

typedef struct {
    int8_t            msgid;
    int8_t            repeat;
    unsigned long     userid;
    int               utcYear;
    int8_t            utcMonth;
    int8_t            utcDay;
    int8_t            utcHour;
    int8_t            utcMinute;
    int8_t            utcSecond;
    int8_t            posAcc;
    int               longitude;
    int               latitude;
    int8_t            posType;
    int               spare;
    int8_t            raim;
    int8_t            syncState;
    int8_t            slotTimeout;
    int               subMessage;
} Aismsg4;

typedef struct {
    int8_t             msgid;
    int8_t             repeat;
    unsigned long      userid;
    int8_t             version;
    unsigned long      imo;
    std::string        callsign;
    std::string        name;
    uint8_t            shipType;
    int                dimBow;
    int                dimStern;
    int8_t             dimPort;
    int8_t             dimStarboard;
    int8_t             posType;
    unsigned long      eta;
    uint8_t            draught;
    std::string        dest;
    int8_t             dte;
    int8_t             spare;
} Aismsg5;

typedef struct {
    int8_t            msgid;
    int8_t            repeat;
    unsigned long     userid;
    int8_t            sequence;
    unsigned long     destination;
    int8_t            retransmit;
    int8_t            spare;
    unsigned int      appid;
    SixbitResult      data;
} Aismsg6;

typedef struct {
    int8_t            msgid;
    int8_t            repeat;
    unsigned long     userid;
    int8_t            spare;
    unsigned long     destidOne;
    int8_t            sequenceOne;
    unsigned long     destidTwo;
    int8_t            sequenceTwo;
    unsigned long     destidThree;
    int8_t            sequenceThree;
    unsigned long     destidFour;
    int8_t            sequenceFour;
    int8_t            numAcks;
} Aismsg7;

typedef struct {
    int8_t            msgid;
    int8_t            repeat;
    unsigned long     userid;
    int8_t            spare;
    unsigned int      appid;
    SixbitResult      data;
} Aismsg8;

typedef struct {
    int8_t      syncState;
    int8_t      slotTimeout;
    int         subMessage;
} Sotdma;

typedef struct {
    int8_t     syncState;
    int        slotInc;
    int8_t     numSlots;
    int8_t     keepFlag;
} Itdma;

typedef struct {
    int8_t           msgid;
    int8_t           repeat;
    unsigned long    userid;
    int              altitude;
    int              sog;
    int8_t           posAcc;
    long             longitude;
    long             latitude;
    int              cog;
    int8_t           utcSec;
    int8_t           regional;
    int8_t           dte;
    int8_t           spare;
    int8_t           assigned;
    int8_t           raim;
    int8_t           commState;
    Sotdma           sotdma;
    Itdma            itdma;
} Aismsg9;

typedef struct {
    int8_t            msgid;
    int8_t            repeat;
    unsigned long     userid;
    int8_t            spareOne;
    unsigned long     destination;
    int8_t            spareTwo;
} Aismsg10;

typedef struct {
    int8_t            msgid;
    int8_t            repeat;
    unsigned long     userid;
    int               utcYear;
    int8_t            utcMonth;
    int8_t            utcDay;
    int8_t            utcHour;
    int8_t            utcMinute;
    int8_t            utcSecond;
    int8_t            posAcc;
    long              longitude;
    long              latitude;
    int8_t            posType;
    int               spare;
    int8_t            raim;
    int8_t            syncState;
    int8_t            slotTimeout;
    int               subMessage;
} Aismsg11;

typedef struct {
    int8_t             msgid;
    int8_t             repeat;
    unsigned long      userid;
    int8_t             sequence;
    unsigned long      destination;
    int8_t             retransmit;
    int8_t             spare;
    std::string        message;
} Aismsg12;

typedef struct {
    int8_t             msgid;
    int8_t             repeat;
    unsigned long      userid;
    int8_t             spare;
    unsigned long      destidOne;
    int8_t             sequenceOne;
    unsigned long      destidTwo;
    int8_t             sequenceTwo;
    unsigned long      destidThree;
    int8_t             sequenceThree;
    unsigned long      destidFour;
    int8_t             sequenceFour;
    int8_t             numAcks;
} Aismsg13;

typedef struct {
    int8_t             msgid;
    int8_t             repeat;
    unsigned long      userid;
    int8_t             spare;
    std::string        message;
} Aismsg14;

typedef struct {
    int8_t             msgid;
    int8_t             repeat;
    unsigned long      userid;
    int8_t             spareOne;
    unsigned long      destidOne;
    int8_t             msgidOneOne;
    int                offsetOneOne;
    int8_t             spareTwo;
    int8_t             msgidOneTwo;
    int                offsetOneTwo;
    int8_t             spareThree;
    unsigned long      destidTwo;
    int8_t             msgidTwoOne;
    int                offsetTwoOne;
    int8_t             spareFour;
    int8_t             numReqs;
} Aismsg15;

typedef struct {
    int8_t             msgid;
    int8_t             repeat;
    unsigned long      userid;
    int8_t             spareOne;
    unsigned long      destidA;
    int                offsetA;
    int                incrementA;
    unsigned long      destidB;
    int                offsetB;
    int                incrementB;
    int8_t             spareTwo;
    int8_t             numCmds;
} Aismsg16;

typedef struct {
    int8_t             msgid;
    int8_t             repeat;
    unsigned long      userid;
    int8_t             spareOne;
    long               longitude;
    long               latitude;
    int8_t             spareTwo;
    int8_t             msgType;
    int                stationId;
    int                zCount;
    int8_t             seqNum;
    int8_t             numWords;
    int8_t             health;
    SixbitResult       data;
} Aismsg17;

typedef struct {
    int8_t           msgid;
    int8_t           repeat;
    unsigned long    userid;
    uint8_t          regionalOne;
    int              sog;
    int8_t           posAcc;
    long             longitude;
    long             latitude;
    int              cog;
    int              aismsgTemp;
    int8_t           utcSec;
    int8_t           regionalTwo;
    int8_t           unitFlag;
    int8_t           displayFlag;
    int8_t           dscFlag;
    int8_t           bandFlag;
    int8_t           msgTwoTwoFlag;
    int8_t           modeFlag;
    int8_t           raim;
    int8_t           commState;
    Sotdma           sotdma;
    Itdma            itdma;
} Aismsg18;

typedef struct {
    int8_t           msgid;
    int8_t           repeat;
    unsigned long    userid;
    int8_t           regionalOne;
    int              sog;
    int8_t           posAcc;
    long             longitude;
    long             latitude;
    int              cog;
    int              aismsgTemp;
    int8_t           utcSec;
    int8_t           regionalTwo;
    std::string      name;
    uint8_t          shipType;
    int              dimBow;
    int              dimStern;
    int8_t           dimPort;
    int8_t           dimStarboard;
    int8_t           posType;
    int8_t           raim;
    int8_t           dte;
    int8_t           spare;
} Aismsg19;

typedef struct {
    int8_t           msgid;
    int8_t           repeat;
    unsigned long    userid;
    int8_t           spareOne;
    int              offsetOne;
    int8_t           slotsOne;
    int8_t           timeoutOne;
    int              incrementOne;
    int              offsetTwo;
    int8_t           slotsTwo;
    int8_t           timeoutTwo;
    int              incrementTwo;
    int              offsetThree;
    uint8_t          slotsThree;
    uint8_t          timeoutThree;
    int              incrementThree;
    int              offsetFour;
    int8_t           slotsFour;
    int8_t           timeoutFour;
    int              incrementFour;
    int8_t           spareTwo;
    int8_t           numCmds;
} Aismsg20;

typedef struct {
    int8_t          msgid;
    int8_t          repeat;
    unsigned long   userid;
    int8_t          atonType;
    std::string     name;
    int8_t          posAcc;
    long            longitude;
    long            latitude;
    int             dimBow;
    int             dimStern;
    int8_t          dimPort;
    int8_t          dimStarboard;
    int8_t          posType;
    int8_t          utcSec;
    int8_t          offPosition;
    uint8_t         regional;
    int8_t          raim;
    int8_t          aismsgTemp;
    int8_t          assigned;
    int8_t          spareOne;
    std::string     nameExt;
    int8_t          spareTwo;
} Aismsg21;

typedef struct {
    int8_t            msgid;
    int8_t            repeat;
    unsigned long     userid;
    int8_t            spareOne;
    int               channelA;
    int               channelB;
    int8_t            txrxMode;
    int8_t            power;
    long              neLongitude;
    long              neLatitude;
    unsigned long     addressedOne;
    long              swLongitude;
    long              swLatitude;
    unsigned long     addressedTwo;
    int8_t            addressed;
    int8_t            bwA;
    int8_t            bwB;
    int8_t            tzSize;
    unsigned long     spareTwo;
} Aismsg22;

typedef struct {
    int8_t              msgid;
    int8_t              repeat;
    unsigned long       userid;
    int8_t              spareOne;
    long                neLongitude;
    long                neLatitude;
    long                swLongitude;
    long                swLatitude;
    int8_t              stationType;
    uint8_t             shipType;
    unsigned long       spareTwo;
    int8_t              txrxMode;
    int8_t              reportInterval;
    int8_t              quietTime;
    int8_t              spareThree;
} Aismsg23;

typedef struct {
    int8_t           msgid;
    int8_t           repeat;
    unsigned long    userid;
    int8_t           partNumber;
    std::string      name;
    uint8_t          shipType;
    std::string      vendorId;
    std::string      callsign;
    int              dimBow;
    int              dimStern;
    int8_t           dimPort;
    int8_t           dimStarboard;
    int8_t           spare;
    int8_t           flags;
} Aismsg24;

static bool convertToSixbit(const SixbitResult& src, sixbit& dst)
{
    if (src.bitsData.empty()) {
        return false;
    }
    if (&src.bitsData == nullptr) {
        return false;
    }
    size_t data_length = src.bitsData.length();
    memset_s(dst.bits, SIXBIT_LEN, 0, SIXBIT_LEN);
    if (data_length > 0) {
        size_t copy_len = data_length;
        if (copy_len >= SIXBIT_LEN) {
            copy_len = SIXBIT_LEN - 1;
        }
        src.bitsData.copy(dst.bits, copy_len);
        dst.bits[copy_len] = '\0';
    } else {
        dst.bits[0] = '\0';
    }
    if (src.pointer >= 0 && static_cast<size_t>(src.pointer) < SIXBIT_LEN) {
        dst.p = dst.bits + src.pointer;
    } else {
        dst.p = dst.bits;
    }
    dst.remainder = src.remainder;
    dst.remainder_bits = src.remainderBits;
    return true;
}

static bool convertFromSixbit(const sixbit& src, SixbitResult& dst)
{
    dst.bitsData.assign(src.bits);
    if (src.p) {
        size_t offset = src.p - src.bits;
        size_t data_len = strlen(src.bits);
        
        if (offset <= data_len) {
            dst.pointer = static_cast<int>(offset);
        } else {
            dst.pointer = static_cast<int>(data_len);
        }
    } else {
        dst.pointer = 0;
    }
    
    dst.remainder = src.remainder;
    dst.remainderBits = src.remainder_bits;
    
    return true;
}

static void convertToTimeResult(timetag& src, TimeResult& dst)
{
    dst.month = static_cast<int8_t>(static_cast<unsigned char>(src.month));
    dst.day = static_cast<int8_t>(static_cast<unsigned char>(src.day));
    dst.hours = static_cast<int8_t>(static_cast<unsigned char>(src.hours));
    dst.minutes = static_cast<int8_t>(static_cast<unsigned char>(src.minutes));
}

static void convertToTimetag(const TimeResult& src, timetag& dst)
{
    dst.month = static_cast<char>(src.month);
    dst.day = static_cast<char>(src.day);
    dst.hours = static_cast<char>(src.hours);
    dst.minutes = static_cast<char>(src.minutes);
}

static bool convertToAisState(const AisState& src, ais_state& dst)
{
    dst.msgid = src.msgid;
    dst.sequence = src.sequence;
    dst.total = src.total;
    dst.num = src.num;
    dst.channel = static_cast<char>(src.channel);
    return convertToSixbit(src.sixState, dst.six_state);
}

static void convertFromAisState(const ais_state& src, AisState& dst)
{
    dst.msgid = src.msgid;
    dst.sequence = src.sequence;
    dst.total = src.total;
    dst.num = src.num;
    dst.channel = static_cast<int8_t>(src.channel);
    convertFromSixbit(src.six_state, dst.sixState);
}

static void convertToAismsg7(const aismsg_7& src, Aismsg7& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.spare = static_cast<int8_t>(src.spare);
    dst.destidOne = src.destid_1;
    dst.sequenceOne = static_cast<int8_t>(src.sequence_1);
    dst.destidTwo = src.destid_2;
    dst.sequenceTwo = static_cast<int8_t>(src.sequence_2);
    dst.destidThree = src.destid_3;
    dst.sequenceThree = static_cast<int8_t>(src.sequence_3);
    dst.destidFour = src.destid_4;
    dst.sequenceFour = static_cast<int8_t>(src.sequence_4);
    dst.numAcks = static_cast<int8_t>(src.num_acks);
}

aki::Value conv_sign_wrapper(double sign_bit, double value)
{
    int val = static_cast<int>(value);
    conv_sign(static_cast<unsigned int>(sign_bit), &val);
    return aki::Value(val);
}

aki::Value ais2ascii_wrapper(double value)
{
    char result = ais2ascii(static_cast<char>(value));
    return aki::Value(std::string(1, result));
}

aki::Value pos2ddd_wrapper(double latitude, double longitude)
{
    double lat_dd = 0.0,
    lon_ddd = 0.0;
    int result = pos2ddd (
        static_cast<long>(latitude),
        static_cast<long>(longitude),
        &lat_dd,
        &lon_ddd
    );
    aki::Value val = aki::Value::NewObject();
    val.Set("latitude", lat_dd);
    val.Set("longitude", lon_ddd);
    return val;
}

aki::Value pos2dmm_wrapper(double latitude, double longitude)
{
    short lat_dd = 0, long_ddd = 0;
    double lat_min = 0.0, long_min = 0.0;
    long lat = static_cast<long>(latitude);
    long lon = static_cast<long>(longitude);
    int result = pos2dmm(lat, lon, &lat_dd, &lat_min, &long_ddd, &long_min);
    aki::Value val = aki::Value::NewObject();
    val.Set("latDegrees", static_cast<double>(lat_dd));
    val.Set("latMinutes", lat_min);
    val.Set("lonDegrees", static_cast<double>(long_ddd));
    val.Set("lonMinutes", long_min);
    return val;
}

aki::Value convpos_wrapper(double latitude, double longitude)
{
    long lat = static_cast<long>(latitude);
    long lon = static_cast<long>(longitude);
    int result = conv_pos(&lat, &lon);
    aki::Value val = aki::Value::NewObject();
    val.Set("latitude", static_cast<double>(lat));
    val.Set("longitude", static_cast<double>(lon));
    return val;
}

int gettimetag_wrapper(SixbitResult *data, TimeResult *datetime)
{
    if (!data || !datetime) {
        return 1;
    }
    memset_s(datetime, sizeof(TimeResult), 0, sizeof(TimeResult));
    sixbit temp_state;
    if (!convertToSixbit(*data, temp_state)) {
        return 1;
    }
    timetag temp_datetime;
    convertToTimetag(*datetime, temp_datetime);
    int result = get_timetag(&temp_state, &temp_datetime);
    convertToTimeResult(temp_datetime, *datetime);
    convertFromSixbit(temp_state, *data);
    return result;
}

int assemble_vdm_wrapper(AisState *state, std::string str)
{
    if (!state) {
        return 1;
    }
    if (str.empty()) {
        return 4;
    }
    ais_state strState;
    memset_s(&strState, sizeof(ais_state), 0, sizeof(ais_state));
    convertToAisState(*state, strState);
    char* strBuffer = new char[str.length() + 1];
    strcpy_s(strBuffer, str.length() + 1, str.c_str());
    int result = assemble_vdm(&strState, strBuffer);
    delete[] strBuffer;
    if (result == 0 || result == 1) {
        convertFromAisState(strState, *state);
    }
    return result;
}

static void convertToAismsg1(const aismsg_1& src, Aismsg1& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.navStatus = static_cast<int8_t>(src.nav_status);
    dst.rot = static_cast<uint8_t>(src.rot);
    dst.sog = src.sog;
    dst.posAcc = static_cast<int8_t>(src.pos_acc);
    dst.longitude = src.longitude;
    dst.latitude = src.latitude;
    dst.cog = src.cog;
    dst.aismsgTemp = src.aismsg_temp;
    dst.utcSec = static_cast<int8_t>(src.utc_sec);
    dst.regional = static_cast<int8_t>(src.regional);
    dst.spare = static_cast<int8_t>(src.spare);
    dst.raim = static_cast<int8_t>(src.raim);
    dst.syncState = static_cast<int8_t>(src.sync_state);
    dst.slotTimeout = static_cast<int8_t>(src.slot_timeout);
    dst.subMessage = src.sub_message;
}

int parseais1_wrapper(AisState *state, Aismsg1 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_1 original_result;
    memset_s(&original_result, sizeof(aismsg_1), 0, sizeof(aismsg_1));
    int ret = parse_ais_1(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg1(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg2(const aismsg_2& src, Aismsg2& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.navStatus = static_cast<int8_t>(src.nav_status);
    dst.rot = static_cast<uint8_t>(src.rot);
    dst.sog = src.sog;
    dst.posAcc = static_cast<int8_t>(src.pos_acc);
    dst.longitude = src.longitude;
    dst.latitude = src.latitude;
    dst.cog = src.cog;
    dst.utcSec = src.utc_sec;
    dst.regional = static_cast<int8_t>(src.regional);
    dst.spare = static_cast<int8_t>(src.spare);
    dst.raim = static_cast<int8_t>(src.raim);
    dst.syncState = static_cast<int8_t>(src.sync_state);
    dst.slotTimeout = static_cast<int8_t>(src.slot_timeout);
    dst.subMessage = src.sub_message;
}

int parseais2_wrapper(AisState *state, Aismsg2 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_2 original_result;
    memset_s(&original_result, sizeof(aismsg_2), 0, sizeof(aismsg_2));
    int ret = parse_ais_2(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg2(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg3(const aismsg_3& src, Aismsg3& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.navStatus = static_cast<int8_t>(src.nav_status);
    dst.rot = static_cast<uint8_t>(src.rot);
    dst.sog = src.sog;
    dst.posAcc = static_cast<uint8_t>(src.pos_acc);
    dst.longitude = src.longitude;
    dst.latitude = src.latitude;
    dst.cog = src.cog;
    dst.aismsgTemp = src.aismsg_temp;
    dst.utcSec = src.utc_sec;
    dst.regional = static_cast<int8_t>(src.regional);
    dst.spare = static_cast<int8_t>(src.spare);
    dst.raim = static_cast<int8_t>(src.raim);
    dst.syncState = static_cast<int8_t>(src.sync_state);
    dst.slotIncrement = src.slot_increment;
    dst.numSlots = static_cast<int8_t>(src.num_slots);
    dst.keep = static_cast<int8_t>(src.keep);
}

int parseais3_wrapper(AisState *state, Aismsg3 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_3 original_result;
    memset_s(&original_result, sizeof(aismsg_3), 0, sizeof(aismsg_3));
    int ret = parse_ais_3(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg3(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg4(const aismsg_4& src, Aismsg4& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.utcYear = static_cast<int8_t>(src.utc_year);
    dst.utcMonth = static_cast<int8_t>(src.utc_month);
    dst.utcDay = static_cast<int8_t>(src.utc_day);
    dst.utcHour = static_cast<int8_t>(src.utc_hour);
    dst.utcMinute = static_cast<int8_t>(src.utc_minute);
    dst.utcSecond = static_cast<int8_t>(src.utc_second);
    dst.posAcc = static_cast<int8_t>(src.pos_acc);
    dst.longitude = src.longitude;
    dst.latitude = src.latitude;
    dst.posType = static_cast<int8_t>(src.pos_type);
    dst.spare = src.spare;
    dst.raim = static_cast<int8_t>(src.raim);
    dst.syncState = static_cast<int8_t>(src.sync_state);
    dst.slotTimeout = static_cast<int8_t>(src.slot_timeout);
    dst.subMessage = src.sub_message;
}

int parseais4_wrapper(AisState *state, Aismsg4 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_4 original_result;
    memset_s(&original_result, sizeof(aismsg_4), 0, sizeof(aismsg_4));
    int ret = parse_ais_4(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg4(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg5(const aismsg_5& src, Aismsg5& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.version = static_cast<int8_t>(src.version);
    dst.imo = src.imo;
    dst.callsign.assign(src.callsign);
    dst.name.assign(src.name);
    dst.shipType = static_cast<uint8_t>(src.ship_type);
    dst.dimBow = src.dim_bow;
    dst.dimStern = src.dim_stern;
    dst.dimPort = static_cast<int8_t>(src.dim_port);
    dst.dimStarboard = static_cast<int8_t>(src.dim_starboard);
    dst.posType = static_cast<int8_t>(src.pos_type);
    dst.eta = src.eta;
    dst.draught = static_cast<uint8_t>(src.draught);
    dst.dest.assign(src.dest);
    dst.dte = static_cast<int8_t>(src.dte);
    dst.spare = static_cast<int8_t>(src.spare);
}

int parseais5_wrapper(AisState *state, Aismsg5 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_5 original_result;
    memset_s(&original_result, sizeof(aismsg_5), 0, sizeof(aismsg_5));
    int ret = parse_ais_5(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg5(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg6(const aismsg_6& src, Aismsg6& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.sequence = static_cast<int8_t>(src.sequence);
    dst.destination = src.destination;
    dst.retransmit = static_cast<int8_t>(src.retransmit);
    dst.spare = static_cast<int8_t>(src.spare);
    dst.appid = src.app_id;
    convertFromSixbit(src.data, dst.data);
}

int parseais6_wrapper(AisState *state, Aismsg6 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    if (!convertToAisState(*state, original_state)) {
        return 1;
    }
    aismsg_6 original_result;
    memset_s(&original_result, sizeof(aismsg_6), 0, sizeof(aismsg_6));
    int ret = parse_ais_6(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg6(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

int parseais7_wrapper(AisState *state, Aismsg7 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_7 original_result;
    memset_s(&original_result, sizeof(aismsg_7), 0, sizeof(aismsg_7));
    int ret = parse_ais_7(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg7(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg8(const aismsg_8& src, Aismsg8& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.spare = static_cast<int8_t>(src.spare);
    dst.appid = src.app_id;
    convertFromSixbit(src.data, dst.data);
}

int parseais8_wrapper(AisState *state, Aismsg8 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    if (!convertToAisState(*state, original_state)) {
        return 1;
    }
    aismsg_8 original_result;
    memset_s(&original_result, sizeof(aismsg_8), 0, sizeof(aismsg_8));
    int ret = parse_ais_8(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg8(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertFromAismsg9(const aismsg_9& src, Aismsg9& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.altitude = src.altitude;
    dst.sog = src.sog;
    dst.posAcc = static_cast<int8_t>(src.pos_acc);
    dst.longitude = src.longitude;
    dst.latitude = src.latitude;
    dst.cog = src.cog;
    dst.utcSec = static_cast<int8_t>(src.utc_sec);
    dst.regional = static_cast<int8_t>(src.regional);
    dst.dte = static_cast<int8_t>(src.dte);
    dst.spare = static_cast<int8_t>(src.spare);
    dst.assigned = static_cast<int8_t>(src.assigned);
    dst.raim = static_cast<int8_t>(src.raim);
    dst.commState = static_cast<int8_t>(src.comm_state);
    if (src.comm_state == 0) {
        dst.sotdma.syncState = static_cast<int8_t>(src.sotdma.sync_state);
        dst.sotdma.slotTimeout = static_cast<int8_t>(src.sotdma.slot_timeout);
        dst.sotdma.subMessage = src.sotdma.sub_message;
    } else {
        dst.itdma.syncState = static_cast<int8_t>(src.itdma.sync_state);
        dst.itdma.slotInc = src.itdma.slot_inc;
        dst.itdma.numSlots = static_cast<int8_t>(src.itdma.num_slots);
        dst.itdma.keepFlag = static_cast<int8_t>(src.itdma.keep_flag);
    }
}

int parseais9_wrapper(AisState *state, Aismsg9 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    if (!convertToAisState(*state, original_state)) {
        return 1;
    }
    aismsg_9 original_result;
    memset_s(&original_result, sizeof(aismsg_9), 0, sizeof(aismsg_9));
    int ret = parse_ais_9(&original_state, &original_result);
    if (ret == 0) {
        convertFromAismsg9(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg10(const aismsg_10& src, Aismsg10& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.spareOne = static_cast<int8_t>(src.spare1);
    dst.destination = src.destination;
    dst.spareTwo = static_cast<int8_t>(src.spare2);
}

int parseais10_wrapper(AisState *state, Aismsg10 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    if (!convertToAisState(*state, original_state)) {
        return 1;
    }
    aismsg_10 original_result;
    memset_s(&original_result, sizeof(aismsg_10), 0, sizeof(aismsg_10));
    int ret = parse_ais_10(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg10(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg11(const aismsg_11& src, Aismsg11& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.utcYear = src.utc_year;
    dst.utcMonth = static_cast<int8_t>(src.utc_month);
    dst.utcDay = static_cast<int8_t>(src.utc_day);
    dst.utcHour = static_cast<int8_t>(src.utc_hour);
    dst.utcMinute = static_cast<int8_t>(src.utc_minute);
    dst.utcSecond = static_cast<int8_t>(src.utc_second);
    dst.posAcc = static_cast<int8_t>(src.pos_acc);
    dst.longitude = src.longitude;
    dst.latitude = src.latitude;
    dst.posType = static_cast<int8_t>(src.pos_type);
    dst.spare = src.spare;
    dst.raim = static_cast<int8_t>(src.raim);
    dst.syncState = static_cast<int8_t>(src.sync_state);
    dst.slotTimeout = static_cast<int8_t>(src.slot_timeout);
    dst.subMessage = src.sub_message;
}

int parseais11_wrapper(AisState *state, Aismsg11 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    if (!convertToAisState(*state, original_state)) {
        return 1;
    }
    aismsg_11 original_result;
    memset_s(&original_result, sizeof(aismsg_11), 0, sizeof(aismsg_11));
    int ret = parse_ais_11(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg11(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertFromAismsg12(const aismsg_12& src, Aismsg12& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.sequence = static_cast<int8_t>(src.sequence);
    dst.destination = src.destination;
    dst.retransmit = static_cast<int8_t>(src.retransmit);
    dst.spare = static_cast<int8_t>(src.spare);
    dst.message.assign(src.message);
}

int parseais12_wrapper(AisState *state, Aismsg12 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    if (!convertToAisState(*state, original_state)) {
        return 1;
    }
    aismsg_12 original_result;
    memset_s(&original_result, sizeof(aismsg_12), 0, sizeof(aismsg_12));
    int ret = parse_ais_12(&original_state, &original_result);
    if (ret == 0) {
        convertFromAismsg12(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertFromAismsg13(const aismsg_13& src, Aismsg13& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.spare = static_cast<int8_t>(src.spare);
    dst.destidOne = src.destid_1;
    dst.sequenceOne = static_cast<int8_t>(src.sequence_1);
    dst.destidTwo = src.destid_2;
    dst.sequenceTwo = static_cast<int8_t>(src.sequence_2);
    dst.destidThree = src.destid_3;
    dst.sequenceThree = static_cast<int8_t>(src.sequence_3);
    dst.destidFour = src.destid_4;
    dst.sequenceFour = static_cast<int8_t>(src.sequence_4);
    dst.numAcks = static_cast<int8_t>(src.num_acks);
}

int parseais13_wrapper(AisState *state, Aismsg13 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    if (!convertToAisState(*state, original_state)) {
        return 1;
    }
    aismsg_13 original_result;
    memset_s(&original_result, sizeof(aismsg_13), 0, sizeof(aismsg_13));
    int ret = parse_ais_13(&original_state, &original_result);
    if (ret == 0) {
        convertFromAismsg13(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertFromAismsg14(const aismsg_14& src, Aismsg14& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.spare = static_cast<int8_t>(src.spare);
    dst.message.assign(src.message);
}

int parseais14_wrapper(AisState *state, Aismsg14 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    if (!convertToAisState(*state, original_state)) {
        return 1;
    }
    aismsg_14 original_result;
    memset_s(&original_result, sizeof(aismsg_14), 0, sizeof(aismsg_14));
    int ret = parse_ais_14(&original_state, &original_result);
    if (ret == 0) {
        convertFromAismsg14(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg15(const aismsg_15& src, Aismsg15& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.spareOne = static_cast<int8_t>(src.spare1);
    dst.destidOne = src.destid1;
    dst.msgidOneOne = static_cast<int8_t>(src.msgid1_1);
    dst.offsetOneOne = static_cast<int>(src.offset1_1);
    dst.spareTwo = static_cast<int8_t>(src.spare2);
    dst.msgidOneTwo = static_cast<int8_t>(src.msgid1_2);
    dst.offsetOneTwo = static_cast<int>(src.offset1_2);
    dst.spareThree = static_cast<int8_t>(src.spare3);
    dst.destidTwo = src.destid2;
    dst.msgidTwoOne = static_cast<int8_t>(src.msgid2_1);
    dst.offsetTwoOne = static_cast<int>(src.offset2_1);
    dst.spareFour = static_cast<int8_t>(src.spare4);
    dst.numReqs = static_cast<int8_t>(src.num_reqs);
}

int parseais15_wrapper(AisState *state, Aismsg15 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_15 original_result;
    memset_s(&original_result, sizeof(aismsg_15), 0, sizeof(aismsg_15));
    int ret = parse_ais_15(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg15(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg16(const aismsg_16& src, Aismsg16& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.spareOne = static_cast<int8_t>(src.spare1);
    dst.destidA = src.destid_a;
    dst.offsetA = static_cast<int>(src.offset_a);
    dst.incrementA = static_cast<int>(src.increment_a);
    dst.destidB = src.destid_b;
    dst.offsetB = static_cast<int>(src.offset_b);
    dst.incrementB = static_cast<int>(src.increment_b);
    dst.spareTwo = static_cast<int8_t>(src.spare2);
    dst.numCmds = static_cast<int8_t>(src.num_cmds);
}

int parseais16_wrapper(AisState *state, Aismsg16 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_16 original_result;
    memset_s(&original_result, sizeof(aismsg_16), 0, sizeof(aismsg_16));
    int ret = parse_ais_16(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg16(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg17(const aismsg_17& src, Aismsg17& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.spareOne = static_cast<int8_t>(src.spare1);
    dst.longitude = src.longitude;
    dst.latitude = src.latitude;
    dst.spareTwo = static_cast<int8_t>(src.spare2);
    dst.msgType = static_cast<int8_t>(src.msg_type);
    dst.stationId = static_cast<int>(src.station_id);
    dst.zCount = static_cast<int>(src.z_count);
    dst.seqNum = static_cast<int8_t>(src.seq_num);
    dst.numWords = static_cast<int8_t>(src.num_words);
    dst.health = static_cast<int8_t>(src.health);
    convertFromSixbit(src.data, dst.data);
}

int parseais17_wrapper(AisState *state, Aismsg17 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_17 original_result;
    memset_s(&original_result, sizeof(aismsg_17), 0, sizeof(aismsg_17));
    int ret = parse_ais_17(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg17(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg18(const aismsg_18& src, Aismsg18& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.regionalOne = static_cast<uint8_t>(src.regional1);
    dst.sog = static_cast<int>(src.sog);
    dst.posAcc = static_cast<int8_t>(src.pos_acc);
    dst.longitude = src.longitude;
    dst.latitude = src.latitude;
    dst.cog = static_cast<int>(src.cog);
    dst.aismsgTemp = static_cast<int>(src.aismsg_temp);
    dst.utcSec = static_cast<int8_t>(src.utc_sec);
    dst.regionalTwo = static_cast<int8_t>(src.regional2);
    dst.unitFlag = static_cast<int8_t>(src.unit_flag);
    dst.displayFlag = static_cast<int8_t>(src.display_flag);
    dst.dscFlag = static_cast<int8_t>(src.dsc_flag);
    dst.bandFlag = static_cast<int8_t>(src.band_flag);
    dst.msgTwoTwoFlag = static_cast<int8_t>(src.msg22_flag);
    dst.modeFlag = static_cast<int8_t>(src.mode_flag);
    dst.raim = static_cast<int8_t>(src.raim);
    dst.commState = static_cast<int8_t>(src.comm_state);
    if (src.comm_state == 0) {
        dst.sotdma.syncState = static_cast<int8_t>(src.sotdma.sync_state);
        dst.sotdma.slotTimeout = static_cast<int8_t>(src.sotdma.slot_timeout);
        dst.sotdma.subMessage = src.sotdma.sub_message;
    } else {
        dst.itdma.syncState = static_cast<int8_t>(src.itdma.sync_state);
        dst.itdma.slotInc = src.itdma.slot_inc;
        dst.itdma.numSlots = static_cast<int8_t>(src.itdma.num_slots);
        dst.itdma.keepFlag = static_cast<int8_t>(src.itdma.keep_flag);
    }
}

int parseais18_wrapper(AisState *state, Aismsg18 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_18 original_result;
    memset_s(&original_result, sizeof(aismsg_18), 0, sizeof(aismsg_18));
    int ret = parse_ais_18(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg18(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg19(const aismsg_19& src, Aismsg19& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.regionalOne = static_cast<int8_t>(src.regional1);
    dst.sog = static_cast<int>(src.sog);
    dst.posAcc = static_cast<int8_t>(src.pos_acc);
    dst.longitude = src.longitude;
    dst.latitude = src.latitude;
    dst.cog = static_cast<int>(src.cog);
    dst.aismsgTemp = static_cast<int>(src.aismsg_temp);
    dst.utcSec = static_cast<int8_t>(src.utc_sec);
    dst.regionalTwo = static_cast<int8_t>(src.regional2);
    dst.name.assign(src.name);
    dst.shipType = static_cast<uint8_t>(src.ship_type);
    dst.dimBow = static_cast<int>(src.dim_bow);
    dst.dimStern = static_cast<int>(src.dim_stern);
    dst.dimPort = static_cast<int8_t>(src.dim_port);
    dst.dimStarboard = static_cast<int8_t>(src.dim_starboard);
    dst.posType = static_cast<int8_t>(src.pos_type);
    dst.raim = static_cast<int8_t>(src.raim);
    dst.dte = static_cast<int8_t>(src.dte);
    dst.spare = static_cast<int8_t>(src.spare);
}

int parseais19_wrapper(AisState *state, Aismsg19 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_19 original_result;
    memset_s(&original_result, sizeof(aismsg_19), 0, sizeof(aismsg_19));
    int ret = parse_ais_19(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg19(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg20(const aismsg_20& src, Aismsg20& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.spareOne = static_cast<int8_t>(src.spare1);
    dst.offsetOne = static_cast<int>(src.offset1);
    dst.slotsOne = static_cast<int8_t>(src.slots1);
    dst.timeoutOne = static_cast<int8_t>(src.timeout1);
    dst.incrementOne = static_cast<int>(src.increment1);
    dst.offsetTwo = static_cast<int>(src.offset2);
    dst.slotsTwo = static_cast<int8_t>(src.slots2);
    dst.timeoutTwo = static_cast<int8_t>(src.timeout2);
    dst.incrementTwo = static_cast<int>(src.increment2);
    dst.offsetThree = static_cast<int>(src.offset3);
    dst.slotsThree = static_cast<int8_t>(src.slots3);
    dst.timeoutThree = static_cast<int8_t>(src.timeout3);
    dst.incrementThree = static_cast<int>(src.increment3);
    dst.offsetFour = static_cast<int>(src.offset4);
    dst.slotsFour = static_cast<int8_t>(src.slots4);
    dst.timeoutFour = static_cast<int8_t>(src.timeout4);
    dst.incrementFour = static_cast<int>(src.increment4);
    dst.spareTwo = static_cast<int8_t>(src.spare2);
    dst.numCmds = static_cast<int8_t>(src.num_cmds);
}

int parseais20_wrapper(AisState *state, Aismsg20 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_20 original_result;
    memset_s(&original_result, sizeof(aismsg_20), 0, sizeof(aismsg_20));
    int ret = parse_ais_20(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg20(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg21(const aismsg_21& src, Aismsg21& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.atonType = static_cast<int8_t>(src.aton_type);
    dst.name.assign(src.name);
    dst.posAcc = static_cast<int8_t>(src.pos_acc);
    dst.longitude = src.longitude;
    dst.latitude = src.latitude;
    dst.dimBow = static_cast<int>(src.dim_bow);
    dst.dimStern = static_cast<int>(src.dim_stern);
    dst.dimPort = static_cast<int8_t>(src.dim_port);
    dst.dimStarboard = static_cast<int8_t>(src.dim_starboard);
    dst.posType = static_cast<int8_t>(src.pos_type);
    dst.utcSec = static_cast<int8_t>(src.utc_sec);
    dst.offPosition = static_cast<int8_t>(src.off_position);
    dst.regional = static_cast<uint8_t>(src.regional);
    dst.raim = static_cast<int8_t>(src.raim);
    dst.aismsgTemp = static_cast<int8_t>(src.aismsg_temp);
    dst.assigned = static_cast<int8_t>(src.assigned);
    dst.spareOne = static_cast<int8_t>(src.spare1);
    dst.nameExt.assign(src.name_ext);
    dst.spareTwo = static_cast<int8_t>(src.spare2);
}

int parseais21_wrapper(AisState *state, Aismsg21 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_21 original_result;
    memset_s(&original_result, sizeof(aismsg_21), 0, sizeof(aismsg_21));
    int ret = parse_ais_21(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg21(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertFromAismsg22(const aismsg_22& src, Aismsg22& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.spareOne = static_cast<int8_t>(src.spare1);
    dst.channelA = src.channel_a;
    dst.channelB = src.channel_b;
    dst.txrxMode = static_cast<int8_t>(src.txrx_mode);
    dst.power = static_cast<int8_t>(src.power);
    dst.neLongitude = src.NE_longitude;
    dst.neLatitude = src.NE_latitude;
    dst.addressedOne = src.addressed_1;
    dst.swLongitude = src.SW_longitude;
    dst.swLatitude = src.SW_latitude;
    dst.addressedTwo = src.addressed_2;
    dst.addressed = static_cast<int8_t>(src.addressed);
    dst.bwA = static_cast<int8_t>(src.bw_a);
    dst.bwB = static_cast<int8_t>(src.bw_b);
    dst.tzSize = static_cast<int8_t>(src.tz_size);
    dst.spareTwo = src.spare2;
}

int parseais22_wrapper(AisState *state, Aismsg22 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    if (!convertToAisState(*state, original_state)) {
        return 1;
    }
    aismsg_22 original_result;
    memset_s(&original_result, sizeof(aismsg_22), 0, sizeof(aismsg_23));
    int ret = parse_ais_22(&original_state, &original_result);
    if (ret == 0) {
        convertFromAismsg22(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertFromAismsg23(const aismsg_23& src, Aismsg23& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.spareOne = static_cast<int8_t>(src.spare1);
    dst.neLongitude = src.NE_longitude;
    dst.neLatitude = src.NE_latitude;
    dst.swLongitude = src.SW_longitude;
    dst.swLatitude = src.SW_latitude;
    dst.stationType = static_cast<int8_t>(src.station_type);
    dst.shipType = static_cast<uint8_t>(src.ship_type);
    dst.spareTwo = src.spare2;
    dst.txrxMode = static_cast<int8_t>(src.txrx_mode);
    dst.reportInterval = static_cast<int8_t>(src.report_interval);
    dst.quietTime = static_cast<int8_t>(src.quiet_time);
    dst.spareThree = static_cast<int8_t>(src.spare3);
}

int parseais23_wrapper(AisState *state, Aismsg23 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    if (!convertToAisState(*state, original_state)) {
        return 1;
    }
    aismsg_23 original_result;
    memset_s(&original_result, sizeof(aismsg_23), 0, sizeof(aismsg_23));
    int ret = parse_ais_23(&original_state, &original_result);
    if (ret == 0) {
        convertFromAismsg23(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

static void convertToAismsg24(const aismsg_24& src, Aismsg24& dst)
{
    dst.msgid = static_cast<int8_t>(src.msgid);
    dst.repeat = static_cast<int8_t>(src.repeat);
    dst.userid = src.userid;
    dst.partNumber = static_cast<int8_t>(src.part_number);
    dst.name.assign(src.name);
    dst.shipType = static_cast<uint8_t>(src.ship_type);
    dst.vendorId.assign(src.vendor_id);
    dst.callsign.assign(src.callsign);
    dst.dimBow = static_cast<int>(src.dim_bow);
    dst.dimStern = static_cast<int>(src.dim_stern);
    dst.dimPort = static_cast<int8_t>(src.dim_port);
    dst.dimStarboard = static_cast<int8_t>(src.dim_starboard);
    dst.spare = static_cast<int8_t>(src.spare);
    dst.flags = static_cast<int8_t>(src.flags);
}

int parseais24_wrapper(AisState *state, Aismsg24 *result)
{
    if (!state || !result) {
        return 1;
    }
    ais_state original_state;
    convertToAisState(*state, original_state);
    aismsg_24 original_result;
    memset_s(&original_result, sizeof(aismsg_24), 0, sizeof(aismsg_24));
    int ret = parse_ais_24(&original_state, &original_result);
    if (ret == 0) {
        convertToAismsg24(original_result, *result);
        convertFromAisState(original_state, *state);
    }
    return ret;
}

JSBIND_CLASS(SixbitResult)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(bitsData);
    JSBIND_PROPERTY(pointer);
    JSBIND_PROPERTY(remainder);
    JSBIND_PROPERTY(remainderBits);
}

JSBIND_CLASS(TimeResult)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(month);
    JSBIND_PROPERTY(day);
    JSBIND_PROPERTY(hours);
    JSBIND_PROPERTY(minutes);
}

JSBIND_CLASS(AisState)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(sequence);
    JSBIND_PROPERTY(total);
    JSBIND_PROPERTY(num);
    JSBIND_PROPERTY(channel);
    JSBIND_PROPERTY(sixState);
}

JSBIND_CLASS(Aismsg1)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(navStatus);
    JSBIND_PROPERTY(rot);
    JSBIND_PROPERTY(sog);
    JSBIND_PROPERTY(posAcc);
    JSBIND_PROPERTY(longitude);
    JSBIND_PROPERTY(latitude);
    JSBIND_PROPERTY(cog);
    JSBIND_PROPERTY(aismsgTemp);
    JSBIND_PROPERTY(utcSec);
    JSBIND_PROPERTY(regional);
    JSBIND_PROPERTY(spare);
    JSBIND_PROPERTY(raim);
    JSBIND_PROPERTY(syncState);
    JSBIND_PROPERTY(slotTimeout);
    JSBIND_PROPERTY(subMessage);
}

JSBIND_CLASS(Aismsg2)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(navStatus);
    JSBIND_PROPERTY(rot);
    JSBIND_PROPERTY(sog);
    JSBIND_PROPERTY(posAcc);
    JSBIND_PROPERTY(longitude);
    JSBIND_PROPERTY(latitude);
    JSBIND_PROPERTY(cog);
    JSBIND_PROPERTY(aismsgTemp);
    JSBIND_PROPERTY(utcSec);
    JSBIND_PROPERTY(regional);
    JSBIND_PROPERTY(spare);
    JSBIND_PROPERTY(raim);
    JSBIND_PROPERTY(syncState);
    JSBIND_PROPERTY(slotTimeout);
    JSBIND_PROPERTY(subMessage);
}

JSBIND_CLASS(Aismsg3)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(navStatus);
    JSBIND_PROPERTY(rot);
    JSBIND_PROPERTY(sog);
    JSBIND_PROPERTY(posAcc);
    JSBIND_PROPERTY(longitude);
    JSBIND_PROPERTY(latitude);
    JSBIND_PROPERTY(cog);
    JSBIND_PROPERTY(aismsgTemp);
    JSBIND_PROPERTY(utcSec);
    JSBIND_PROPERTY(regional);
    JSBIND_PROPERTY(spare);
    JSBIND_PROPERTY(raim);
    JSBIND_PROPERTY(syncState);
    JSBIND_PROPERTY(slotIncrement);
    JSBIND_PROPERTY(numSlots);
    JSBIND_PROPERTY(keep);
}

JSBIND_CLASS(Aismsg4)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(utcYear);
    JSBIND_PROPERTY(utcMonth);
    JSBIND_PROPERTY(utcDay);
    JSBIND_PROPERTY(utcHour);
    JSBIND_PROPERTY(utcMinute);
    JSBIND_PROPERTY(utcSecond);
    JSBIND_PROPERTY(posAcc);
    JSBIND_PROPERTY(longitude);
    JSBIND_PROPERTY(latitude);
    JSBIND_PROPERTY(posType);
    JSBIND_PROPERTY(spare);
    JSBIND_PROPERTY(raim);
    JSBIND_PROPERTY(syncState);
    JSBIND_PROPERTY(slotTimeout);
    JSBIND_PROPERTY(subMessage);
}

JSBIND_CLASS(Aismsg5)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(version);
    JSBIND_PROPERTY(imo);
    JSBIND_PROPERTY(callsign);
    JSBIND_PROPERTY(name);
    JSBIND_PROPERTY(shipType);
    JSBIND_PROPERTY(dimBow);
    JSBIND_PROPERTY(dimStern);
    JSBIND_PROPERTY(dimPort);
    JSBIND_PROPERTY(dimStarboard);
    JSBIND_PROPERTY(posType);
    JSBIND_PROPERTY(eta);
    JSBIND_PROPERTY(draught);
    JSBIND_PROPERTY(dest);
    JSBIND_PROPERTY(dte);
    JSBIND_PROPERTY(spare);
}

JSBIND_CLASS(Aismsg6)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(sequence);
    JSBIND_PROPERTY(destination);
    JSBIND_PROPERTY(retransmit);
    JSBIND_PROPERTY(spare);
    JSBIND_PROPERTY(appid);
    JSBIND_PROPERTY(data);
}

JSBIND_CLASS(Aismsg7)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(spare);
    JSBIND_PROPERTY(destidOne);
    JSBIND_PROPERTY(sequenceOne);
    JSBIND_PROPERTY(destidTwo);
    JSBIND_PROPERTY(sequenceTwo);
    JSBIND_PROPERTY(destidThree);
    JSBIND_PROPERTY(sequenceThree);
    JSBIND_PROPERTY(destidFour);
    JSBIND_PROPERTY(sequenceFour);
    JSBIND_PROPERTY(numAcks);
}

JSBIND_CLASS(Aismsg8)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(spare);
    JSBIND_PROPERTY(appid);
    JSBIND_PROPERTY(data);
}

JSBIND_CLASS(Sotdma)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(syncState);
    JSBIND_PROPERTY(slotTimeout);
    JSBIND_PROPERTY(subMessage);
}

JSBIND_CLASS(Itdma)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(syncState);
    JSBIND_PROPERTY(slotInc);
    JSBIND_PROPERTY(numSlots);
    JSBIND_PROPERTY(keepFlag);
}

JSBIND_CLASS(Aismsg9)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(altitude);
    JSBIND_PROPERTY(sog);
    JSBIND_PROPERTY(posAcc);
    JSBIND_PROPERTY(longitude);
    JSBIND_PROPERTY(latitude);
    JSBIND_PROPERTY(cog);
    JSBIND_PROPERTY(utcSec);
    JSBIND_PROPERTY(regional);
    JSBIND_PROPERTY(dte);
    JSBIND_PROPERTY(spare);
    JSBIND_PROPERTY(assigned);
    JSBIND_PROPERTY(raim);
    JSBIND_PROPERTY(commState);
    JSBIND_PROPERTY(sotdma);
    JSBIND_PROPERTY(itdma);
}

JSBIND_CLASS(Aismsg10)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(spareOne);
    JSBIND_PROPERTY(destination);
    JSBIND_PROPERTY(spareTwo);
}

JSBIND_CLASS(Aismsg11)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(utcYear);
    JSBIND_PROPERTY(utcMonth);
    JSBIND_PROPERTY(utcDay);
    JSBIND_PROPERTY(utcHour);
    JSBIND_PROPERTY(utcMinute);
    JSBIND_PROPERTY(utcSecond);
    JSBIND_PROPERTY(posAcc);
    JSBIND_PROPERTY(longitude);
    JSBIND_PROPERTY(latitude);
    JSBIND_PROPERTY(posType);
    JSBIND_PROPERTY(spare);
    JSBIND_PROPERTY(raim);
    JSBIND_PROPERTY(syncState);
    JSBIND_PROPERTY(slotTimeout);
    JSBIND_PROPERTY(subMessage);
}

JSBIND_CLASS(Aismsg12)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(sequence);
    JSBIND_PROPERTY(destination);
    JSBIND_PROPERTY(retransmit);
    JSBIND_PROPERTY(spare);
    JSBIND_PROPERTY(message);
}

JSBIND_CLASS(Aismsg13)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(spare);
    JSBIND_PROPERTY(destidOne);
    JSBIND_PROPERTY(sequenceOne);
    JSBIND_PROPERTY(destidTwo);
    JSBIND_PROPERTY(sequenceTwo);
    JSBIND_PROPERTY(destidThree);
    JSBIND_PROPERTY(sequenceThree);
    JSBIND_PROPERTY(destidFour);
    JSBIND_PROPERTY(sequenceFour);
    JSBIND_PROPERTY(numAcks);
}

JSBIND_CLASS(Aismsg14)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(spare);
    JSBIND_PROPERTY(message);
}

JSBIND_CLASS(Aismsg15)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(spareOne);
    JSBIND_PROPERTY(destidOne);
    JSBIND_PROPERTY(msgidOneOne);
    JSBIND_PROPERTY(offsetOneOne);
    JSBIND_PROPERTY(spareTwo);
    JSBIND_PROPERTY(msgidOneTwo);
    JSBIND_PROPERTY(offsetOneTwo);
    JSBIND_PROPERTY(spareThree);
    JSBIND_PROPERTY(destidTwo);
    JSBIND_PROPERTY(msgidTwoOne);
    JSBIND_PROPERTY(offsetTwoOne);
    JSBIND_PROPERTY(spareFour);
    JSBIND_PROPERTY(numReqs);
}

JSBIND_CLASS(Aismsg16)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(spareOne);
    JSBIND_PROPERTY(destidA);
    JSBIND_PROPERTY(offsetA);
    JSBIND_PROPERTY(incrementA);
    JSBIND_PROPERTY(destidB);
    JSBIND_PROPERTY(offsetB);
    JSBIND_PROPERTY(incrementB);
    JSBIND_PROPERTY(spareTwo);
    JSBIND_PROPERTY(numCmds);
}

JSBIND_CLASS(Aismsg17)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(spareOne);
    JSBIND_PROPERTY(longitude);
    JSBIND_PROPERTY(latitude);
    JSBIND_PROPERTY(spareTwo);
    JSBIND_PROPERTY(msgType);
    JSBIND_PROPERTY(stationId);
    JSBIND_PROPERTY(zCount);
    JSBIND_PROPERTY(seqNum);
    JSBIND_PROPERTY(numWords);
    JSBIND_PROPERTY(health);
    JSBIND_PROPERTY(data);
}

JSBIND_CLASS(Aismsg18)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(regionalOne);
    JSBIND_PROPERTY(sog);
    JSBIND_PROPERTY(posAcc);
    JSBIND_PROPERTY(longitude);
    JSBIND_PROPERTY(latitude);
    JSBIND_PROPERTY(cog);
    JSBIND_PROPERTY(aismsgTemp);
    JSBIND_PROPERTY(utcSec);
    JSBIND_PROPERTY(regionalTwo);
    JSBIND_PROPERTY(unitFlag);
    JSBIND_PROPERTY(displayFlag);
    JSBIND_PROPERTY(dscFlag);
    JSBIND_PROPERTY(bandFlag);
    JSBIND_PROPERTY(msgTwoTwoFlag);
    JSBIND_PROPERTY(modeFlag);
    JSBIND_PROPERTY(raim);
    JSBIND_PROPERTY(commState);
    JSBIND_PROPERTY(sotdma);
    JSBIND_PROPERTY(itdma);
}

JSBIND_CLASS(Aismsg19)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(regionalOne);
    JSBIND_PROPERTY(sog);
    JSBIND_PROPERTY(posAcc);
    JSBIND_PROPERTY(longitude);
    JSBIND_PROPERTY(latitude);
    JSBIND_PROPERTY(cog);
    JSBIND_PROPERTY(aismsgTemp);
    JSBIND_PROPERTY(utcSec);
    JSBIND_PROPERTY(regionalTwo);
    JSBIND_PROPERTY(name);
    JSBIND_PROPERTY(shipType);
    JSBIND_PROPERTY(dimBow);
    JSBIND_PROPERTY(dimStern);
    JSBIND_PROPERTY(dimPort);
    JSBIND_PROPERTY(dimStarboard);
    JSBIND_PROPERTY(posType);
    JSBIND_PROPERTY(raim);
    JSBIND_PROPERTY(dte);
    JSBIND_PROPERTY(spare);
}

JSBIND_CLASS(Aismsg20)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(spareOne);
    JSBIND_PROPERTY(offsetOne);
    JSBIND_PROPERTY(slotsOne);
    JSBIND_PROPERTY(timeoutOne);
    JSBIND_PROPERTY(incrementOne);
    JSBIND_PROPERTY(offsetTwo);
    JSBIND_PROPERTY(slotsTwo);
    JSBIND_PROPERTY(timeoutTwo);
    JSBIND_PROPERTY(incrementTwo);
    JSBIND_PROPERTY(offsetThree);
    JSBIND_PROPERTY(slotsThree);
    JSBIND_PROPERTY(timeoutThree);
    JSBIND_PROPERTY(incrementThree);
    JSBIND_PROPERTY(offsetFour);
    JSBIND_PROPERTY(slotsFour);
    JSBIND_PROPERTY(timeoutFour);
    JSBIND_PROPERTY(incrementFour);
    JSBIND_PROPERTY(spareTwo);
    JSBIND_PROPERTY(numCmds);
}

JSBIND_CLASS(Aismsg21)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(atonType);
    JSBIND_PROPERTY(name);
    JSBIND_PROPERTY(posAcc);
    JSBIND_PROPERTY(longitude);
    JSBIND_PROPERTY(latitude);
    JSBIND_PROPERTY(dimBow);
    JSBIND_PROPERTY(dimStern);
    JSBIND_PROPERTY(dimPort);
    JSBIND_PROPERTY(dimStarboard);
    JSBIND_PROPERTY(posType);
    JSBIND_PROPERTY(utcSec);
    JSBIND_PROPERTY(offPosition);
    JSBIND_PROPERTY(regional);
    JSBIND_PROPERTY(raim);
    JSBIND_PROPERTY(aismsgTemp);
    JSBIND_PROPERTY(assigned);
    JSBIND_PROPERTY(spareOne);
    JSBIND_PROPERTY(nameExt);
    JSBIND_PROPERTY(spareTwo);
}


JSBIND_CLASS(Aismsg22)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(spareOne);
    JSBIND_PROPERTY(channelA);
    JSBIND_PROPERTY(channelB);
    JSBIND_PROPERTY(txrxMode);
    JSBIND_PROPERTY(power);
    JSBIND_PROPERTY(neLongitude);
    JSBIND_PROPERTY(neLatitude);
    JSBIND_PROPERTY(addressedOne);
    JSBIND_PROPERTY(swLongitude);
    JSBIND_PROPERTY(swLatitude);
    JSBIND_PROPERTY(addressedTwo);
    JSBIND_PROPERTY(addressed);
    JSBIND_PROPERTY(bwA);
    JSBIND_PROPERTY(bwB);
    JSBIND_PROPERTY(tzSize);
    JSBIND_PROPERTY(spareTwo);
}

JSBIND_CLASS(Aismsg23)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(spareOne);
    JSBIND_PROPERTY(neLongitude);
    JSBIND_PROPERTY(neLatitude);
    JSBIND_PROPERTY(swLongitude);
    JSBIND_PROPERTY(swLatitude);
    JSBIND_PROPERTY(stationType);
    JSBIND_PROPERTY(shipType);
    JSBIND_PROPERTY(spareTwo);
    JSBIND_PROPERTY(txrxMode);
    JSBIND_PROPERTY(reportInterval);
    JSBIND_PROPERTY(quietTime);
    JSBIND_PROPERTY(spareThree);
}

JSBIND_CLASS(Aismsg24)
{
    JSBIND_CONSTRUCTOR();
    JSBIND_PROPERTY(msgid);
    JSBIND_PROPERTY(repeat);
    JSBIND_PROPERTY(userid);
    JSBIND_PROPERTY(partNumber);
    JSBIND_PROPERTY(name);
    JSBIND_PROPERTY(shipType);
    JSBIND_PROPERTY(vendorId);
    JSBIND_PROPERTY(callsign);
    JSBIND_PROPERTY(dimBow);
    JSBIND_PROPERTY(dimStern);
    JSBIND_PROPERTY(dimPort);
    JSBIND_PROPERTY(dimStarboard);
    JSBIND_PROPERTY(spare);
    JSBIND_PROPERTY(flags);
}

JSBIND_GLOBAL()
{
    JSBIND_FUNCTION(gettimetag_wrapper, "getTimetag");
    JSBIND_FUNCTION(conv_sign_wrapper, "convSign");
    JSBIND_FUNCTION(ais2ascii_wrapper, "ais2Ascii");
    JSBIND_FUNCTION(pos2ddd_wrapper, "pos2Ddd");
    JSBIND_FUNCTION(pos2dmm_wrapper, "pos2Dmm");
    JSBIND_FUNCTION(convpos_wrapper, "convPos");
    JSBIND_FUNCTION(assemble_vdm_wrapper, "assembleVdm");
    JSBIND_FUNCTION(parseais1_wrapper, "parseAis1");
    JSBIND_FUNCTION(parseais2_wrapper, "parseAis2");
    JSBIND_FUNCTION(parseais3_wrapper, "parseAis3");
    JSBIND_FUNCTION(parseais4_wrapper, "parseAis4");
    JSBIND_FUNCTION(parseais5_wrapper, "parseAis5");
    JSBIND_FUNCTION(parseais6_wrapper, "parseAis6");
    JSBIND_FUNCTION(parseais7_wrapper, "parseAis7");
    JSBIND_FUNCTION(parseais8_wrapper, "parseAis8");
    JSBIND_FUNCTION(parseais9_wrapper, "parseAis9");
    JSBIND_FUNCTION(parseais10_wrapper, "parseAis10");
    JSBIND_FUNCTION(parseais11_wrapper, "parseAis11");
    JSBIND_FUNCTION(parseais12_wrapper, "parseAis12");
    JSBIND_FUNCTION(parseais13_wrapper, "parseAis13");
    JSBIND_FUNCTION(parseais14_wrapper, "parseAis14");
    JSBIND_FUNCTION(parseais15_wrapper, "parseAis15");
    JSBIND_FUNCTION(parseais16_wrapper, "parseAis16");
    JSBIND_FUNCTION(parseais17_wrapper, "parseAis17");
    JSBIND_FUNCTION(parseais18_wrapper, "parseAis18");
    JSBIND_FUNCTION(parseais19_wrapper, "parseAis19");
    JSBIND_FUNCTION(parseais20_wrapper, "parseAis20");
    JSBIND_FUNCTION(parseais21_wrapper, "parseAis21");
    JSBIND_FUNCTION(parseais22_wrapper, "parseAis22");
    JSBIND_FUNCTION(parseais23_wrapper, "parseAis23");
    JSBIND_FUNCTION(parseais24_wrapper, "parseAis24");
}

JSBIND_ADDON(aisparser);