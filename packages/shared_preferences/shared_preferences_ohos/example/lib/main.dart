// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';
import 'package:shared_preferences_ohos/shared_preferences_ohos.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:shared_preferences_platform_interface/types.dart';

void main() {
  runApp(const MyApp());
}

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
  // Use the implementation provided in this package.
  final SharedPreferencesOhos _prefs = SharedPreferencesOhos();
  late Future<int> _counter;

  static const String _counterKey = 'flutter.counter';

  Future<void> _incrementCounter() async {
    final Map<String, Object> values = await _prefs.getAll();
    final int counter = ((values[_counterKey] as int?) ?? 0) + 10000000000000000;

    setState(() {
      _counter = _prefs.setValue('Int', _counterKey, counter).then((bool success) {
        return counter;
      });
    });
  }

  Future<void> _testGetAll() async {
    try {
      print('===== Start Test GetAll =====');

      print('Storing test data...');
      await _prefs.setValue('Int', 'test_int64', 9223372036854775807);
      print('Stored int64: 9223372036854775807');

      await _prefs.setValue('Int', 'test_uint32', 2147483648);
      print('Stored uint32: 2147483648');

      await _prefs.setValue('Int', 'test_int32', 4294967296);
      print('Stored int32: 4294967296');

      await _prefs.setValue('Double', 'test_double', 100.1);
      print('Stored double: 100.1');

      await _prefs.setValue('Double', 'test_double is int', 100.0);
      print('Stored double is int: 100.0');

      await _prefs.setValue('String', 'test_string', 'Hello OHOS');
      print('Stored string: Hello OHOS');

      await _prefs.setValue('Bool', 'test_bool', true);
      print('Stored bool: true');

      print('Getting all data...');
      final Map<String, Object> allData = await _prefs.getAllWithParameters(
        GetAllParameters(filter: PreferencesFilter(prefix: '')),
      );

      print('===== Test GetAll Results =====');
      print('All Data: $allData');
      print('test_int64: ${allData['test_int64']}');
      print('test_uint32: ${allData['test_uint32']}');
      print('test_int32: ${allData['test_int32']}');
      print('test_double: ${allData['test_double']}');
      print('test_double (is int ?): ${allData['test_double is int']}');
      print('test_string: ${allData['test_string']}');
      print('test_bool: ${allData['test_bool']}');
      print('=================================');
    } catch (e, st) {
      print('Error in _testGetAll: $e');
      print(st);
    }
  }

  @override
  void initState() {
    super.initState();
    _counter = _prefs.getAll().then((Map<String, Object> values) {
      return (values[_counterKey] as int?) ?? 0;
    });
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
                } else if (snapshot.hasData) {
                  return Text(
                    'Button tapped ${snapshot.data} time${snapshot.data == 1 ? '' : 's'}. This should persist across restarts.',
                  );
                } else {
                  return const Text('platform return empty.');
                }
            }
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
