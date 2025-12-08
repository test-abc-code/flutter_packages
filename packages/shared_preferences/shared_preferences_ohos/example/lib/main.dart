/*
 * Copyright (c) 2023 Hunan OpenValley Digital Industry Development Co., Ltd.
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

  // Store the latest test data to display in the UI.
  Map<String, Object> _testResults = <String, Object>{};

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

  // Run the test storage and return all preferences. Also update UI state.
  Future<Map<String, Object>> _testGetAll() async {
    try {
      // Store test data with different types
      await _prefs.setValue('Int', 'test_int64', 9223372036854775807);
      await _prefs.setValue('Int', 'test_uint32', 2147483648);
      await _prefs.setValue('Int', 'test_int32', 4294967296);
      await _prefs.setValue('Double', 'test_double', 100.1);
      await _prefs.setValue('Double', 'test_double is int', 100.0);
      await _prefs.setValue('String', 'test_string', 'Hello OHOS');
      await _prefs.setValue('Bool', 'test_bool', true);

      final Map<String, Object> allData = await _prefs.getAllWithParameters(
        GetAllParameters(filter: PreferencesFilter(prefix: '')),
      );

      // Create a result map that shows both what was set and what was retrieved
      final Map<String, Object> displayResults = <String, Object>{
        '=== Set Data ===': '',
        'test_int64 (Int)': 9223372036854775807,
        'test_uint32 (Int)': 2147483648,
        'test_int32 (Int)': 4294967296,
        'test_double (Double)': 100.1,
        'test_double is int (Double)': 100.0,
        'test_string (String)': 'Hello OHOS',
        'test_bool (Bool)': true,
        '=== Retrieved Data ===': '',
        ...allData,
      };

      setState(() {
        _testResults = displayResults;
      });

      return allData;
    } catch (e) {
      setState(() {
        _testResults = <String, Object>{'error': '$e'};
      });
      return <String, Object>{};
    }
  }

  // Called when FAB is pressed — run the test and show results.
  Future<void> _showTestData() async {
    await _testGetAll();
  }

  @override
  void initState() {
    super.initState();
    _counter = _prefs.getAll().then((Map<String, Object> values) {
      return (values[_counterKey] as int?) ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SharedPreferences Demo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            FutureBuilder<int>(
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
            const SizedBox(height: 16),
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
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showTestData,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildTestResults() {
    if (_testResults.isEmpty) {
      return const Center(child: Text('No test data. Press + to run tests.'));
    }

    final List<MapEntry<String, Object>> entries = _testResults.entries.toList();

    return ListView.builder(
      itemCount: entries.length,
      itemBuilder: (BuildContext context, int index) {
        final MapEntry<String, Object> e = entries[index];
        return ListTile(
          title: Text(e.key),
          subtitle: Text('${e.value}'),
        );
      },
    );
  }
}
