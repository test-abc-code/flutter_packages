// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'dart:async';                       // ← 新增
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';  
import 'package:flutter_plugin_android_lifecycle/platform_utils_ohos.dart';  // ← 新增

void main() => runApp(const MyApp());

/// 生命周期监听工具（直接放主文件）
class _LifeCycleObserver {
  // 单例模式
  static final _LifeCycleObserver _instance = _LifeCycleObserver._internal();
  factory _LifeCycleObserver() => _instance;
  _LifeCycleObserver._internal();
  
  static const EventChannel _channel = 
      EventChannel('flutter_plugin_android_lifecycle_event');

  Stream<String>? _stream;
  Stream<String> get stream {
    if (_stream == null) {
      print('[Flutter] 创建EventChannel流');
      _stream = _channel
          .receiveBroadcastStream()
          .map((e) => e as String)
          .asBroadcastStream()
          .handleError((error) {
            print('[Flutter] EventChannel错误: $error');
          });
    }
    return _stream!;
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late StreamSubscription<String> _sub;

  @override
  void initState() {
    super.initState();
    if (PlatformUtils.isOhos){
try {
      _sub = _LifeCycleObserver().stream.listen((event) {
        print('[Flutter] Received lifecycle ===> $event');
      }, onError: (error) {
        print('[Flutter] Lifecycle monitoring error: $error');
      }, onDone: () {
        print('[Flutter] Lifecycle monitoring has been turned off');
      });
      print('[Flutter] Lifecycle monitoring has been set up');
    } catch (e) {
      print('[Flutter] Failed to set lifecycle monitoring: $e');
    }
    }
    
  }

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Sample flutter_plugin_android_lifecycle usage'),
        ),
        body: const Center(
          child: Text(
            'This plugin only provides Android Lifecycle API\n for other Android plugins.',
          ),
        ),
      ),
    );
  }
}