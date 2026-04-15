// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

/// Demo 3: 内置 WebView 启动 Demo
/// 验证 inAppWebView 模式下的 URL 启动和关闭功能
/// 对应接口: `launchUrl()` 和 `closeInAppWebView()`

import 'dart:developer' as dev;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String _kTag = 'UrlLauncher_WebView';

/// 内置 WebView 启动 Demo 页面
class WebViewPage extends StatefulWidget {
  /// Creates a new webview demo page.
  const WebViewPage({super.key});

  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  // 状态变量
  final TextEditingController _urlController = TextEditingController(
    text: 'https://flutter.dev',
  );
  bool _isLaunching = false;
  int _launchCallCount = 0;
  int _launchCallbackCount = 0;
  String? _status;
  String? _error;

  @override
  void initState() {
    super.initState();
    dev.log('WebViewPage initState', name: _kTag);
  }

  @override
  void dispose() {
    dev.log('WebViewPage dispose', name: _kTag);
    _urlController.dispose();
    super.dispose();
  }

  /// 启动 WebView
  Future<void> _launchWebView() async {
    dev.log('_launchWebView called', name: _kTag);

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

    // 检查是否是 http/https
    if (!(url.scheme == 'http' || url.scheme == 'https')) {
      setState(() {
        _error = 'WebView 模式只支持 http/https URL';
      });
      return;
    }

    setState(() {
      _launchCallCount++;
      _isLaunching = true;
      _status = '正在启动 WebView...';
      _error = null;
    });

    try {
      final bool result = await launchUrl(
        url,
        mode: LaunchMode.inAppWebView,
        webViewConfiguration: const WebViewConfiguration(
          enableJavaScript: true,
          enableDomStorage: true,
        ),
      );

      if (!mounted) return;

      dev.log('launchUrl (inAppWebView) result: $result', name: _kTag);

      setState(() {
        _launchCallbackCount++;
        _isLaunching = false;
        _status = result ? 'WebView 已启动' : 'WebView 启动失败';
      });
    } catch (e, stackTrace) {
      dev.log(
        'launchUrl error',
        name: _kTag,
        error: e,
        stackTrace: stackTrace,
      );

      if (!mounted) return;

      setState(() {
        _launchCallbackCount++;
        _isLaunching = false;
        _error = '错误: $e';
        _status = null;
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
        title: const Text('内置 WebView'),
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
                      '验证 inAppWebView 模式。以内置 WebView（如 Safari View Controller）'
                      '方式打开网页，并可关闭已打开的 WebView。',
                      style: TextStyle(
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '平台支持: Android, iOS, OHOS 支持内置 WebView；'
                        '其他平台将回退到外部浏览器。',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue[700],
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
                labelText: 'URL (http/https)',
                hintText: '请输入要在 WebView 中打开的 URL',
                prefixIcon: Icon(Icons.web),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: 16),

            // 按钮区域
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isLaunching ? null : _launchWebView,
                    icon: _isLaunching
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.open_in_browser),
                    label: Text(_isLaunching ? '启动中...' : '启动 WebView'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _closeWebView,
                    icon: const Icon(Icons.close),
                    label: const Text('关闭 WebView'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 诊断区域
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
                    '诊断信息',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text('调用次数: $_launchCallCount'),
                  Text('回调次数: $_launchCallbackCount'),
                  const SizedBox(height: 4),
                  Text(
                    _launchCallCount == _launchCallbackCount
                        ? '链路状态: 正常'
                        : '链路状态: 等待回调...',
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

            // 状态显示
            if (_status != null) ...[
              const Text(
                '状态:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue),
                ),
                child: Text(
                  _status!,
                  style: TextStyle(color: Colors.blue[700]),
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
}
