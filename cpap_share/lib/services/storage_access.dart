import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// `/sdcard/cpap` 저장소 접근 (MainActivity.kt 의 `cpap_ezshare/storage` 채널).
class StorageAccess {
  static const _channel = MethodChannel('cpap_ezshare/storage');

  static Future<bool> hasAccess() async {
    if (!Platform.isAndroid) return true;
    try {
      return await _channel.invokeMethod<bool>('hasAccess') ?? false;
    } on Object {
      return false;
    }
  }

  /// 권한이 없으면 요청한다. Android 11+ 는 설정 화면으로 이동하므로
  /// 사용자가 앱으로 돌아올 때까지 기다린 뒤 다시 확인한다.
  static Future<bool> ensure() async {
    if (await hasAccess()) return true;
    if (!Platform.isAndroid) return true;
    final bool granted;
    try {
      granted = await _channel.invokeMethod<bool>('requestAccess') ?? false;
    } on Object {
      return false;
    }
    if (granted) return true;

    final resumed = Completer<void>();
    final listener = AppLifecycleListener(onResume: () {
      if (!resumed.isCompleted) resumed.complete();
    });
    try {
      await resumed.future.timeout(const Duration(minutes: 5));
    } on TimeoutException {
      // 아래에서 다시 확인
    } finally {
      listener.dispose();
    }
    return hasAccess();
  }

  /// 외부 저장소 루트 (보통 `/storage/emulated/0`, 즉 /sdcard).
  static Future<String> externalRoot() async {
    if (Platform.isAndroid) {
      try {
        final p = await _channel.invokeMethod<String>('externalRoot');
        if (p != null && p.isNotEmpty) return p;
      } on Object {
        // 기본값 사용
      }
      return '/sdcard';
    }
    return Directory.systemTemp.path;
  }

  /// `/sdcard/cpap`
  static Future<Directory> cpapRoot() async =>
      Directory('${await externalRoot()}/cpap');
}
