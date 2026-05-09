// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

// ignore_for_file: public_member_api_docs, unreachable_from_main

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:shared_preferences_platform_interface/types.dart';
import 'package:shared_preferences_ohos/shared_preferences_ohos.dart';
import 'package:shared_preferences_ohos/src/messages_async.g.dart';
import 'package:shared_preferences_ohos/src/strings.dart';

void main() {
  runApp(const MyApp());
}

// #docregion Ohos_Options
const SharedPreferencesAsyncOhosOptions options =
    SharedPreferencesAsyncOhosOptions(
        backend: SharedPreferencesOhosBackendLibrary.SharedPreferences,
        originalSharedPreferencesOptions: OhosSharedPreferencesStoreOptions(
            fileName: 'the_name_of_a_file'));
// #enddocregion Ohos_Options

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'SharedPreferences Demo',
      home: SharedPreferencesDemo(),
    );
  }
}

class SharedPreferencesDemo extends StatefulWidget {
  const SharedPreferencesDemo({super.key});

  @override
  SharedPreferencesDemoState createState() => SharedPreferencesDemoState();
}

class SharedPreferencesDemoState extends State<SharedPreferencesDemo> {
  static const String _lineEndMarker = '  <END>';
  final SharedPreferencesAsyncPlatform _prefs =
      SharedPreferencesAsyncPlatform.instance!;
  final SharedPreferencesAsyncOhosOptions options =
      const SharedPreferencesAsyncOhosOptions();
  static const String _counterKey = 'counter';
  static const Set<String> _asyncTestKeys = <String>{
    'test_int64',
    'test_uint32',
    'test_int32',
    'test_double',
    'test_double_is_int',
    'test_string',
    'test_bool',
    'test_string_list',
    'test_encoded_string_list_bug',
  };
  late Future<int> _counter;

  // Store the latest test data to display in the UI.
  Map<String, Object> _testResults = <String, Object>{};

  void _writeSection(StringBuffer buffer, String title, String description) {
    buffer.writeln('=== $title ===');
    buffer.writeln('说明: $description');
  }

  void _writeGroup(StringBuffer buffer, String title, String description) {
    buffer.writeln('[$title]');
    buffer.writeln('用途: $description');
  }

  void _writeLine(StringBuffer buffer, String content) {
    buffer.writeln('$content$_lineEndMarker');
  }

  void _writeDivider(StringBuffer buffer) {
    buffer.writeln('*' * 50);
  }

  Future<void> _incrementCounter() async {
    final int? value = await _prefs.getInt(_counterKey, options);
    final int counter = (value ?? 0) + 1;

    setState(() {
      _counter = _prefs.setInt(_counterKey, counter, options).then((_) {
        return counter;
      });
    });
  }

  Future<void> _getAndSetCounter() async {
    setState(() {
      _counter = _prefs.getInt(_counterKey, options).then((int? counter) {
        return counter ?? 0;
      });
    });
  }

