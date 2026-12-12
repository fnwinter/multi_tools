import 'package:flutter/material.dart';

import '../services/connection_monitor.dart';
import '../services/cpap_repository.dart';
import 'format.dart';
import 'night_screen.dart';
import 'report_screen.dart';

/// 날짜를 선택하면 해당 폴더의 모든 파일을 /sdcard/cpap/YYYYMMDD 에 받고 압축한다.
class DayScreen extends StatefulWidget {
  const DayScreen({super.key, required this.repo, required this.monitor, required this.folder});
  final CpapRepository repo;
  final ConnectionMonitor monitor;
  final String folder;

  @override
  State<DayScreen> createState() => _DayScreenState();
}

class _DayScreenState extends State<DayScreen> {
  DayDownload? _result;
  Object? _error;
  bool _downloading = false;
  String _message = '';
  double? _progress;
  bool _waitingForConnection = false;

  @override
  void initState() {
    super.initState();
    widget.monitor.addListener(_onConnection);
    _start();
  }

  @override
  void dispose() {
    widget.monitor.removeListener(_onConnection);
    super.dispose();
  }

  void _onConnection() {
    if (_waitingForConnection && widget.monitor.connected == true) {
      _waitingForConnection = false;
      _download();
    }
    if (mounted) setState(() {});
  }

  Future<void> _start() async {
    if (widget.monitor.connected == true) {
      await _download();
      return;
    }
    final local = await widget.repo.localDay(widget.folder);
    if (!mounted) return;
    setState(() {
      _result = local;
      _waitingForConnection = local == null;
    });
  }

  Future<void> _download({bool force = false}) async {
    if (_downloading) return;
    setState(() {
      _downloading = true;
      _error = null;
      _message = '준비 중…';
      _progress = null;
    });
    try {
      final r = await widget.repo.downloadDay(widget.folder, force: force, onProgress: (m, f) {
        if (!mounted) return;
        setState(() {
          _message = m;
          _progress = f;
        });
      });
      if (!mounted) return;
      setState(() => _result = r);
    } catch (e) {
      if (!mounted) return;
      // 실패해도 이미 받아 둔 파일이 있으면 그걸로 분석할 수 있게 한다.
      final local = await widget.repo.localDay(widget.folder);
      if (!mounted) return;
      setState(() {
        _error = e;
        _result ??= local;
      });
    } finally {
      if (mounted) setState(() => _downloading = false);
    }
  }

  void _analyze() {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ReportScreen(repo: widget.repo, folder: widget.folder),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final r = _result;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(dateFmt.format(parseFolderDate(widget.folder))),
        actions: [
          if (r != null && !_downloading && widget.monitor.connected == true)
            IconButton(
              tooltip: '모두 다시 받기',
              icon: const Icon(Icons.refresh),
              onPressed: () => _download(force: true),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_downloading) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('ezShare 에서 다운로드 중', style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(value: _progress),
                    const SizedBox(height: 8),
                    Text(_message, style: Theme.of(context).textTheme.bodySmall),
                    if (_progress != null)
                      Text('${(_progress! * 100).toStringAsFixed(0)}%',
                          style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
            ),
          ],
          if (_waitingForConnection && !_downloading)
            Card(
              color: scheme.errorContainer,
              child: ListTile(
                leading: Icon(Icons.wifi_off, color: scheme.onErrorContainer),
                title: Text('ezShare 연결을 기다리는 중',
                    style: TextStyle(color: scheme.onErrorContainer, fontWeight: FontWeight.w600)),
                subtitle: Text('연결되면 이 날짜의 모든 파일을 자동으로 받습니다.',
                    style: TextStyle(color: scheme.onErrorContainer)),
              ),
            ),
          if (_error != null)
            Card(
              color: scheme.errorContainer,
              child: ListTile(
                leading: Icon(Icons.error_outline, color: scheme.onErrorContainer),
                title: Text('다운로드 실패', style: TextStyle(color: scheme.onErrorContainer)),
                subtitle: Text('$_error', style: TextStyle(color: scheme.onErrorContainer)),
                trailing: TextButton(onPressed: _download, child: const Text('재시도')),
              ),
            ),
          if (r != null) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Icon(Icons.folder_zip, color: scheme.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(r.zip.uri.pathSegments.last,
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                      ),
                    ]),
                    const SizedBox(height: 8),
                    SelectableText(r.zip.path, style: Theme.of(context).textTheme.bodySmall),
                    const SizedBox(height: 8),
                    Text('파일 ${r.files.length}개 · ${(r.totalBytes / 1024 / 1024).toStringAsFixed(2)} MB'
                        '${r.downloaded > 0 || r.skipped > 0 ? ' · 새로 받음 ${r.downloaded}, 기존 ${r.skipped}' : ''}'),
                    if (r.strIncluded)
                      Text('STR.edf(기기 설정·전체 추세)도 함께 저장했습니다.',
                          style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: _downloading ? null : _analyze,
              icon: const Icon(Icons.analytics_outlined),
              label: const Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Text('분석', style: TextStyle(fontSize: 17)),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _downloading
                  ? null
                  : () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => NightScreen(repo: widget.repo, folder: widget.folder),
                      )),
              icon: const Icon(Icons.show_chart),
              label: const Text('그래프·호흡 파형 보기'),
            ),
            const SizedBox(height: 16),
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: Text('저장된 파일 (${r.files.length})'),
              children: [
                for (final f in r.files)
                  ListTile(dense: true, contentPadding: EdgeInsets.zero, title: Text(f)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
