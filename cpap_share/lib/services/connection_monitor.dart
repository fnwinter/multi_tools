import 'dart:async';

import 'package:flutter/widgets.dart';

import 'cpap_repository.dart';

/// EzShare 네트워크 연결 여부를 3초마다 확인한다.
/// 앱이 백그라운드로 가면 멈추고, 돌아오면 바로 다시 확인한다.
class ConnectionMonitor extends ChangeNotifier {
  ConnectionMonitor(this.repo, {this.interval = const Duration(seconds: 3)});

  final CpapRepository repo;
  final Duration interval;

  Timer? _timer;
  AppLifecycleListener? _lifecycle;
  bool _checking = false;

  /// null: 아직 확인 전
  bool? connected;
  DateTime? lastCheck;

  void start() {
    _lifecycle ??= AppLifecycleListener(
      onResume: _startTimer,
      onPause: _stopTimer,
    );
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(interval, (_) => check());
    check();
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> check() async {
    if (_checking) return;
    // 다운로드 중에는 EzShare 가 응답 중이므로 연결된 것으로 본다.
    if (repo.busy) {
      _set(true);
      return;
    }
    _checking = true;
    try {
      _set(await repo.probe());
    } finally {
      _checking = false;
    }
  }

  void _set(bool value) {
    lastCheck = DateTime.now();
    if (connected != value) {
      connected = value;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _stopTimer();
    _lifecycle?.dispose();
    super.dispose();
  }
}
