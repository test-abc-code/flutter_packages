// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

/// Demo 5: 多种 Scheme 支持 Demo
/// 综合验证 url_launcher 对不同 URL scheme 的支持
/// 对应接口: `launchUrl(Uri url, {LaunchMode mode}): Future<bool>`

import 'dart:developer' as dev;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String _kTag = 'UrlLauncher_Schemes';

/// 多种 Scheme 支持 Demo 页面
class SchemesPage extends StatefulWidget {
  /// Creates a new schemes demo page.
  const SchemesPage({super.key});

  @override
  State<SchemesPage> createState() => _SchemesPageState();
}

class _SchemesPageState extends State<SchemesPage> {
  // 各操作计数器
  int _telCallCount = 0;
  int _telCallbackCount = 0;
  int _smsCallCount = 0;
  int _smsCallbackCount = 0;
  int _emailCallCount = 0;
  int _emailCallbackCount = 0;
  int _webCallCount = 0;
  int _webCallbackCount = 0;
  int _storeCallCount = 0;
  int _storeCallbackCount = 0;

  String? _lastError;

  @override
  void initState() {
    super.initState();
    dev.log('SchemesPage initState', name: _kTag);
  }

  @override
  void dispose() {
    dev.log('SchemesPage dispose', name: _kTag);
    super.dispose();
  }

  /// 拨打电话
  Future<void> _launchTel() async {
    dev.log('_launchTel called', name: _kTag);

    setState(() {
      _telCallCount++;
      _lastError = null;
    });

    try {
      final Uri url = Uri.parse('tel:+1234567890');
      final bool result = await launchUrl(url);

      if (!mounted) return;

      dev.log('tel launch result: $result', name: _kTag);
      setState(() => _telCallbackCount++);
    } catch (e, stackTrace) {
      dev.log('tel launch error', name: _kTag, error: e, stackTrace: stackTrace);
      if (!mounted) return;
      setState(() {
        _telCallbackCount++;
        _lastError = '电话: $e';
      });
    }
  }

  /// 发送短信
  Future<void> _launchSms() async {
    dev.log('_launchSms called', name: _kTag);

    setState(() {
      _smsCallCount++;
      _lastError = null;
    });

    try {
      final Uri url = Uri.parse('sms:+1234567890?body=Hello from Flutter!');
      final bool result = await launchUrl(url);

      if (!mounted) return;

      dev.log('sms launch result: $result', name: _kTag);
      setState(() => _smsCallbackCount++);
    } catch (e, stackTrace) {
      dev.log('sms launch error', name: _kTag, error: e, stackTrace: stackTrace);
      if (!mounted) return;
      setState(() {
        _smsCallbackCount++;
        _lastError = '短信: $e';
      });
    }
  }

  /// 发送邮件
  Future<void> _launchEmail() async {
    dev.log('_launchEmail called', name: _kTag);

    setState(() {
      _emailCallCount++;
      _lastError = null;
    });

    try {
      final Uri url = Uri.parse(
        'mailto:test@example.com?subject=Test Subject&body=Test Body',
      );
      final bool result = await launchUrl(url);

      if (!mounted) return;

      dev.log('email launch result: $result', name: _kTag);
      setState(() => _emailCallbackCount++);
    } catch (e, stackTrace) {
      dev.log(
        'email launch error',
        name: _kTag,
        error: e,
        stackTrace: stackTrace,
      );
      if (!mounted) return;
      setState(() {
        _emailCallbackCount++;
        _lastError = '邮件: $e';
      });
    }
  }

  /// 打开网页
  Future<void> _launchWeb() async {
    dev.log('_launchWeb called', name: _kTag);

    setState(() {
      _webCallCount++;
      _lastError = null;
    });

    try {
      final Uri url = Uri.parse('https://flutter.dev');
      final bool result = await launchUrl(url);

      if (!mounted) return;

      dev.log('web launch result: $result', name: _kTag);
      setState(() => _webCallbackCount++);
    } catch (e, stackTrace) {
      dev.log('web launch error', name: _kTag, error: e, stackTrace: stackTrace);
      if (!mounted) return;
      setState(() {
        _webCallbackCount++;
        _lastError = '网页: $e';
      });
    }
  }

  /// 打开应用商店 (OHOS 特有)
  Future<void> _launchStore() async {
    dev.log('_launchStore called', name: _kTag);

    setState(() {
      _storeCallCount++;
      _lastError = null;
    });

    try {
      // OHOS 应用商店链接格式
      final Uri url = Uri.parse(
        'store://appgallery.huawei.com/app/detail?id=C5765880207855137621',
      );
      final bool result = await launchUrl(url);

      if (!mounted) return;

      dev.log('store launch result: $result', name: _kTag);
      setState(() => _storeCallbackCount++);
    } catch (e, stackTrace) {
      dev.log(
        'store launch error',
        name: _kTag,
        error: e,
        stackTrace: stackTrace,
      );
      if (!mounted) return;
      setState(() {
        _storeCallbackCount++;
        _lastError = '应用商店: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('多种 Scheme 支持'),
      ),
      body: SingleChildScrollView(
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
                      '综合验证 url_launcher 对不同 URL scheme 的支持，'
                      '包括电话、短信、邮件、网页等常见 scheme。',
                      style: TextStyle(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // 电话按钮
            _buildSchemeButton(
              icon: Icons.phone,
              title: '拨打电话',
              subtitle: 'tel:+1234567890',
              color: Colors.green,
              callCount: _telCallCount,
              callbackCount: _telCallbackCount,
              onPressed: _launchTel,
            ),

            // 短信按钮
            _buildSchemeButton(
              icon: Icons.message,
              title: '发送短信',
              subtitle: 'sms:+1234567890',
              color: Colors.blue,
              callCount: _smsCallCount,
              callbackCount: _smsCallbackCount,
              onPressed: _launchSms,
            ),

            // 邮件按钮
            _buildSchemeButton(
              icon: Icons.email,
              title: '发送邮件',
              subtitle: 'mailto:test@example.com',
              color: Colors.orange,
              callCount: _emailCallCount,
              callbackCount: _emailCallbackCount,
              onPressed: _launchEmail,
            ),

            // 网页按钮
            _buildSchemeButton(
              icon: Icons.web,
              title: '打开网页',
              subtitle: 'https://flutter.dev',
              color: Colors.purple,
              callCount: _webCallCount,
              callbackCount: _webCallbackCount,
              onPressed: _launchWeb,
            ),

            // 应用商店按钮 (OHOS)
            _buildSchemeButton(
              icon: Icons.store,
              title: '应用商店 (OHOS)',
              subtitle: 'store://appgallery...',
              color: Colors.red,
              callCount: _storeCallCount,
              callbackCount: _storeCallbackCount,
              onPressed: _launchStore,
              badge: 'OHOS特有',
            ),

            const SizedBox(height: 16),

            // 错误显示
            if (_lastError != null) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.red),
                ),
                child: SelectableText(
                  _lastError!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSchemeButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required int callCount,
    required int callbackCount,
    required VoidCallback onPressed,
    String? badge,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      if (badge != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            badge,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '调用: $callCount | 回调: $callbackCount',
                    style: TextStyle(
                      color: callCount == callbackCount
                          ? Colors.green
                          : Colors.orange,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                foregroundColor: Colors.white,
              ),
              child: const Text('测试'),
            ),
          ],
        ),
      ),
    );
  }
}
