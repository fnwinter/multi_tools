import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../services/cpap_repository.dart';
import 'format.dart';

/// 받은 파일을 분석해 HTML 보고서를 보여준다.
/// 보고서는 /sdcard/cpap/YYYYMMDD/YYYYMMDD_report.html 로도 저장된다.
class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key, required this.repo, required this.folder});
  final CpapRepository repo;
  final String folder;

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  WebViewController? _controller;
  DayReport? _report;
  Object? _error;
  String _message = '준비 중…';

  @override
  void initState() {
    super.initState();
    _run();
  }

  Future<void> _run() async {
    setState(() {
      _error = null;
      _controller = null;
    });
    try {
      final r = await widget.repo.analyzeDay(widget.folder, onProgress: (m, _) {
        if (mounted) setState(() => _message = m);
      });
      final c = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.disabled)
        ..loadHtmlString(r.html);
      if (!mounted) return;
      setState(() {
        _report = r;
        _controller = c;
      });
    } catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('분석 · ${shortDateFmt.format(parseFolderDate(widget.folder))}'),
        actions: [
          if (_report != null)
            IconButton(
              tooltip: '저장 위치',
              icon: const Icon(Icons.info_outline),
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('보고서 저장: ${_report!.file.path}')),
              ),
            ),
          IconButton(tooltip: '다시 분석', icon: const Icon(Icons.refresh), onPressed: _run),
        ],
      ),
      body: _error != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.error_outline, size: 48),
                  const SizedBox(height: 12),
                  Text('$_error', textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  FilledButton(onPressed: _run, child: const Text('다시 시도')),
                ]),
              ),
            )
          : _controller == null
              ? Center(
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text(_message),
                  ]),
                )
              : WebViewWidget(controller: _controller!),
    );
  }
}
