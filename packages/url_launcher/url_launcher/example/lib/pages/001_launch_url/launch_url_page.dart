// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

/// Demo 1: URL 启动功能 Demo
/// 验证基本的 URL 启动功能，包括 http/https URL 的启动能力
/// 对应接口: `launchUrl(Uri url, {LaunchMode mode, ...}): Future<bool>`

import 'dart:developer' as dev;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String _kTag = 'UrlLauncher_LaunchUrl';

/// URL 启动功能 Demo 页面
class LaunchUrlPage extends StatefulWidget {
  /// Creates a new launch URL demo page.
  const LaunchUrlPage({super.key});

  @override
  State<LaunchUrlPage> createState() => _LaunchUrlPageState();
}

class _LaunchUrlPageState extends State<LaunchUrlPage> {
  // 状态变量
  final TextEditingController _urlController = TextEditingController(
    text: 'https://flutter.dev',
  );
  bool _isLaunching = false;
  String? _result;
  String? _error;

  @override
  void initState() {
    super.initState();
    dev.log('LaunchUrlPage initState', name: _kTag);
  }

  @override
  void dispose() {
    dev.log('LaunchUrlPage dispose', name: _kTag);
    _urlController.dispose();
    super.dispose();
  }

  /// 启动 URL
  Future<void> _launchUrl() async {
    dev.log('_launchUrl called', name: _kTag);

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
      _isLaunching = true;
      _result = null;
      _error = null;
    });

    try {
      final bool result = await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );

      if (!mounted) return;

      dev.log('launchUrl result: $result', name: _kTag);

      setState(() {
        _isLaunching = false;
        _result = result ? '启动成功' : '启动失败';
      });
    } catch (e, stackTrace) {
      dev.log('launchUrl error', name: _kTag, error: e, stackTrace: stackTrace);

      if (!mounted) return;

      setState(() {
        _isLaunching = false;
        _error = '错误: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('URL 启动功能'),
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
                      '验证基本的 URL 启动功能。输入 URL 后点击启动按钮，'
                      '将调用 launchUrl() 函数打开系统浏览器或对应应用。',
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
                hintText: '请输入要启动的 URL',
                prefixIcon: Icon(Icons.link),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: 16),

            // 启动按钮
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isLaunching ? null : _launchUrl,
                icon: _isLaunching
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.launch),
                label: Text(_isLaunching ? '启动中...' : '启动 URL'),
              ),
            ),
            const SizedBox(height: 24),

            // 结果显示区域
            if (_isLaunching) ...[
              const Center(child: CircularProgressIndicator()),
              const SizedBox(height: 16),
              const Center(child: Text('正在启动...')),
            ],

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
