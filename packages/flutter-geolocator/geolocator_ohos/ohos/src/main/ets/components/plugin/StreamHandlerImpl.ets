/*
 * Copyright (C) 2024 Huawei Device Co., Ltd.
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
import { EventChannel, FlutterPluginBinding } from "@ohos/flutter_ohos";
import { EventSink, StreamHandler } from '@ohos/flutter_ohos/src/main/ets/plugin/common/EventChannel';
import PermissionManager from "./permission/PermissionManager";
import { ErrorCodes, getErrorCodeString, locationToMap, LocationAccuracyStatus } from "./utils/Utils";
import { LocationOptions } from "./location/LocationOptions";
import { geoLocationManager } from '@kit.LocationKit';
import { BusinessError } from '@kit.BasicServicesKit';
import common from '@ohos.app.ability.common';

let eventSink: EventSink | null = null
const locationChangeListener = (location: geoLocationManager.Location): void => {
  let position = locationToMap(location);
  if (eventSink != null) {
    eventSink.success(position);
  }
}

export default class StreamHandlerImpl implements StreamHandler {
  private channel: EventChannel | null = null;
  private permissionManager: PermissionManager | null = null;
  private context: common.UIAbilityContext | null = null;

  constructor(permissionManager: PermissionManager) {
    console.debug(">>>>>>>>>>StreamHandlerImpl===")
    this.permissionManager = permissionManager;
  }

  startListening(context: common.UIAbilityContext, binding: FlutterPluginBinding): void {
    console.debug(">>>>>>>>>>StreamHandlerImpl=======startListening")
    if (this.channel != null) {
      this.stopListening();
    }
    this.channel = new EventChannel(binding.getBinaryMessenger(), 'flutter.baseflow.com/geolocator_updates');
    this.channel.setStreamHandler(this);
    this.context = context;

  }

  stopListening(): void {
    if (this.channel == null) {
      return;
    }
    console.debug(">>>>>>>>>>StreamHandlerImpl=======stopListening")
    geoLocationManager.off('locationChange')
    this.channel.setStreamHandler(null);
    this.channel = null;
  }

  async onListen(args: object, events: EventSink): Promise<void> {
    try {
      let permissionStatus: boolean | undefined = await this.permissionManager?.checkPermissions();
      if (!permissionStatus) {
        events.error(ErrorCodes.permissionDenied, getErrorCodeString(ErrorCodes.permissionDenied), null);
        return;
      }
    } catch (err) {
      events.error(ErrorCodes.permissionDefinitionsNotFound,
        getErrorCodeString(ErrorCodes.permissionDefinitionsNotFound), null);
      return;
    }
    this.getLocation(args, events);

  }

  // 获取定位
  async getLocation(args: Object, events: EventSink) {
    eventSink = events;
    let map = args as (Map<String, Object>);
    let locationOptions: LocationOptions = LocationOptions.parseArguments(map);

    try {
      //使用ContinuousLocationRequest\LocationRequest作为入参
      let requestInfo: geoLocationManager.LocationRequest = {
        'priority': geoLocationManager.LocationRequestPriority.FIRST_FIX,
        'scenario': geoLocationManager.LocationRequestScenario.UNSET,
        'timeInterval': locationOptions.getTimeInterval() == null ? 5000 :
        locationOptions.getTimeInterval().valueOf(), //上报位置信息的时间间隔
        'distanceInterval': locationOptions.getDistanceFilter() == null ? 0 :
        locationOptions.getDistanceFilter().valueOf(), //上报位置信息的距离间隔
        'maxAccuracy': locationOptions.getAccuracy() == null ? 0 : locationOptions.getAccuracy().valueOf(), //精度信息
      };
      try {
        geoLocationManager.on('locationChange', requestInfo, locationChangeListener);
      } catch (err) {
        console.error(">>>>>>>>StreamHandlerImpl=====errCode:" + JSON.stringify(err));
        let error: BusinessError = err as BusinessError;
        events.error(error.code + '', error.message, null);
      }
    } catch (err) {
      console.error(">>>>>>>>>>>StreamHandlerImpl=====getCurrentPosition--------errCode:" + JSON.stringify(err));
      let error: BusinessError = err as BusinessError;
      events.error(error.code + '', error.message, null);
    }
  }

  onCancel(args: object): void {
    console.debug(">>>>>>>>>>StreamHandlerImpl=======onCancel-------")
    geoLocationManager.off('locationChange')
  }
}