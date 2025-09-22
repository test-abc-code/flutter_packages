import {
  FlutterPlugin,
  FlutterPluginBinding,
  MethodCall,
  MethodCallHandler,
  MethodChannel,
  MethodResult,
} from '@ohos/flutter_ohos';

import { AliyunLog, LogCallback} from '@aliyunsls/producer';

type ConvertibleValue =
  | null
  | undefined
  | string
  | number
  | boolean
  | Array<ConvertibleValue>
  | Map<string, ConvertibleValue>
  | object;

export default class AliyunLogDartSdkPlugin implements FlutterPlugin, MethodCallHandler, LogCallback {
  private channel: MethodChannel | null = null;
  private aliyunLog: AliyunLog | null = null;
  private sInstanceConfigs: Map<string, AliyunLog> = new Map();

  constructor() {
  }

  getUniqueClassName(): string {
    return 'AliyunLogDartSdkPlugin'
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    this.channel = new MethodChannel(binding.getBinaryMessenger(), 'aliyun_sls/flutter_sdk');
    this.channel.setMethodCallHandler(this)
  }

  onDetachedFromEngine(binding: FlutterPluginBinding): void {
    if (this.channel != null) {
      this.channel.setMethodCallHandler(null)
    }
    this.sInstanceConfigs.clear();
  }

  onMethodCall(call: MethodCall, result: MethodResult): void {
    switch (call.method) {
      case 'initProducer':
        this.initProducer(call, result);
        return;
      case 'setAccessKey':
      case 'setSource':
      case 'setTopic':
      case 'addTag':
        this.updateLogConfiguration(call, result);
        return;
      case 'setEndpoint':
      case 'setProject':
      case 'setLogstore':
      case 'updateConfiguration':
        this.setConfiguration(call, result);
        return;
      case 'addLog':
        this.addLog(call, result);
        return;
      case 'destroy':
        this.destroy(call, result);
        return;
      default:
        result.notImplemented();
    }
  }

  private initProducer(call: MethodCall , result: MethodResult): void {
    try {
      let token: string = Math.floor(Math.random() * 100000).toString();
      this.updateLogProducerConfig(call)
      let error: string | null = this.initPersistent(call);
      if (!this.isEmpty(error) && error!== null ) {
        const map = this.createResultData(1, null, error);
        result.success(map);
        return;
      }
      if (this.aliyunLog !== null) {
        this.aliyunLog.setLogCallback({
          onLogCallback: (logStore: string, code: number, logBytes: number, compressedBytes: number, errorMessage: string) => {
            console.info('updateLogProducerConfig - onLogCallback: ' +
              `logStore: ${logStore}, code: ${code}, logBytes: ${logBytes}, compressedBytes: ${compressedBytes}, errorMessage: ${errorMessage}`);
            setTimeout(() => {
              if (this.channel != null) {
                let callbackMap: Map<String, Object> = new Map()
                callbackMap.set('code', code);
                callbackMap.set('errorMessage', errorMessage != null ? errorMessage : '');
                callbackMap.set('logBytes', logBytes);
                callbackMap.set('compressedBytes', compressedBytes);
                this.channel.invokeMethod('on_send_done', callbackMap);
              }
            }, 0);
          }
        });
        this.sInstanceConfigs.set(token, this.aliyunLog);
      }
      const successMap : Map<String, Object> = new Map();
      successMap.set('token', token);
      result.success(this.createResultData(0, successMap, ''));
    } catch(error) {
      result.success(this.createResultData(1, null, error.message));
    }
  }

  private getLogProducerConfigByToken(call: MethodCall): AliyunLog | null | undefined {
    let token: string | null = this.optArgument(call, 'token', null);
    if (this.isEmpty(token) || token === null || token === undefined) {
      return null;
    }
    return this.sInstanceConfigs.get(token);
  }

  private initPersistent(call: MethodCall): string | null {
    const persistent: boolean | null = this.optArgument(call, 'persistent', null);
    const persistentFilePath: string | null = this.optArgument(call, 'persistentFilePath', null);
    if (persistent !== null && persistent) {
      if (this.isEmpty(persistentFilePath) || persistentFilePath === undefined) {
        return 'persistent file path must not be null.';
      }
    }
    return null;
  }

  private updateLogConfiguration(call: MethodCall , result: MethodResult): void {
    let logProducerConfig: AliyunLog | null | undefined = this.getLogProducerConfigByToken(call)
    if (logProducerConfig === null || logProducerConfig === undefined) {
      result.success(this.createResultData(1, null, 'LogProducerConfig is null'));
      return;
    }
    this.updateLogProducerConfig(call);
    result.success(this.success());
  }