  Future<void> _testGetAll() async {
    try {
      // Store test data with different types
      await _prefs.setInt('test_int64', 9223372036854775807, options);
      await _prefs.setInt('test_uint32', 2147483648, options);
      await _prefs.setInt('test_int32', 4294967296, options);
      await _prefs.setDouble('test_double', 100.1, options);
      await _prefs.setDouble('test_double_is_int', 100.0, options);
      await _prefs.setString('test_string', 'Hello OHOS', options);
      await _prefs.setBool('test_bool', true, options);
      await _prefs.setStringList(
        'test_string_list',
        <String>['one', 'two', 'three'],
        options,
      );

      // Build display text
      StringBuffer displayText = StringBuffer();

      _writeSection(
        displayText,
        '一、Async 平台通用接口演示',
        '验证 SharedPreferencesAsyncPlatform.instance 这套通用异步接口在 OHOS 上的基础读写能力。',
      );
      _writeGroup(
        displayText,
        '1. 当前实例与运行配置',
        '确认当前实际使用的实例类型、配置类型和 backend，便于判断后续数据来自哪条通道。',
      );
      _writeLine(displayText, 'instance type: ${_prefs.runtimeType}');
      _writeLine(displayText, 'active options type: ${options.runtimeType}');
      _writeLine(displayText, 'active backend: ${options.backend}');
      _writeDivider(displayText);

      // Add Set Data section
      _writeGroup(
        displayText,
        '2. 基础类型写入',
        '验证 async 通用接口对 int、double、String、bool、List<String> 的 set 接口是否可正常写入。',
      );
      _writeLine(
        displayText,
        'setInt key: test_int64, value: 9223372036854775807',
      );
      _writeLine(displayText, 'setInt key: test_uint32, value: 2147483648');
      _writeLine(displayText, 'setInt key: test_int32, value: 4294967296');
      _writeLine(displayText, 'setDouble key: test_double, value: 100.1');
      _writeLine(
        displayText,
        'setDouble key: test_double_is_int, value: 100.0',
      );
      _writeLine(displayText, 'setString key: test_string, value: Hello OHOS');
      _writeLine(displayText, 'setBool key: test_bool, value: true');
      _writeLine(
        displayText,
        'setStringList key: test_string_list, value: [one, two, three]',
      );
      _writeDivider(displayText);

      // Get individual values
      _writeGroup(
        displayText,
        '3. 基础类型读取',
        '验证上一步写入的数据能否通过 async 通用接口正确读回，重点看返回值类型和内容是否匹配。',
      );
      _writeLine(
        displayText,
        'getInt test_int64: ${await _prefs.getInt('test_int64', options)}',
      );
      _writeLine(
        displayText,
        'getInt test_uint32: ${await _prefs.getInt('test_uint32', options)}',
      );
      _writeLine(
        displayText,
        'getInt test_int32: ${await _prefs.getInt('test_int32', options)}',
      );
      _writeLine(
        displayText,
        'getDouble test_double: ${await _prefs.getDouble('test_double', options)}',
      );
      _writeLine(
        displayText,
        'getDouble test_double_is_int: ${await _prefs.getDouble('test_double_is_int', options)}',
      );
      _writeLine(
        displayText,
        'getString test_string: ${await _prefs.getString('test_string', options)}',
      );
      _writeLine(
        displayText,
        'getBool test_bool: ${await _prefs.getBool('test_bool', options)}',
      );
      _writeLine(
        displayText,
        'getStringList test_string_list: ${await _prefs.getStringList('test_string_list', options)}',
      );
      _writeDivider(displayText);

      _writeSection(
        displayText,
        '二、OHOS 特定类与配置演示',
        '验证 shared_preferences_ohos 提供的 OHOS 专用类和配置对象，区分“配置对象展示”和“可实际执行的调用”。',
      );
      _writeGroup(
        displayText,
        '1. SharedPreferencesAsyncOhosOptions / OhosSharedPreferencesStoreOptions',
        '展示 OHOS 平台扩展配置对象的构造结果，便于理解 data_store 与 shared_preferences 两种 backend 配置项。',
      );
      const OhosSharedPreferencesStoreOptions sharedBackendStoreOptions =
          OhosSharedPreferencesStoreOptions(
            fileName: 'example_shared_preferences',
          );
      const SharedPreferencesAsyncOhosOptions sharedBackendAsyncOptions =
          SharedPreferencesAsyncOhosOptions(
            backend: SharedPreferencesOhosBackendLibrary.SharedPreferences,
            originalSharedPreferencesOptions: sharedBackendStoreOptions,
          );
      const String dataStoreFileNameDescription =
          '(data_store backend 不使用 fileName，显示为空属于正常现象)';
      _writeLine(
        displayText,
        'data_store options backend: ${options.backend}, fileName: $dataStoreFileNameDescription',
      );
      _writeLine(
        displayText,
        'shared_preferences options backend: ${sharedBackendAsyncOptions.backend}, fileName: ${sharedBackendAsyncOptions.originalSharedPreferencesOptions?.fileName} (configuration example only)',
      );
      _writeDivider(displayText);

      _writeGroup(
        displayText,
        '2. SharedPreferencesAsyncOhos 直接调用（data_store 通道）',
        '这一段不再重复验证 set/get。这里只用 setString 准备测试数据，重点验证可直接 new 出 SharedPreferencesAsyncOhos，并调用它自己的 getKeys/clear 接口。',
      );
      final SharedPreferencesAsyncOhos ohosAsync = SharedPreferencesAsyncOhos();
      const String directAsyncKey = 'direct_async_string';
      await ohosAsync.setString(
        directAsyncKey,
        'via SharedPreferencesAsyncOhos',
        options,
      );
      final Set<String> directAsyncKeys = await ohosAsync.getKeys(
        GetPreferencesParameters(
          filter: const PreferencesFilters(allowList: <String>{directAsyncKey}),
        ),
        options,
      );
      await ohosAsync.clear(
        const ClearPreferencesParameters(
          filter: PreferencesFilters(allowList: <String>{directAsyncKey}),
        ),
        options,
      );
      final Set<String> directAsyncKeysAfterClear = await ohosAsync.getKeys(
        GetPreferencesParameters(
          filter: const PreferencesFilters(allowList: <String>{directAsyncKey}),
        ),
        options,
      );
      final String? directAsyncValueAfterClear = await ohosAsync.getString(
        directAsyncKey,
        options,
      );
      _writeLine(displayText, 'direct class type: ${ohosAsync.runtimeType}');
      _writeLine(displayText, 'executed backend: ${options.backend}');
      _writeLine(
        displayText,
        'prepare test key via setString: $directAsyncKey',
      );
      _writeLine(
        displayText,
        'getKeys allowList[$directAsyncKey] before clear: $directAsyncKeys',
      );
      _writeLine(displayText, 'clear allowList[$directAsyncKey]: done');
      _writeLine(
        displayText,
        'getKeys allowList[$directAsyncKey] after clear: $directAsyncKeysAfterClear',
      );
      _writeLine(
        displayText,
        'getString after clear: $directAsyncValueAfterClear',
      );
      displayText.writeln(
        '结果说明: after clear 看到 {} 和 null 属于正常现象，表示 allowList 中的测试 key 已被成功清理。',
      );
      _writeDivider(displayText);

      _writeGroup(
        displayText,
        '3. SharedPreferencesOhos 直接调用',
        '验证 OHOS 专用同步存储实现类 SharedPreferencesOhos 的 setValue、getAllWithPrefix、getAllWithParameters、remove、clearWithPrefix、clearWithParameters、clear 等接口。',
      );
      final SharedPreferencesOhos ohosStore = SharedPreferencesOhos();
      const String directStoreKey = 'flutter.direct_store_string';
      const String removableStoreKey = 'flutter.direct_store_remove';
      const String parameterKeepKey = 'flutter.parameter_scope_keep';
      const String parameterDeleteKey = 'flutter.parameter_scope_delete';
      const String clearPrefixKey1 = 'flutter.clear_prefix_demo_1';
      const String clearPrefixKey2 = 'flutter.clear_prefix_demo_2';
      const String clearDefaultKey = 'flutter.clear_default_demo';
      await ohosStore.setValue(
        'String',
        directStoreKey,
        'via SharedPreferencesOhos',
      );
      await ohosStore.setValue('String', removableStoreKey, 'to be removed');
      await ohosStore.setValue('String', parameterKeepKey, 'keep by allowList');
      await ohosStore.setValue(
        'String',
        parameterDeleteKey,
        'delete by allowList',
      );
      await ohosStore.setValue('String', clearPrefixKey1, 'prefix value 1');
      await ohosStore.setValue('String', clearPrefixKey2, 'prefix value 2');
      await ohosStore.setValue('String', clearDefaultKey, 'clear default scope');
      final Map<String, Object> directStoreData = await ohosStore
          .getAllWithPrefix('flutter.direct_store_');
      final bool removeResult = await ohosStore.remove(removableStoreKey);
      final Map<String, Object> directStoreAfterRemove = await ohosStore
          .getAllWithPrefix('flutter.direct_store_');
      final Map<String, Object> parameterFilteredData =
          await ohosStore.getAllWithParameters(
        GetAllParameters(
          filter: PreferencesFilter(
            prefix: 'flutter.parameter_scope_',
            allowList: <String>{parameterKeepKey},
          ),
        ),
      );
      await ohosStore.clearWithParameters(
        ClearParameters(
          filter: PreferencesFilter(
            prefix: 'flutter.parameter_scope_',
            allowList: <String>{parameterDeleteKey},
          ),
        ),
      );
      final Map<String, Object> parameterDataAfterClear =
          await ohosStore.getAllWithPrefix('flutter.parameter_scope_');
      await ohosStore.clearWithPrefix('flutter.clear_prefix_demo_');
      final Map<String, Object> clearPrefixAfterClear = await ohosStore
          .getAllWithPrefix('flutter.clear_prefix_demo_');
      final Map<String, Object> clearDefaultBeforeClear = await ohosStore
          .getAllWithPrefix('flutter.clear_default_');
      final bool clearResult = await ohosStore.clear();
      final Map<String, Object> clearDefaultAfterClear = await ohosStore
          .getAllWithPrefix('flutter.clear_default_');
      _writeLine(displayText, 'direct class type: ${ohosStore.runtimeType}');
      _writeLine(displayText, 'setValue type=String key: $directStoreKey');
      _writeLine(
        displayText,
        'getAllWithPrefix flutter.direct_store_ (Map<key, value>): $directStoreData',
      );
      _writeLine(
        displayText,
        'remove key: $removableStoreKey, result: $removeResult',
      );
      _writeLine(
        displayText,
        'getAllWithPrefix flutter.direct_store_ after remove: $directStoreAfterRemove',
      );
      _writeLine(
        displayText,
        'getAllWithParameters prefix=flutter.parameter_scope_, allowList=[$parameterKeepKey]: $parameterFilteredData',
      );
      _writeLine(
        displayText,
        'clearWithParameters prefix=flutter.parameter_scope_, allowList=[$parameterDeleteKey]: done',
      );
      _writeLine(
        displayText,
        'getAllWithPrefix flutter.parameter_scope_ after clearWithParameters: $parameterDataAfterClear',
      );
      _writeLine(
        displayText,
        'clearWithPrefix flutter.clear_prefix_demo_: done',
      );
      _writeLine(
        displayText,
        'getAllWithPrefix flutter.clear_prefix_demo_ after clearWithPrefix: $clearPrefixAfterClear',
      );
      _writeLine(
        displayText,
        'getAllWithPrefix flutter.clear_default_ before clear: $clearDefaultBeforeClear',
      );
      _writeLine(displayText, 'clear default flutter. scope result: $clearResult');
      _writeLine(
        displayText,
        'getAllWithPrefix flutter.clear_default_ after clear: $clearDefaultAfterClear',
      );
      displayText.writeln(
        '结果说明: 这一组同时覆盖 setValue / getAllWithPrefix / getAllWithParameters / remove / clearWithPrefix / clearWithParameters / clear。'
        '这里显示的是“键 -> 值”的映射；传给 setValue 的 String 只是类型选择器，不会作为结果值显示出来；'
        'allowList 只影响指定 key，prefix 清理只影响对应前缀，clear() 会清理默认 flutter. 作用域。',
      );
      _writeDivider(displayText);

      // Reproduce the low-level async setEncodedStringList prefix bug.
      _writeSection(
        displayText,
        '三、底层 Pigeon 通道演示',
        '验证原始 data_store 通道接口是否可正常工作，这一段主要用于排查 setEncodedStringList 这类底层协议问题。',
      );
      _writeGroup(
        displayText,
        '1. SharedPreferencesAsyncApi.setEncodedStringList',
        '直接调用底层 Pigeon API，观察原始写入结果、原始 getStringList 返回类型，以及公共 async 接口读回结果。',
      );
      const String encodedBugKey = 'test_encoded_string_list_bug';
      final SharedPreferencesPigeonOptions pigeonOptions =
          SharedPreferencesPigeonOptions(useDataStore: true);
      final SharedPreferencesAsyncApi rawAsyncApi = SharedPreferencesAsyncApi(
        messageChannelSuffix: 'data_store',
      );
      final String encodedValue =
          '$jsonListPrefix${jsonEncode(<String>['red', 'green', 'blue'])}';
      await rawAsyncApi.setEncodedStringList(
        encodedBugKey,
        encodedValue,
        pigeonOptions,
      );
      final StringListResult? rawLookupResult = await rawAsyncApi.getStringList(
        encodedBugKey,
        pigeonOptions,
      );
      final List<String>? publicAsyncRead = await _prefs.getStringList(
        encodedBugKey,
        options,
      );
      _writeLine(
        displayText,
        'raw async setEncodedStringList key: $encodedBugKey, value: $encodedValue',
      );
      _writeLine(
        displayText,
        'raw async getStringList type: ${rawLookupResult?.type}, jsonEncodedValue: ${rawLookupResult?.jsonEncodedValue}',
      );
      _writeLine(
        displayText,
        'public async getStringList after raw write: $publicAsyncRead',
      );
      _writeDivider(displayText);

      // Get all stored data using getPreferences
      _writeGroup(
        displayText,
        '2. Async getPreferences / getKeys / clear',
        '验证 async 通用接口的批量读取、key 枚举和按 allowList 清理能力。预期结果是：allowList 中列出的测试 key 会被清掉，不在 allowList 中的 key 会保留。',
      );
      final Map<String, Object> allData = await _prefs.getPreferences(
        const GetPreferencesParameters(filter: PreferencesFilters()),
        options,
      );

      displayText.writeln('getAll:');

      // Add Get Data section
      allData.forEach((key, value) {
        _writeLine(displayText, 'key: $key, value: $value');
      });
      _writeDivider(displayText);

      final Set<String> asyncKeys = await _prefs.getKeys(
        const GetPreferencesParameters(filter: PreferencesFilters()),
        options,
      );
      _writeLine(displayText, 'async getKeys before clear: $asyncKeys');

      await _prefs.clear(
        const ClearPreferencesParameters(
          filter: PreferencesFilters(allowList: _asyncTestKeys),
        ),
        options,
      );
      final Set<String> asyncKeysAfterClear = await _prefs.getKeys(
        const GetPreferencesParameters(filter: PreferencesFilters()),
        options,
      );
      _writeLine(displayText, 'async clear allowList: $_asyncTestKeys');
      _writeLine(
        displayText,
        'async getKeys after clear: $asyncKeysAfterClear',
      );
      displayText.writeln(
        'allowList 观察说明: 预期 $_asyncTestKeys 中的测试 key 被清理；不在 allowList 中的 key（例如 $_counterKey）应继续保留。',
      );
      _writeDivider(displayText);

      // Legacy SharedPreferences API coverage for README interfaces.
      _writeSection(
        displayText,
        '四、README 中 SharedPreferences 公开接口演示',
        '验证 README 对外说明的 legacy SharedPreferences 接口，便于确认这些公开能力在 OHOS 上是否可正常使用。',
      );
      _writeGroup(
        displayText,
        '1. README 16 个公开接口',
        '覆盖 getInstance、set/get 系列、containsKey、getKeys、reload、remove、clear 等 README 中列出的公开接口。',
      );
      final SharedPreferences legacyPrefs =
          await SharedPreferences.getInstance();
      _writeLine(displayText, 'legacy getInstance: ${legacyPrefs.runtimeType}');
      final bool legacySetString = await legacyPrefs.setString(
        'legacy_string',
        'legacy',
      );
      final bool legacySetInt = await legacyPrefs.setInt('legacy_int', 7);
      final bool legacySetDouble = await legacyPrefs.setDouble(
        'legacy_double',
        7.7,
      );
      final bool legacySetBool = await legacyPrefs.setBool('legacy_bool', true);
      final bool legacySetStringList = await legacyPrefs.setStringList(
        'legacy_list',
        <String>['l1', 'l2'],
      );
      _writeLine(displayText, 'legacy setString: $legacySetString');
      _writeLine(displayText, 'legacy setInt: $legacySetInt');
      _writeLine(displayText, 'legacy setDouble: $legacySetDouble');
      _writeLine(displayText, 'legacy setBool: $legacySetBool');
      _writeLine(displayText, 'legacy setStringList: $legacySetStringList');
      _writeLine(
        displayText,
        'legacy getString: ${legacyPrefs.getString('legacy_string')}',
      );
      _writeLine(
        displayText,
        'legacy getInt: ${legacyPrefs.getInt('legacy_int')}',
      );
      _writeLine(
        displayText,
        'legacy getDouble: ${legacyPrefs.getDouble('legacy_double')}',
      );
      _writeLine(
        displayText,
        'legacy getBool: ${legacyPrefs.getBool('legacy_bool')}',
      );
      _writeLine(
        displayText,
        'legacy getStringList: ${legacyPrefs.getStringList('legacy_list')}',
      );
      _writeLine(
        displayText,
        'legacy containsKey: ${legacyPrefs.containsKey('legacy_string')}',
      );
      _writeLine(displayText, 'legacy getKeys: ${legacyPrefs.getKeys()}');
      await legacyPrefs.reload();
      await legacyPrefs.remove('legacy_string');
      await legacyPrefs.clear();
      displayText.writeln('legacy reload/remove/clear: done');
      _writeDivider(displayText);
      displayText.writeln('===== 页面输出结束 =====');

      setState(() {
        _testResults = {'result': displayText.toString()};
      });
    } catch (e, stackTrace) {
      print('[shared_preferences_ohos.example] _testGetAll failed: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    _getAndSetCounter();
    _testGetAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SharedPreferences Demo'),
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: FutureBuilder<int>(
                future: _counter,
                builder: (BuildContext context, AsyncSnapshot<int> snapshot) {
                  switch (snapshot.connectionState) {
                    case ConnectionState.none:
                    case ConnectionState.waiting:
                      return const CircularProgressIndicator();
                    case ConnectionState.active:
                    case ConnectionState.done:
                      if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      } else {
                        return Text(
                          'Button tapped ${snapshot.data} time${snapshot.data == 1 ? '' : 's'}.\n\n'
                          'This should persist across restarts.',
                        );
                      }
                  }
                }),
          ),
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: _buildTestResults(),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildTestResults() {
    if (_testResults.isEmpty) {
      return const Center(child: Text('No test data. Loading...'));
    }

    final String result = _testResults['result']?.toString() ?? 'No data';

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          result,
          style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
        ),
      ),
    );
  }
}
