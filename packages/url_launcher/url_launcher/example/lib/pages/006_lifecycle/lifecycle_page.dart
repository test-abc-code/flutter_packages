// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

/// Demo 6: 完整生命周期 Demo
/// 展示 url_launcher 的完整使用流程：检查 → 启动 → 关闭
/// 对应接口: `canLaunchUrl()`, `launchUrl()`, `closeInAppWebView()`

import 'dart:developer' as dev;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String _kTag = 'UrlLauncher_Lifecycle';

/// 完整生命周期 Demo 页面
class LifecyclePage extends StatefulWidget {
  /// Creates a new lifecycle demo page.
  const LifecyclePage({super.key});

  @override
  State<LifecyclePage> createState() => _LifecyclePageState();
}

class _LifecyclePageState extends State<LifecyclePage> {
  // URL 输入
  final TextEditingController _urlController = TextEditingController(
    text: 'https://flutter.dev',
  );

  // 状态变量
  bool? _canLaunch;
  bool _isChecking = false;
  bool _isLaunching = false;

  // 双计数器
  int _launchCallCount = 0;
  int _launchCallbackCount = 0;

  // 结果和状态
  String? _checkResult;
  String? _launchResult;
  String? _status;
  String? _error;

  // 启动模式
  LaunchMode _launchMode = LaunchMode.externalApplication;

  @override
  void initState() {
    super.initState();
    dev.log('LifecyclePage initState', name: _kTag);
  }

  @override
  void dispose() {
    dev.log('LifecyclePage dispose', name: _kTag);
    _urlController.dispose();
    super.dispose();
  }

  /// 检查 URL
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
      _checkResult = null;
      _error = null;
    });

    try {
      final bool result = await canLaunchUrl(url);

      if (!mounted) return;

      dev.log('canLaunchUrl result: $result', name: _kTag);

      setState(() {
        _isChecking = false;
        _canLaunch = result;
        _checkResult = result ? '可以启动 ✓' : '无法启动 ✗';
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
        _error = '检查错误: $e';
      });
    }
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

    // 更新调用计数器
    setState(() {
      _launchCallCount++;
      _isLaunching = true;
      _launchResult = null;
      _error = null;
      _status = '正在启动...';
    });

    try {
      final bool result = await launchUrl(
        url,
        mode: _launchMode,
        webViewConfiguration: const WebViewConfiguration(
          enableJavaScript: true,
          enableDomStorage: true,
        ),
      );

      // mounted 检查
      if (!mounted) return;

      dev.log('launchUrl result: $result', name: _kTag);

      // 通过 setState 更新所有状态
      setState(() {
        _launchCallbackCount++;
        _isLaunching = false;
        _launchResult = result ? '启动成功' : '启动失败';
        _status = result ? '已完成启动' : '启动遇到问题';
      });
    } catch (e, stackTrace) {
      dev.log('launchUrl error', name: _kTag, error: e, stackTrace: stackTrace);

      if (!mounted) return;

      setState(() {
        _launchCallbackCount++;
        _isLaunching = false;
        _error = '启动错误: $e';
        _status = '启动出错';
      });
    }
  }

  /// 关闭 WebView
  Future<void> _closeWebView() async {
    dev.log('_closeWebView called', name: _kTag);

    setState(() {
      _status = '正在关闭 WebView...';
      _error = null;
    });

    try {
      await closeInAppWebView();

      if (!mounted) return;

      dev.log('closeInAppWebView completed', name: _kTag);

      setState(() {
        _status = 'WebView 已关闭';
      });
    } catch (e, stackTrace) {
      dev.log(
        'closeInAppWebView error',
        name: _kTag,
        error: e,
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      setState(() {
        _error = '关闭错误: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('完整生命周期'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 功能说明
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
                      '展示 url_launcher 的完整使用流程：\n'
                      '1. 检查 URL 是否可以启动 (canLaunchUrl)\n'
                      '2. 启动 URL (launchUrl)\n'
                      '3. 关闭 WebView (closeInAppWebView)',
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
                hintText: '请输入要测试的 URL',
                prefixIcon: Icon(Icons.link),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: 16),

            // 启动模式选择
            DropdownButtonFormField<LaunchMode>(
              value: _launchMode,
              decoration: const InputDecoration(
                labelText: '启动模式',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: LaunchMode.externalApplication,
                  child: Text('外部应用 (externalApplication)'),
                ),
                DropdownMenuItem(
                  value: LaunchMode.inAppWebView,
                  child: Text('内置 WebView (inAppWebView)'),
                ),
                DropdownMenuItem(
                  value: LaunchMode.platformDefault,
                  child: Text('平台默认 (platformDefault)'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _launchMode = value);
                }
              },
            ),
            const SizedBox(height: 24),

            // 操作按钮区域
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isChecking ? null : _checkUrl,
                    icon: _isChecking
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check_circle),
                    label: const Text('1. 检查'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: (_isLaunching || _canLaunch == false)
                        ? null
                        : _launchUrl,
                    icon: _isLaunching
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.launch),
                    label: const Text('2. 启动'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _closeWebView,
                    icon: const Icon(Icons.close),
                    label: const Text('3. 关闭'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 双计数器诊断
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
                    '异步链路诊断',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text('启动调用次数: $_launchCallCount'),
                  Text('启动回调次数: $_launchCallbackCount'),
                  Text(
                    '链路状态: ${_launchCallCount == _launchCallbackCount ? '正常 ✓' : '等待中...'}',
                    style: TextStyle(
                      color: _launchCallCount == _launchCallbackCount
                          ? Colors.green
                          : Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 检查结果
            if (_checkResult != null) ...[
              const Text('检查结果:', style: TextStyle(fontWeight: FontWeight.bold)),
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
                child: Text(
                  _checkResult!,
                  style: TextStyle(
                    color: _canLaunch! ? Colors.green : Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],

            // 启动结果
            if (_launchResult != null) ...[
              const Text('启动结果:', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue),
                ),
                child: SelectableText(_launchResult!),
              ),
              const SizedBox(height: 16),
            ],

            // 当前状态
            if (_status != null) ...[
              const Text('当前状态:', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.purple[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.purple),
                ),
                child: Text(_status!),
              ),
              const SizedBox(height: 16),
            ],

            // 错误显示
            if (_error != null) ...[
              const Text('错误:', style: TextStyle(fontWeight: FontWeight.bold)),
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
