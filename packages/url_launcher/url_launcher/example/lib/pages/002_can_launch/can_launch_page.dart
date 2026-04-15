// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

/// Demo 2: URL 可启动检查 Demo
/// 验证 canLaunchUrl 功能，检查设备是否能够处理指定 URL
/// 对应接口: `canLaunchUrl(Uri url): Future<bool>`

import 'dart:developer' as dev;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String _kTag = 'UrlLauncher_CanLaunch';

/// URL 可启动检查 Demo 页面
class CanLaunchPage extends StatefulWidget {
  /// Creates a new can launch demo page.
  const CanLaunchPage({super.key});

  @override
  State<CanLaunchPage> createState() => _CanLaunchPageState();
}

class _CanLaunchPageState extends State<CanLaunchPage> {
  // 状态变量
  final TextEditingController _urlController = TextEditingController(
    text: 'https://flutter.dev',
  );
  bool _isChecking = false;
  bool? _canLaunch;
  String? _error;

  @override
  void initState() {
    super.initState();
    dev.log('CanLaunchPage initState', name: _kTag);
  }

  @override
  void dispose() {
    dev.log('CanLaunchPage dispose', name: _kTag);
    _urlController.dispose();
    super.dispose();
  }

  /// 检查 URL 是否可启动
  Future<void> _checkUrl() async {
    dev.log('_checkUrl called', name: _kTag);

    final String urlString = _urlController.text.trim();
    if (urlString.isEmpty) {
      setState(() {
        _error = '请输入 URL';
      });
      return;
    }

    final Uri? url = Uri.tryParse(urlString);
    if (url == null) {
      setState(() {
        _error = 'URL 格式无效';
      });
      return;
    }

    setState(() {
      _isChecking = true;
      _canLaunch = null;
      _error = null;
    });

    try {
      final bool result = await canLaunchUrl(url);

      if (!mounted) return;

      dev.log('canLaunchUrl result: $result', name: _kTag);

      setState(() {
        _isChecking = false;
        _canLaunch = result;
      });
    } catch (e, stackTrace) {
      dev.log(
        'canLaunchUrl error',
        name: _kTag,
        error: e,
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      setState(() {
        _isChecking = false;
        _error = '错误: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('URL 可启动检查'),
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
                      '验证 canLaunchUrl 功能，检查设备是否能够处理指定 URL。'
                      '支持检查 http、https、tel、sms 等各种 scheme。',
                      style: TextStyle(
                        color: Colors.grey[600],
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
                labelText: 'URL',
                hintText: '请输入要检查的 URL',
                prefixIcon: Icon(Icons.link),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: 16),

            // 检查按钮
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isChecking ? null : _checkUrl,
                icon: _isChecking
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.check_circle),
                label: Text(_isChecking ? '检查中...' : '检查是否可以启动'),
              ),
            ),
            const SizedBox(height: 24),

            // 结果显示区域
            if (_isChecking) ...[
              const Center(child: CircularProgressIndicator()),
              const SizedBox(height: 16),
              const Center(child: Text('正在检查...')),
            ],

            if (_canLaunch != null) ...[
              const Text(
                '检查结果:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _canLaunch! ? Colors.green[50] : Colors.orange[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _canLaunch! ? Colors.green : Colors.orange,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _canLaunch! ? Icons.check_circle : Icons.cancel,
                      color: _canLaunch! ? Colors.green : Colors.orange,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: SelectableText(
                        _canLaunch! ? '可以启动' : '无法启动',
                        style: TextStyle(
                          color: _canLaunch! ? Colors.green : Colors.orange,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            if (_error != null) ...[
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
}
