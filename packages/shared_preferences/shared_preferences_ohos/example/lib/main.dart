// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

// ignore_for_file: public_member_api_docs, unreachable_from_main

import 'package:flutter/material.dart';
import 'package:shared_preferences_ohos/src/shared_preferences_async_ohos.dart'; // Fixed import path
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:shared_preferences_platform_interface/types.dart';
import 'package:shared_preferences_ohos/shared_preferences_ohos.dart';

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
  final SharedPreferencesAsyncPlatform _prefs =
      SharedPreferencesAsyncPlatform.instance!;
  final SharedPreferencesAsyncOhosOptions options =
      const SharedPreferencesAsyncOhosOptions();
  static const String _counterKey = 'counter';
  late Future<int> _counter;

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
      print('===== Start Test GetAll =====');
      
      // Store test data with different types
      print('Storing test data...');
      await _prefs.setInt('test_int64', 9223372036854775807, options);
      print('Stored int64: 9223372036854775807');

      await _prefs.setInt('test_uint32', 2147483648, options);
      print('Stored uint32: 2147483648');

      await _prefs.setInt('test_int32', 4294967296, options);
      print('Stored int32: 4294967296');

      await _prefs.setDouble('test_double', 100.1, options);
      print('Stored double: 100.1');
      
      await _prefs.setDouble('test_double is int', 100.0, options);
      print('Stored double is int: 100.0');

      await _prefs.setString('test_string', 'Hello OHOS', options);
      print('Stored string: Hello OHOS');

      await _prefs.setBool('test_bool', true, options);
      print('Stored bool: true');

      // Get all stored data using getPreferences
      print('Getting all data...');
      int? eeeee = await _prefs.getInt("test_int", options);
      final Map<String, Object> allData = await _prefs.getPreferences(
          const GetPreferencesParameters(filter: PreferencesFilters()),
          options);

      //Print the results
      print('===== Test GetPreferences Results =====');
      print('All Data: $allData');
      print('test_int64: ${allData['test_int64']}');
      print('test_uint32: ${allData['test_uint32']}');
      print('test_int32: ${allData['test_int32']}');
      print('test_double: ${allData['test_double']}');
      print('test_double (is int ?): ${allData['test_double is int']}');
      print('test_string: ${allData['test_string']}');
      print('test_bool: ${allData['test_bool']}');
      print("test get int direct:$eeeee");
      print('=======================================');
    } catch (e, stackTrace) {
      print('===== Error in _testGetAll =====');
      print('Error: $e');
      print('StackTrace: $stackTrace');
      print('=================================');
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
      body: Center(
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
              })),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
