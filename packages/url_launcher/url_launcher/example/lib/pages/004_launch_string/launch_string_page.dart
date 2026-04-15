// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

/// Demo 4: String 版 URL 启动 Demo
/// 验证 launchUrlString 功能，用于处理特殊格式的 URL 字符串
/// 对应接口: `launchUrlString(String urlString, {...}): Future<bool>`

import 'dart:developer' as dev;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String _kTag = 'UrlLauncher_LaunchString';

/// String 版 URL 启动 Demo 页面
class LaunchStringPage extends StatefulWidget {
  /// Creates a new launch string demo page.
  const LaunchStringPage({super.key});

  @override
  State<LaunchStringPage> createState() => _LaunchStringPageState();
}

class _LaunchStringPageState extends State<LaunchStringPage> {
  // 状态变量
  final TextEditingController _urlController = TextEditingController(
    text: 'https://flutter.dev',
  );
  bool _isLaunching = false;
  int _callCount = 0;
  int _callbackCount = 0;
  String? _result;
  String? _error;

  @override
  void initState() {
    super.initState();
    dev.log('LaunchStringPage initState', name: _kTag);
  }

  @override
  void dispose() {
    dev.log('LaunchStringPage dispose', name: _kTag);
    _urlController.dispose();
    super.dispose();
  }

  /// 使用 String 版启动 URL
  Future<void> _launchUrlString() async {
    dev.log('_launchUrlString called', name: _kTag);

    final String urlString = _urlController.text.trim();
    if (urlString.isEmpty) {
      setState(() {
        _error = '请输入 URL';
      });
      return;
    }

    // 更新调用计数器
    setState(() {
      _callCount++;
      _isLaunching = true;
      _result = null;
      _error = null;
    });

    try {
      final bool result = await launchUrlString(
        urlString,
        mode: LaunchMode.externalApplication,
      );

      // mounted 检查后再更新状态
      if (!mounted) return;

      dev.log('launchUrlString result: $result', name: _kTag);

      setState(() {
        _callbackCount++;
        _isLaunching = false;
        _result = result ? '启动成功' : '启动失败';
      });
    } catch (e, stackTrace) {
      dev.log(
        'launchUrlString error',
        name: _kTag,
        error: e,
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      setState(() {
        _callbackCount++;
        _isLaunching = false;
        _error = '错误: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('String 版 URL 启动'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 功能说明卡片
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '功能说明',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '验证 launchUrlString 功能。与 launchUrl 功能相同，但接受 String 参数。'
                      '用于处理 Dart Uri 类认为无效但平台可能接受的 URL 字符串。',
                      style: TextStyle(
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '注意: 建议优先使用 launchUrl() 以确保 URL 有效性，'
                        '仅在特殊情况下使用 launchUrlString()。',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.orange[800],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // URL 输入框
            TextField(
              controller: _urlController,
              decoration: const InputDecoration(
                labelText: 'URL 字符串',
                hintText: '请输入要启动的 URL 字符串',
                prefixIcon: Icon(Icons.text_fields),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: 16),

            // 启动按钮
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isLaunching ? null : _launchUrlString,
                icon: _isLaunching
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.launch),
                label: Text(_isLaunching ? '启动中...' : '启动 URL (String版)'),
              ),
            ),
            const SizedBox(height: 24),

            // 双计数器诊断区域
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '异步链路诊断（双计数器）',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text('调用次数 (_callCount): $_callCount'),
                  Text('回调次数 (_callbackCount): $_callbackCount'),
                  const SizedBox(height: 4),
                  Text(
                    '诊断: ${_getDiagnosisMessage()}',
                    style: TextStyle(
                      color: _getDiagnosisColor(),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 结果显示
            if (_result != null) ...[
              const Text(
                '结果:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green),
                ),
                child: SelectableText(
                  _result!,
                  style: const TextStyle(color: Colors.green),
                ),
              ),
            ],

            if (_error != null) ...[
              const SizedBox(height: 16),
              const Text(
                '错误:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red),
                ),
                child: SelectableText(
                  _error!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _getDiagnosisMessage() {
    if (_callCount == 0) {
      return '等待调用...';
    }
    if (_callCount == _callbackCount) {
      return '链路正常 - 调用与回调次数一致';
    }
    return '等待回调中... 调用($_callCount) ≠ 回调($_callbackCount)';
  }

  Color _getDiagnosisColor() {
    if (_callCount == 0) return Colors.grey;
    if (_callCount == _callbackCount) return Colors.green;
    return Colors.orange;
  }
}