  private updateLogProducerConfig(call: MethodCall): void {
    let endpoint: string | null = this.optArgument(call, 'endpoint', null);
    let project: string | null = this.optArgument(call, 'project', null);
    let logstore: string | null = this.optArgument(call, 'logstore', null);
    let accessKeyId: string | null = this.optArgument(call, 'accessKeyId', null);
    let accessKeySecret: string | null = this.optArgument(call, 'accessKeySecret', null);
    let securityToken: string | null = this.optArgument(call, 'securityToken', null);
    let debuggable: boolean | null = this.optArgument(call, 'debuggable', null);
    let source: string | null  = this.optArgument(call, 'source', null);
    let topic: string | null  = this.optArgument(call, 'topic', null);
    let tags: Map<string, string> | null  = this.optArgument(call, 'tags', null);
    if (typeof endpoint === 'string' && typeof project === 'string' && typeof logstore === 'string' && typeof accessKeyId === 'string' && typeof accessKeySecret === 'string') {
      this.aliyunLog = new AliyunLog(endpoint, project, logstore, accessKeyId, accessKeySecret);
    }
    if (this.aliyunLog !== null) {
      if (typeof accessKeyId === 'string' && typeof accessKeySecret === 'string') {
        if (typeof securityToken === 'string') {
          this.aliyunLog.setAccessKey(accessKeyId, accessKeySecret, securityToken);
        } else {
          this.aliyunLog.setAccessKey(accessKeyId, accessKeySecret, null);
        }
      }

      // source & topic & tags
      if (typeof source === 'string') {
        this.aliyunLog.setSource(source);
      }
      if (typeof topic === 'string') {
        this.aliyunLog.setTopic(topic);
      }
      if (tags !== null && tags !== undefined) {
        const tagMap: Map<string, string> = tags as Map<string, string>;
        for (const entry of tagMap) {
          this.aliyunLog.addTag(entry[0], entry[1]);
        }
      }

      // debuggable
      if (debuggable !== null && debuggable) {
        this.aliyunLog.debuggable(debuggable);
      }
    }
  }

  private setConfiguration(call: MethodCall, result: MethodResult): void {
    console.error(`ohos sdk is not support ${call.method} now`)
    let errorMessage: string = 'ohos sdk is not support setEndpoint/setProject/setLogstore/setConfiguration now';
    result.error('11', errorMessage, null);
  }

  private addLog(call: MethodCall , result: MethodResult): void {
    let data: Map<string, Object> | null  = this.optArgument(call, 'log', null);
    if (data === null || data === undefined) {
      result.success(this.createResultData(1, null, 'log is null'));
      return;
    }
    let logMap: Map<string, string> = new Map();
    const tagMap: Map<string, Object> = data as Map<string, Object>;
    for (const entry of tagMap) {
      const stringValue = this.convertToString(entry[1] as ConvertibleValue);
      logMap.set(entry[0], stringValue);
    }
    if (this.aliyunLog !== null) {
      let code: number = this.aliyunLog.addLog(logMap);
      if (code === 0) {
        result.success(this.success());
      } else {
        result.success(this.error(code));
      }
    }
  }

  private destroy(call: MethodCall , result: MethodResult): void {
    let logProducerConfig: AliyunLog | null | undefined = this.getLogProducerConfigByToken(call)
    if (logProducerConfig === null || logProducerConfig === undefined) {
      result.success(this.createResultData(1, null, 'LogProducerConfig is null'));
      return;
    }
    logProducerConfig.destroy();
    logProducerConfig = null;
    this.aliyunLog = null;
    this.sInstanceConfigs.delete(this.optArgument(call, 'token', ''));
    result.success(this.success());
  }

  private error(code: number): Map<String, Object> {
    return this.createResultData(code, null, '');
  }

  private success(): Map<String, Object> {
    return this.createResultData(0, null, '');
  }

  private createResultData(code: number, data: Map<String, Object> | null, error: string): Map<String, Object> {
    const resultMap = new Map<String, Object>();
    resultMap.set('code', code);
    resultMap.set('data', data !== null ? data : new Map<String, Object>());
    resultMap.set('error', this.isEmpty(error) ? '' : error);
    return resultMap;
  }

  private optArgument<T>(call: MethodCall, key: string, defaultValue: T): T {
  try {
      return call.argument(key);
    } catch (e) {
      return defaultValue;
    }
  }

  private isEmpty(str: string | null): boolean {
    return str === null || str.length === 0;
  }

  private convertToString(value: ConvertibleValue): string {
    if (value === null || value === undefined) {
      return "null";
    }
    if (Array.isArray(value)) {
      return '[' + value.map((item: ConvertibleValue)=> this.convertToString(item)).join(', ') + ']';
    }
    if (value instanceof Map) {
      const entries: string[] = [];
      value.forEach((mapValue: ConvertibleValue, mapKey: string) => {
        entries.push(`${mapKey}=${this.convertToString(mapValue)}`);
      });
      return '{' + entries.join(', ') + '}';
    }
    if (typeof value === 'object' && value !== null && !Array.isArray(value) && !(value instanceof Map)) {
      const entries: string[] = [];
      const obj = value as Record<string, ConvertibleValue>;
      Object.keys(obj).forEach((key: string) => {
        entries.push(`${key}=${this.convertToString(obj[key])}`);
      });
      return '{' + entries.join(', ') + '}';
    }
    if (typeof value === 'string') {
      return value;
    }
    if (typeof value === 'boolean' || typeof value === 'number') {
      return value.toString();
    }
    return String(value);
  }
}