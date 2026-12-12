import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'services/connection_monitor.dart';
import 'services/cpap_repository.dart';
import 'services/webview_transport.dart';
import 'ui/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ko');
  final repo = await CpapRepository.create();
  final monitor = ConnectionMonitor(repo)..start();
  runApp(CpapApp(repo: repo, monitor: monitor));
}

class CpapApp extends StatelessWidget {
  const CpapApp({super.key, required this.repo, required this.monitor});
  final CpapRepository repo;
  final ConnectionMonitor monitor;

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF2B6CB0);
    return MaterialApp(
      title: 'CPAP Mask',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: seed, useMaterial3: true),
      darkTheme: ThemeData(
          colorSchemeSeed: seed, brightness: Brightness.dark, useMaterial3: true),
      // ezShare 목록/다운로드용 숨은 WebView 를 앱 전체에 붙여 둔다.
      builder: (context, child) =>
          Platform.isAndroid ? HiddenWebViewHost(child: child!) : child!,
      home: HomeScreen(repo: repo, monitor: monitor),
    );
  }
}
