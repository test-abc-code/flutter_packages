// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

/// url_launcher Demo 主导航页面
/// 提供所有 Demo 的入口导航

import 'dart:developer' as dev;

import 'package:flutter/material.dart';

import '001_launch_url/launch_url_page.dart';
import '002_can_launch/can_launch_page.dart';
import '003_webview/webview_page.dart';
import '004_launch_string/launch_string_page.dart';
import '005_schemes/schemes_page.dart';
import '006_lifecycle/lifecycle_page.dart';

const String _kTag = 'UrlLauncher_DemoHome';

/// Demo 入口数据类
class _DemoEntry {
  const _DemoEntry({
    required this.id,
    required this.title,
    required this.description,
    required this.builder,
  });

  final String id;
  final String title;
  final String description;
  final WidgetBuilder builder;
}

/// Demo 主导航页面
class DemoHomePage extends StatelessWidget {
  /// Creates a new demo home page.
  const DemoHomePage({super.key});

  // Demo 列表
  static final List<_DemoEntry> _demos = [
    const _DemoEntry(
      id: '001',
      title: 'URL 启动功能',
      description: '验证基本的 URL 启动功能，调用 launchUrl() 打开浏览器或应用',
      builder: _buildLaunchUrlPage,
    ),
    const _DemoEntry(
      id: '002',
      title: 'URL 可启动检查',
      description: '验证 canLaunchUrl() 功能，检查设备是否能够处理指定 URL',
      builder: _buildCanLaunchPage,
    ),
    const _DemoEntry(
      id: '003',
      title: '内置 WebView',
      description: '验证 inAppWebView 模式下的 URL 启动和关闭 WebView 功能',
      builder: _buildWebViewPage,
    ),
    const _DemoEntry(
      id: '004',
      title: 'String 版 URL 启动',
      description: '验证 launchUrlString() 功能，处理特殊格式的 URL 字符串',
      builder: _buildLaunchStringPage,
    ),
    const _DemoEntry(
      id: '005',
      title: '多种 Scheme 支持',
      description: '综合验证对电话、短信、邮件、网页等不同 scheme 的支持',
      builder: _buildSchemesPage,
    ),
    const _DemoEntry(
      id: '006',
      title: '完整生命周期',
      description: '展示检查 → 启动 → 关闭的完整使用流程',
      builder: _buildLifecyclePage,
    ),
  ];

  static Widget _buildLaunchUrlPage(BuildContext context) =>
      const LaunchUrlPage();

  static Widget _buildCanLaunchPage(BuildContext context) =>
      const CanLaunchPage();

  static Widget _buildWebViewPage(BuildContext context) => const WebViewPage();

  static Widget _buildLaunchStringPage(BuildContext context) =>
      const LaunchStringPage();

  static Widget _buildSchemesPage(BuildContext context) => const SchemesPage();

  static Widget _buildLifecyclePage(BuildContext context) =>
      const LifecyclePage();

  @override
  Widget build(BuildContext context) {
    dev.log('DemoHomePage build', name: _kTag);

    return Scaffold(
      appBar: AppBar(
        title: const Text('url_launcher Demo'),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _demos.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final demo = _demos[index];
          return _DemoCard(
            index: index + 1,
            demo: demo,
            onTap: () {
              dev.log('Navigate to Demo ${demo.id}: ${demo.title}', name: _kTag);
              Navigator.push(
                context,
                MaterialPageRoute(builder: demo.builder),
              );
            },
          );
        },
      ),
    );
  }
}

/// Demo 卡片 Widget
class _DemoCard extends StatelessWidget {
  const _DemoCard({
    required this.index,
    required this.demo,
    required this.onTap,
  });

  final int index;
  final _DemoEntry demo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // 序号
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    demo.id,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // 内容
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      demo.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      demo.description,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              // 箭头
              const Icon(
                Icons.chevron_right,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
