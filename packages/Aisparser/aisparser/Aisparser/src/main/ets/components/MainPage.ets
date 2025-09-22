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

import { hilog } from '@kit.PerformanceAnalysisKit';
import testNapi from 'libaisparser.so';

export interface PositionDdd {
    latitude: number;
    longitude: number;
}

export interface PositionDmm {
    latDegrees: number;
    latMinutes: number;
    lonDegrees: number;
    lonMinutes: number;
}

export interface ConvertedPosition {
    latitude: number;
    longitude: number;
}

export class Aisparser {
    static getTimetag(state: object, datetime: object): number {
      return testNapi.getTimetag(state, datetime);
    }

    static  convSign(signBit: number, value: number): number {
        return testNapi.convSign(signBit, value);
    }

    static ais2Ascii(value: number): string {
        return testNapi.ais2Ascii(value);
    }

  static pos2Ddd(latitude: number, longitude: number) : PositionDdd {
    return testNapi.pos2Ddd(latitude, longitude);
  }

    static pos2Dmm(latitude: number, longitude: number): PositionDmm {
        return testNapi.pos2Dmm(latitude, longitude);
    }

    static convPos(latitude: number, longitude: number): ConvertedPosition {
        return testNapi.convPos(latitude, longitude);
    }

    static assembleVdm(state: object, str: string): number {
        return testNapi.assembleVdm(state, str);
    }

    static parseAis1(state: object, result: object): number {
        return testNapi.parseAis1(state, result);
    }

    static parseAis2(state: object, result: object): number {
        return testNapi.parseAis2(state, result);
    }

    static parseAis3(state: object, result: object): number {
        return testNapi.parseAis3(state, result);
    }

    static parseAis4(state: object, result: object): number {
        return testNapi.parseAis4(state, result);
    }

    static parseAis5(state: object, result: object): number {
        return testNapi.parseAis5(state, result);
    }

    static parseAis6(state: object, result: object): number {
        return testNapi.parseAis6(state, result);
    }

    static parseAis7(state: object, result: object): number {
        return testNapi.parseAis7(state, result);
    }

    static parseAis8(state: object, result: object): number {
        return testNapi.parseAis8(state, result);
    }

    static parseAis9(state: object, result: object): number {
        return testNapi.parseAis9(state, result);
    }

    static parseAis10(state: object, result: object): number {
        return testNapi.parseAis10(state, result);
    }

    static parseAis11(state: object, result: object): number {
        return testNapi.parseAis11(state, result);
    }

    static parseAis12(state: object, result: object): number {
        return testNapi.parseAis12(state, result);
    }

    static parseAis13(state: object, result: object): number {
        return testNapi.parseAis13(state, result);
    }

    static parseAis14(state: object, result: object): number {
        return testNapi.parseAis14(state, result);
    }

    static parseAis15(state: object, result: object): number {
        return testNapi.parseAis15(state, result);
    }

    static parseAis16(state: object, result: object): number {
        return testNapi.parseAis16(state, result);
    }

    static parseAis17(state: object, result: object): number {
        return testNapi.parseAis17(state, result);
    }

    static parseAis18(state: object, result: object): number {
        return testNapi.parseAis18(state, result);
    }

    static parseAis19(state: object, result: object): number {
        return testNapi.parseAis19(state, result);
    }

    static parseAis20(state: object, result: object): number {
        return testNapi.parseAis20(state, result);
    }

    static parseAis21(state: object, result: object): number {
        return testNapi.parseAis21(state, result);
    }

    static parseAis22(state: object, result: object): number {
        return testNapi.parseAis22(state, result);
    }

    static parseAis23(state: object, result: object): number {
        return testNapi.parseAis23(state, result);
    }

    static parseAis24(state: object, result: object): number {
        return testNapi.parseAis24(state, result);
    }
}

