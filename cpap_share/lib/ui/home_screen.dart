import 'package:flutter/material.dart';

import '../services/connection_monitor.dart';
import '../services/cpap_repository.dart';
import 'day_screen.dart';
import 'format.dart';
import 'settings_screen.dart';
import 'trend_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.repo, required this.monitor});
  final CpapRepository repo;
  final ConnectionMonitor monitor;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// EzShare DATALOG 의 날짜 폴더 (연결됐을 때 가져옴)
  List<String>? _remote;
  String? _remoteError;
  Set<String> _local = {};
  bool _loading = false;
  bool? _wasConnected;

  ConnectionMonitor get _monitor => widget.monitor;

  @override
  void initState() {
    super.initState();
    _monitor.addListener(_onConnection);
    _loadLocal();
    _onConnection();
  }

  @override
  void dispose() {
    _monitor.removeListener(_onConnection);
    super.dispose();
  }

  void _onConnection() {
    final c = _monitor.connected;
    if (c != _wasConnected) {
      _wasConnected = c;
      if (c == true) {
        _loadRemote();
      } else if (c == false) {
        setState(() {
          _remote = null;
          _remoteError = null;
        });
      }
    }
    if (mounted) setState(() {});
  }

  Future<void> _loadLocal() async {
    final l = await widget.repo.listLocalDays();
    if (mounted) setState(() => _local = l.toSet());
  }

  Future<void> _loadRemote() async {
    if (_loading) return;
    setState(() => _loading = true);
    final NightListResult r;
    try {
      r = await widget.repo.listNights();
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _remoteError = '$e';
        });
      }
      return;
    }
    if (!mounted) return;
    setState(() {
      _loading = false;
      if (r.offline) {
        _remoteError = r.error;
      } else {
        _remote = r.folders;
        _remoteError = null;
      }
    });
  }

  Future<void> _refresh() async {
    await _monitor.check();
    await _loadLocal();
    if (_monitor.connected == true) await _loadRemote();
  }

  Future<void> _openDay(String folder) async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => DayScreen(repo: widget.repo, monitor: _monitor, folder: folder),
    ));
    await _loadLocal();
  }

  List<String> get _folders {
    final all = <String>{...?_remote, ..._local}.toList()..sort((a, b) => b.compareTo(a));
    return all;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CPAP Mask'),
        actions: [
          IconButton(
            tooltip: '전체 추세 (STR.edf)',
            icon: const Icon(Icons.insights),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => TrendScreen(repo: widget.repo),
            )),
          ),
          IconButton(
            tooltip: '설정',
            icon: const Icon(Icons.settings),
            onPressed: () async {
              final changed = await Navigator.of(context).push<bool>(MaterialPageRoute(
                builder: (_) => SettingsScreen(repo: widget.repo),
              ));
              if (changed == true) {
                _wasConnected = null;
                await _monitor.check();
              }
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            _StatusCard(
              connected: _monitor.connected,
              baseUrl: widget.repo.settings.baseUrl,
              lastCheck: _monitor.lastCheck,
              error: _remoteError,
              loading: _loading,
            ),
            if (_folders.isEmpty)
              Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    Icon(Icons.sd_card_alert_outlined,
                        size: 48, color: Theme.of(context).colorScheme.outline),
                    const SizedBox(height: 12),
                    Text(
                      _monitor.connected == true
                          ? (_loading
                              ? '날짜 폴더를 불러오는 중…'
                              : _remoteError != null
                                  ? '목록을 가져오지 못했습니다.\n$_remoteError\n\n아래로 당겨 다시 시도하세요.'
                                  : '${widget.repo.settings.datalogPath} 폴더에 날짜 폴더가 없습니다.')
                          : 'ezShare WiFi 에 연결하면 날짜 목록이 자동으로 나타납니다.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
            else ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Text(
                  _remote != null
                      ? 'DATALOG 날짜 폴더 ${_remote!.length}개'
                      : '받아 둔 기록 (/sdcard/cpap)',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              for (final f in _folders)
                _DayTile(
                  folder: f,
                  repo: widget.repo,
                  downloaded: _local.contains(f),
                  available: _remote?.contains(f) ?? false,
                  onTap: () => _openDay(f),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    required this.connected,
    required this.baseUrl,
    required this.lastCheck,
    required this.error,
    required this.loading,
  });

  final bool? connected;
  final String baseUrl;
  final DateTime? lastCheck;
  final String? error;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final checked = lastCheck == null ? '' : ' · ${timeSecFmt.format(lastCheck!)} 확인';
    final (Color bg, Color fg, IconData icon, String title, String sub) = switch (connected) {
      true => (
          Colors.green.withValues(alpha: 0.12),
          Colors.green.shade700,
          Icons.wifi,
          'ezShare 연결됨',
          '$baseUrl$checked',
        ),
      false => (
          scheme.errorContainer,
          scheme.onErrorContainer,
          Icons.wifi_off,
          'ezShare 에 연결되지 않음',
          '휴대폰 WiFi 를 ezShare 네트워크(기본 비밀번호 88888888)에 연결하세요. 3초마다 자동으로 확인합니다.$checked',
        ),
      null => (
          scheme.surfaceContainerHighest,
          scheme.onSurfaceVariant,
          Icons.wifi_find,
          'ezShare 연결 확인 중…',
          baseUrl,
        ),
    };
    return Card(
      margin: const EdgeInsets.all(12),
      color: bg,
      child: Column(
        children: [
          ListTile(
            leading: Icon(icon, color: fg),
            title: Text(title, style: TextStyle(color: fg, fontWeight: FontWeight.w600)),
            subtitle: Text(sub, style: TextStyle(color: fg)),
          ),
          if (loading) const LinearProgressIndicator(minHeight: 2),
        ],
      ),
    );
  }
}

class _DayTile extends StatelessWidget {
  const _DayTile({
    required this.folder,
    required this.repo,
    required this.downloaded,
    required this.available,
    required this.onTap,
  });
  final String folder;
  final CpapRepository repo;
  final bool downloaded;
  final bool available;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = repo.summaryFor(folder);
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: s?.ahi == null ? scheme.surfaceContainerHighest : ahiColor(s!.ahi),
        foregroundColor: Colors.white,
        child: s?.ahi == null
            ? Icon(Icons.nightlight_outlined, color: scheme.onSurfaceVariant)
            : Text(fmtNum(s!.ahi), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
      ),
      title: Text(dateFmt.format(parseFolderDate(folder))),
      subtitle: Text(s == null
          ? (downloaded ? '다운로드됨 · 탭하여 분석' : '탭하여 다운로드')
          : '사용 ${fmtHm(Duration(minutes: s.usageMinutes))} · AHI ${fmtNum(s.ahi)}'
              ' · 압력95% ${fmtNum(s.pressure95)}'),
      trailing: Icon(
        downloaded ? Icons.download_done : Icons.cloud_download_outlined,
        color: downloaded ? Colors.green.shade600 : (available ? scheme.primary : scheme.outline),
      ),
    );
  }
}
