// Copyright (c) 2025 Huawei Device Co., Ltd.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE_HW file.
// Based on Camera.java originally written by
// Copyright 2013 The Flutter Authors.

import StandardMessageCodec from '@ohos/flutter_ohos/src/main/ets/plugin/common/StandardMessageCodec';
import { BinaryMessenger } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BinaryMessenger';
import { ByteBuffer } from '@ohos/flutter_ohos/src/main/ets/util/ByteBuffer';
import EventChannel from '@ohos/flutter_ohos/src/main/ets/plugin/common/EventChannel';
import { EventSink } from '@ohos/flutter_ohos/src/main/ets/plugin/common/EventChannel';
import StandardMethodCodec from '@ohos/flutter_ohos/src/main/ets/plugin/common/StandardMethodCodec';

/** Error class for passing custom error details to Flutter via a thrown PlatformException. */
export class FlutterError implements Error {
  public code: string;
  public name: string;
  public message: string;
  public stack?: string;

  constructor(code: string, name: string, message: string, stack?: string) {
    this.code = code;
    this.name = name;
    this.message = message;
    this.stack = stack;
  }
}

function wrapError(error: Error): Array<Object> {
  let errorList: Array<Object> = new Array<Object>(3);
  if (error instanceof FlutterError) {
    let err: FlutterError = error as FlutterError;
    errorList[0] = err.code;
    errorList[1] = err.name;
    errorList[2] = err.message;
  } else {
    errorList[0] = error.toString();
    errorList[1] = error.name;
    errorList[2] = "Cause: " + error.message + ", Stacktrace: " + error.stack;
  }
  return errorList;
}

// Platform Event base class
export abstract class PlatformEvent {
  abstract toList(): Object[];
  abstract encode(): Object;
}

// IntEvent implementation
export class IntEvent extends PlatformEvent {
  private data: number;

  constructor(data: number) {
    super();
    this.data = data;
  }

  getData(): number {
    return this.data;
  }

  toList(): Object[] {
    return [this.data];
  }

  encode(): Object {
    return this.toList();
  }

  static decode(result: Object): IntEvent {
    let arr = result as Object[];
    return new IntEvent(arr[0] as number);
  }

  static fromList(arr: Object[]): IntEvent {
    return new IntEvent(arr[0] as number);
  }
}

// StringEvent implementation
export class StringEvent extends PlatformEvent {
  private data: string;

  constructor(data: string) {
    super();
    this.data = data;
  }

  getData(): string {
    return this.data;
  }

  toList(): Object[] {
    return [this.data];
  }

  encode(): Object {
    return this.toList();
  }

  static decode(result: Object): StringEvent {
    let arr = result as Object[];
    return new StringEvent(arr[0] as string);
  }

  static fromList(arr: Object[]): StringEvent {
    return new StringEvent(arr[0] as string);
  }
}

// Custom codec for EventChannel messages
class EventChannelMessagesPigeonCodec extends StandardMessageCodec {
  static INSTANCE: EventChannelMessagesPigeonCodec = new EventChannelMessagesPigeonCodec();

  getByte(n: number): number {
    let byteArray = new Uint8Array(1);
    byteArray[0] = n;
    return byteArray[0] as number;
  }

  readValueOfType(type: number, buffer: ByteBuffer): ESObject {
    switch (type) {
      case this.getByte(129): // IntEvent
        return IntEvent.fromList(super.readValue(buffer) as Object[]);
      case this.getByte(130): // StringEvent
        return StringEvent.fromList(super.readValue(buffer) as Object[]);
      default:
        return super.readValueOfType(type, buffer);
    }
  }

  writeValue(stream: ByteBuffer, value: ESObject): void {
    if (value instanceof IntEvent) {
      stream.writeUint8(this.getByte(129));
      super.writeValue(stream, (value as IntEvent).toList());
    } else if (value instanceof StringEvent) {
      stream.writeUint8(this.getByte(130));
      super.writeValue(stream, (value as StringEvent).toList());
    } else {
      super.writeValue(stream, value);
    }
  }
}

// Event sink wrapper
export class PigeonEventSink<T> {
  private sink: EventSink;

  constructor(sink: EventSink) {
    this.sink = sink;
  }

  success(value: T): void {
    this.sink.success(value);
  }

  error(errorCode: string, errorMessage: string, errorDetails?: ESObject): void {
    this.sink.error(errorCode, errorMessage, errorDetails);
  }

  endOfStream(): void {
    this.sink.endOfStream();
  }
}

// EventChannel wrapper interface
export interface EventChannelMessagesPigeonEventChannelWrapper<T> {
  onListen(args: ESObject, sink: PigeonEventSink<T>): void;
  onCancel(args: ESObject): void;
}

// Internal stream handler
class EventChannelMessagesPigeonStreamHandler<T> {
  private wrapper: EventChannelMessagesPigeonEventChannelWrapper<T>;
  private pigeonSink: PigeonEventSink<T> | null = null;

  constructor(wrapper: EventChannelMessagesPigeonEventChannelWrapper<T>) {
    this.wrapper = wrapper;
  }

  onListen(args: ESObject, sink: EventSink): void {
    this.pigeonSink = new PigeonEventSink<T>(sink);
    this.wrapper.onListen(args, this.pigeonSink);
  }

  onCancel(args: ESObject): void {
    this.pigeonSink = null;
    this.wrapper.onCancel(args);
  }
}

// StreamEventsStreamHandler abstract class
export abstract class StreamEventsStreamHandler implements EventChannelMessagesPigeonEventChannelWrapper<PlatformEvent> {
  abstract onListen(args: ESObject, sink: PigeonEventSink<PlatformEvent>): void;
  
  onCancel(args: ESObject): void {
    // Default implementation - can be overridden
  }

  static register(messenger: BinaryMessenger, streamHandler: StreamEventsStreamHandler, instanceName: string = ""): void {
    let channelName: string = "dev.flutter.pigeon.pigeon_example_package.EventChannelMethods.streamEvents";
    if (instanceName.length > 0) {
      channelName += "." + instanceName;
    }
    
    let internalStreamHandler = new EventChannelMessagesPigeonStreamHandler<PlatformEvent>(streamHandler);
    // 使用StandardMethodCodec而不是自定义codec
    let methodCodec = new StandardMethodCodec(EventChannelMessagesPigeonCodec.INSTANCE);
    let eventChannel = new EventChannel(messenger, channelName, methodCodec);
    
    eventChannel.setStreamHandler({
      onListen: (args: ESObject, sink: EventSink) => {
        internalStreamHandler.onListen(args, sink);
      },
      onCancel: (args: ESObject) => {
        internalStreamHandler.onCancel(args);
      }
    });
  }
}