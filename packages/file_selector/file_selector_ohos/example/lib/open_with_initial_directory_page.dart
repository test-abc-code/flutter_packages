
import 'package:file_selector_platform_interface/file_selector_platform_interface.dart';
import 'package:flutter/material.dart';

class OpenWithInitialDirectoryPage extends StatefulWidget {
  const OpenWithInitialDirectoryPage({super.key});

  @override
  State<OpenWithInitialDirectoryPage> createState() =>
      _OpenWithInitialDirectoryPageState();
}

class _InitialDirOption {
  const _InitialDirOption({required this.label, required this.uri});
  final String label;
  final String? uri;
}

class _OpenWithInitialDirectoryPageState
    extends State<OpenWithInitialDirectoryPage> {
  static const List<_InitialDirOption> _options = <_InitialDirOption>[
    _InitialDirOption(
      label: 'Documents',
      uri: 'file://docs/storage/Users/currentUser/Documents',
    ),
    _InitialDirOption(
      label: 'Download',
      uri: 'file://docs/storage/Users/currentUser/Download',
    ),
    _InitialDirOption(label: '不传 (null)', uri: null),
  ];

  int _selectedIndex = 0;
  String? _resultPath;
  String? _resultMime;
  int? _resultSize;
  Object? _lastError;

  Future<void> _pickFile() async {
    setState(() {
      _resultPath = null;
      _resultMime = null;
      _resultSize = null;
      _lastError = null;
    });

    final _InitialDirOption opt = _options[_selectedIndex];

    const XTypeGroup typeGroup = XTypeGroup(
      label: 'common docs',
      extensions: <String>[
        'txt',
        'json',
        'jpg',
        'png',
      ],
    );

    try {
      final XFile? file = await FileSelectorPlatform.instance.openFile(
        acceptedTypeGroups: <XTypeGroup>[typeGroup],
        initialDirectory: opt.uri,
      );
      if (file == null) {
        return;
      }
      final int size = await file.length();
      if (!mounted) {
        return;
      }
      setState(() {
        _resultPath = file.path;
        _resultMime = file.mimeType;
        _resultSize = size;
      });
    } catch (err) {
      if (!mounted) {
        return;
      }
      setState(() {
        _lastError = err;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final _InitialDirOption current = _options[_selectedIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Open with initialDirectory'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              '验证 initialDirectory 在 OpenHarmony 侧的生效情况。\n'
              '本示例固定走文档选择器路径。',
              style: TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 12),
            const Text(
              '选择初始目录：',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            for (int i = 0; i < _options.length; i++)
              RadioListTile<int>(
                value: i,
                groupValue: _selectedIndex,
                title: Text(_options[i].label),
                subtitle: Text(
                  _options[i].uri ?? '(不传，使用系统默认目录)',
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                onChanged: (int? v) {
                  if (v != null) {
                    setState(() => _selectedIndex = v);
                  }
                },
                dense: true,
              ),
            const SizedBox(height: 8),
            ElevatedButton(
              key: const Key('btn_pick_with_initial_dir'),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.blue,
                backgroundColor: Colors.white,
              ),
              onPressed: _pickFile,
              child: const Text('Pick file with initialDirectory'),
            ),
            const SizedBox(height: 16),
            const Divider(height: 1),
            const SizedBox(height: 12),
            Text(
              '当前传入的 initialDirectory：\n${current.uri ?? '(null)'}',
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 12),
            if (_lastError != null) ...<Widget>[
              const Text(
                'Error:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              SelectableText(
                '$_lastError',
                key: const Key('result_error'),
                style: const TextStyle(color: Colors.red),
              ),
            ] else if (_resultPath != null) ...<Widget>[
              const Text(
                'Selected file:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              SelectableText(
                'path: $_resultPath',
                key: const Key('result_path'),
              ),
              if (_resultMime != null)
                SelectableText('mimeType: $_resultMime'),
              SelectableText('size: ${_resultSize ?? 0} bytes'),
            ] else
              const Text(
                'No file picked yet. 在系统选择器中观察是否落到所选的初始目录。',
                style: TextStyle(color: Colors.grey),
              ),
          ],
        ),
      ),
    );
  }
}
