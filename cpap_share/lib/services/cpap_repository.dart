import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:archive/archive_io.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../analysis/airsense_analyzer.dart';
import '../analysis/models.dart';
import '../analysis/sleep_insights.dart';
import '../report/html_report.dart';
import 'ezshare_client.dart';
import 'network_binder.dart';
import 'storage_access.dart';
import 'webview_transport.dart';

class AppSettings {
  const AppSettings({required this.baseUrl, required this.datalogPath});

  static const defaultBaseUrl = 'http://ezshare.card';
  static const defaultDatalogPath = 'DATALOG';

  final String baseUrl;

  /// SD 카드 내 DATALOG 경로 (드라이브 문자 제외)
  final String datalogPath;

  /// STR.edf 가 있는 SD 카드 루트 (DATALOG 의 상위 폴더)
  String get rootPath {
    final parts = datalogPath.split(RegExp(r'[\\/]+')).where((s) => s.isNotEmpty).toList();
    if (parts.isNotEmpty) parts.removeLast();
    return parts.join(r'\');
  }

  static Future<AppSettings> load() async {
    final p = await SharedPreferences.getInstance();
    var baseUrl = p.getString('baseUrl') ?? defaultBaseUrl;
    // 이전 버전의 기본 주소가 저장돼 있으면 새 기본 주소로 바꾼다.
    if (baseUrl == 'http://192.168.4.1') baseUrl = defaultBaseUrl;
    return AppSettings(
      baseUrl: baseUrl,
      datalogPath: p.getString('datalogPath') ?? defaultDatalogPath,
    );
  }

  Future<void> save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('baseUrl', baseUrl);
    await p.setString('datalogPath', datalogPath);
  }
}

class NightListResult {
  const NightListResult(this.folders, {required this.offline, this.error});
  final List<String> folders; // 최신순
  final bool offline;
  final String? error;
}

typedef ProgressCallback = void Function(String message, double? fraction);

/// 날짜 폴더 다운로드 결과 (`/sdcard/cpap/YYYYMMDD`).
class DayDownload {
  const DayDownload({
    required this.folder,
    required this.dir,
    required this.zip,
    required this.files,
    required this.totalBytes,
    required this.downloaded,
    required this.skipped,
    this.strIncluded = false,
  });

  final String folder;
  final Directory dir;
  final File zip;
  final List<String> files;
  final int totalBytes;

  /// 이번에 새로 받은 파일 수 / 이미 있어서 건너뛴 파일 수
  final int downloaded;
  final int skipped;

  /// 설정/추세 분석용 STR.edf 를 함께 저장했는지
  final bool strIncluded;
}

/// 분석 보고서 결과.
class DayReport {
  const DayReport({required this.html, required this.file, required this.summary});
  final String html;
  final File file;
  final NightSummary summary;
}

class CpapRepository {
  CpapRepository._(this.settings, this._cache, this._summaries);

  AppSettings settings;
  final FileCache _cache;
  final Map<String, NightSummary> _summaries;
  late EzShareClient _client = _newClient(settings.baseUrl);

  /// Android 에서는 브라우저와 똑같이 요청하도록 숨은 WebView 를 통해 접속한다.
  static EzShareClient _newClient(String baseUrl) => EzShareClient(
        baseUrl: baseUrl,
        transport: Platform.isAndroid ? WebViewTransport.instance : null,
      );

  /// 폴더별 파일 목록 (네트워크 목록 결과 메모)
  final Map<String, List<EzEntry>> _listing = {};

  /// 다운로드 중에는 연결 확인(3초 주기)이 EzShare 에 요청을 보내지 않도록 한다.
  bool busy = false;

  static Future<CpapRepository> create() async {
    final settings = await AppSettings.load();
    final cache = await FileCache.open();
    final summaries = <String, NightSummary>{};
    try {
      final f = File('${cache.root.path}/summaries.json');
      if (await f.exists()) {
        final list = jsonDecode(await f.readAsString()) as List;
        for (final j in list) {
          final s = NightSummary.fromJson(j as Map<String, dynamic>);
          summaries[s.folder] = s;
        }
      }
    } on Object {
      // 손상된 요약 파일은 무시
    }
    return CpapRepository._(settings, cache, summaries);
  }

  Future<void> updateSettings(AppSettings s) async {
    settings = s;
    await s.save();
    _client.close();
    _client = _newClient(s.baseUrl);
    _listing.clear();
  }

  NightSummary? summaryFor(String folder) => _summaries[folder];

  Future<void> _saveSummary(NightSummary s) async {
    _summaries[s.folder] = s;
    final f = File('${_cache.root.path}/summaries.json');
    await f.writeAsString(jsonEncode(_summaries.values.map((e) => e.toJson()).toList()));
  }

  static final _folderRe = RegExp(r'^\d{8}$');

  /// EzShare 연결 여부를 가볍게 확인한다 (HTTP 대신 TCP 연결만 시도).
  /// `ezshare.card` 는 EzShare WiFi 의 DNS 에서만 풀리므로 다른 네트워크에서는 실패한다.
  Future<bool> probe({Duration timeout = const Duration(milliseconds: 2500)}) async {
    await NetworkBinder.bindToWifi();
    final uri = Uri.tryParse(settings.baseUrl);
    if (uri == null || uri.host.isEmpty) return false;
    try {
      final socket = await Socket.connect(uri.host, uri.hasPort ? uri.port : 80, timeout: timeout);
      socket.destroy();
      return true;
    } on Object {
      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // /sdcard/cpap/YYYYMMDD 저장소

  Future<Directory> localDayDir(String folder) async =>
      Directory('${(await StorageAccess.cpapRoot()).path}/$folder');

  File zipFor(Directory dir, String folder) => File('${dir.path}/${folder}_cpap.zip');

  /// /sdcard/cpap 에 받아 둔 날짜 폴더 (최신순). 권한이 없으면 빈 목록.
  Future<List<String>> listLocalDays() async {
    if (!await StorageAccess.hasAccess()) return [];
    final root = await StorageAccess.cpapRoot();
    if (!await root.exists()) return [];
    final out = <String>[];
    await for (final e in root.list()) {
      if (e is! Directory) continue;
      final name = e.uri.pathSegments.where((s) => s.isNotEmpty).last;
      if (!_folderRe.hasMatch(name)) continue;
      if (await e.list().any((f) => f.path.toLowerCase().endsWith('.edf'))) out.add(name);
    }
    out.sort((a, b) => b.compareTo(a));
    return out;
  }

  Future<bool> isDownloaded(String folder) async {
    if (!await StorageAccess.hasAccess()) return false;
    final dir = await localDayDir(folder);
    return zipFor(dir, folder).exists();
  }

  /// 날짜 폴더의 모든 파일을 `/sdcard/cpap/YYYYMMDD/` 에 받고
  /// `YYYYMMDD_cpap.zip` 하나로 묶는다. 크기가 같은 파일은 다시 받지 않는다.
  Future<DayDownload> downloadDay(String folder,
      {ProgressCallback? onProgress, bool force = false}) async {
    if (!await StorageAccess.ensure()) {
      throw EzShareException('저장소 권한이 없습니다. "모든 파일 접근" 권한을 허용해야 /sdcard/cpap 에 저장할 수 있습니다.');
    }
    final dir = await localDayDir(folder);
    await dir.create(recursive: true);

    busy = true;
    try {
      await NetworkBinder.bindToWifi();
      onProgress?.call('파일 목록 가져오는 중…', null);
      final entries = (await _client.listDir(_folderPath(folder))).where((e) => !e.isDir).toList();
      _listing[folder] = entries;
      if (entries.isEmpty) throw EzShareException('$folder 폴더에 파일이 없습니다.');

      final totalKb = entries.fold<int>(0, (a, e) => a + (e.sizeKb ?? 0));
      var doneKb = 0;
      var downloaded = 0, skipped = 0;
      for (var i = 0; i < entries.length; i++) {
        final e = entries[i];
        final out = File('${dir.path}/${e.name}');
        final label = '(${i + 1}/${entries.length}) ${e.name}';
        if (!force && await _sameSize(out, e.sizeKb)) {
          skipped++;
        } else {
          final url = e.url ?? _client.downloadUri(e.path);
          final bytes = await _client.download(url, onProgress: (rec, _) {
            onProgress?.call('$label  ${(rec / 1024).toStringAsFixed(0)} KB',
                totalKb > 0 ? ((doneKb + rec / 1024) / totalKb).clamp(0.0, 1.0) : null);
          });
          await out.writeAsBytes(bytes, flush: true);
          // 앱 캐시에도 넣어 두면 기존 그래프 화면이 다시 받지 않는다.
          await _cache.put(e.path, bytes);
          downloaded++;
        }
        doneKb += e.sizeKb ?? 0;
        onProgress?.call(label, totalKb > 0 ? (doneKb / totalKb).clamp(0.0, 1.0) : null);
      }

      // 압력 설정과 전체 추세 분석용 STR.edf (SD 카드 루트) — 실패해도 계속한다.
      var strIncluded = false;
      try {
        onProgress?.call('STR.edf (설정/추세) 받는 중…', null);
        final rootEntries = await _client.listDir(settings.rootPath);
        final str = rootEntries.where((e) => !e.isDir && e.name.toUpperCase() == 'STR.EDF');
        if (str.isNotEmpty) {
          final bytes = await _client.download(str.first.url ?? _client.downloadUri(str.first.path));
          await File('${dir.path}/STR.edf').writeAsBytes(bytes, flush: true);
          await _cache.put(str.first.path, bytes);
          strIncluded = true;
        }
      } on Object {
        strIncluded = await File('${dir.path}/STR.edf').exists();
      }

      onProgress?.call('압축 파일 만드는 중…', null);
      final zip = zipFor(dir, folder);
      final dirPath = dir.path;
      final zipPath = zip.path;
      await _Bg.zip(dirPath, zipPath, folder);

      final files = await _localFileNames(dir, folder);
      var total = 0;
      for (final f in files) {
        total += await File('${dir.path}/$f').length();
      }
      return DayDownload(
        folder: folder,
        dir: dir,
        zip: zip,
        files: files,
        totalBytes: total,
        downloaded: downloaded,
        skipped: skipped,
        strIncluded: strIncluded,
      );
    } finally {
      busy = false;
    }
  }

  /// 이미 받아 둔 폴더 정보 (오프라인에서 사용).
  Future<DayDownload?> localDay(String folder) async {
    if (!await StorageAccess.hasAccess()) return null;
    final dir = await localDayDir(folder);
    if (!await dir.exists()) return null;
    final files = await _localFileNames(dir, folder);
    if (!files.any((f) => f.toLowerCase().endsWith('.edf'))) return null;
    var total = 0;
    for (final f in files) {
      total += await File('${dir.path}/$f').length();
    }
    return DayDownload(
      folder: folder,
      dir: dir,
      zip: zipFor(dir, folder),
      files: files,
      totalBytes: total,
      downloaded: 0,
      skipped: files.length,
      strIncluded: files.contains('STR.edf'),
    );
  }

  Future<List<String>> _localFileNames(Directory dir, String folder) async {
    final out = <String>[];
    await for (final e in dir.list()) {
      if (e is! File) continue;
      final name = e.uri.pathSegments.last;
      if (name == '${folder}_cpap.zip' || name.endsWith('_report.html')) continue;
      out.add(name);
    }
    out.sort();
    return out;
  }

  static Future<bool> _sameSize(File f, int? sizeKb) async {
    if (!await f.exists()) return false;
    final len = await f.length();
    if (len == 0) return false;
    if (sizeKb == null) return true;
    return (len / 1024 - sizeKb).abs() <= 1.01;
  }

  static Future<void> _writeZip(String dirPath, String zipPath, String folder) async {
    final tmp = File('$zipPath.tmp');
    final enc = ZipFileEncoder();
    enc.create(tmp.path);
    final files = await Directory(dirPath)
        .list()
        .where((e) => e is File)
        .cast<File>()
        .where((f) {
          final n = f.uri.pathSegments.last;
          return !n.endsWith('.zip') && !n.endsWith('.tmp') && !n.endsWith('_report.html');
        })
        .toList();
    files.sort((a, b) => a.path.compareTo(b.path));
    for (final f in files) {
      await enc.addFile(f, '$folder/${f.uri.pathSegments.last}');
    }
    await enc.close();
    final zip = File(zipPath);
    if (await zip.exists()) await zip.delete();
    await tmp.rename(zipPath);
  }

  /// `/sdcard/cpap/YYYYMMDD` 의 EDF 파일을 읽어 자세한 HTML 보고서를 만든다.
  Future<DayReport> analyzeDay(String folder, {ProgressCallback? onProgress}) async {
    final dir = await localDayDir(folder);
    if (!await dir.exists()) {
      throw EzShareException('$folder 기록을 먼저 다운로드하세요.');
    }
    onProgress?.call('파일 읽는 중…', null);
    final files = <String, Uint8List>{};
    Uint8List? str;
    await for (final e in dir.list()) {
      if (e is! File) continue;
      final name = e.uri.pathSegments.last;
      if (name.toUpperCase() == 'STR.EDF') {
        str = await e.readAsBytes();
        continue;
      }
      final kind = AirSenseAnalyzer.fileKind(name);
      if (kind == null) continue;
      // BRP(25Hz 파형)는 크기가 크므로 헤더(세션 시간)만 필요할 때를 빼고는 읽지 않는다.
      if (kind == 'BRP') continue;
      files[name] = await e.readAsBytes();
    }
    if (files.isEmpty) throw EzShareException('$folder 폴더에 분석할 EDF 파일이 없습니다.');

    onProgress?.call('수면 데이터 분석 중…', null);
    final strBytes = str;
    final result = await _Bg.report(folder, files, strBytes);

    final file = File('${dir.path}/${folder}_report.html');
    await file.writeAsString(result.html, flush: true);
    await _saveSummary(result.summary);
    return DayReport(html: result.html, file: file, summary: result.summary);
  }

  static List<DailyStat>? _tryStr(Uint8List bytes) {
    try {
      return AirSenseAnalyzer.parseStr(bytes);
    } on Object {
      return null;
    }
  }

  Future<bool> _hasLocal(String folder, String kind) async {
    if (!await StorageAccess.hasAccess()) return false;
    final dir = await localDayDir(folder);
    if (!await dir.exists()) return false;
    return dir.list().any((e) => e is File && AirSenseAnalyzer.fileKind(e.uri.pathSegments.last) == kind);
  }

  /// 받아 둔 로컬 폴더에서 [kinds] 파일을 읽는다. 없으면 null.
  Future<Map<String, Uint8List>?> _localFiles(String folder, Set<String> kinds) async {
    if (!await StorageAccess.hasAccess()) return null;
    final dir = await localDayDir(folder);
    if (!await dir.exists()) return null;
    final out = <String, Uint8List>{};
    await for (final e in dir.list()) {
      if (e is! File) continue;
      final name = e.uri.pathSegments.last;
      if (kinds.contains(AirSenseAnalyzer.fileKind(name))) out[name] = await e.readAsBytes();
    }
    return out.isEmpty ? null : out;
  }

  /// DATALOG 아래 날짜 폴더 목록. 연결 실패 시 캐시된 폴더를 반환.
  Future<NightListResult> listNights() async {
    await NetworkBinder.bindToWifi();
    try {
      var folders = <String>[];
      EzShareException? firstError;
      try {
        folders = _dateFolders(await _client.listDir(settings.datalogPath));
      } on EzShareException catch (e) {
        firstError = e;
      }
      if (folders.isEmpty) {
        // 설정된 경로에 날짜 폴더가 없으면 SD 카드 루트에서 DATALOG 폴더를 찾는다.
        final found = await _findDatalog();
        if (found != null) {
          await updateSettings(AppSettings(baseUrl: settings.baseUrl, datalogPath: found.$1));
          folders = found.$2;
        } else if (firstError != null) {
          throw firstError;
        } else {
          throw EzShareException(
              '${settings.datalogPath} 에 날짜 폴더가 없고, SD 카드 루트에서도 DATALOG 폴더를 찾지 못했습니다.');
        }
      }
      return NightListResult(folders, offline: false);
    } on Object catch (e) {
      final message = e is EzShareException ? e.message : '목록을 가져오지 못했습니다: $e';
      final cached = await _cache.list(settings.datalogPath);
      final folders = cached
          .where((e) => e.isDir && _folderRe.hasMatch(e.name))
          .map((e) => e.name)
          .toList()
        ..sort((a, b) => b.compareTo(a));
      return NightListResult(folders, offline: true, error: message);
    }
  }

  static List<String> _dateFolders(List<EzEntry> entries) => entries
      .where((e) => e.isDir && _folderRe.hasMatch(e.name))
      .map((e) => e.name)
      .toList()
    ..sort((a, b) => b.compareTo(a));

  /// SD 카드 루트(및 한 단계 아래)에서 날짜 폴더가 들어 있는 DATALOG 폴더를 찾는다.
  /// `DATALOG`, `_DATALOG`, `Data\DATALOG` 처럼 이름이나 위치가 다른 경우를 처리한다.
  Future<(String, List<String>)?> _findDatalog() async {
    final List<EzEntry> root;
    try {
      root = await _client.listDir('');
    } on EzShareException {
      return null;
    }
    final dirs = root.where((e) => e.isDir).toList();
    // 이름에 DATALOG 가 들어간 폴더 우선, 그다음 나머지 폴더 한 단계 아래
    final direct = dirs.where((e) => e.name.toUpperCase().contains('DATALOG'));
    for (final d in direct) {
      final folders = await _tryDateFolders(d.path);
      if (folders.isNotEmpty) return (d.path, folders);
    }
    for (final d in dirs.where((e) => !e.name.toUpperCase().contains('DATALOG'))) {
      final List<EzEntry> sub;
      try {
        sub = await _client.listDir(d.path);
      } on EzShareException {
        continue;
      }
      for (final s in sub.where((e) => e.isDir && e.name.toUpperCase().contains('DATALOG'))) {
        final folders = await _tryDateFolders(s.path);
        if (folders.isNotEmpty) return (s.path, folders);
      }
    }
    return null;
  }

  Future<List<String>> _tryDateFolders(String path) async {
    try {
      return _dateFolders(await _client.listDir(path));
    } on EzShareException {
      return [];
    }
  }

  String _folderPath(String folder) => '${settings.datalogPath}\\$folder';

  Future<List<EzEntry>> _listFolder(String folder, {bool forceNetwork = false}) async {
    if (!forceNetwork && _listing.containsKey(folder)) return _listing[folder]!;
    try {
      final entries = await _client.listDir(_folderPath(folder));
      _listing[folder] = entries;
      return entries;
    } on EzShareException {
      final cached = await _cache.list(_folderPath(folder));
      if (cached.isEmpty) rethrow;
      return cached;
    }
  }

  Future<Map<String, Uint8List>> _fetchAll(
    List<EzEntry> entries,
    ProgressCallback? onProgress, {
    bool forceDownload = false,
  }) async {
    final out = <String, Uint8List>{};
    final totalKb = entries.fold<int>(0, (a, e) => a + (e.sizeKb ?? 0));
    var doneKb = 0;
    for (final e in entries) {
      Uint8List? bytes = forceDownload ? null : await _cache.get(e);
      if (bytes == null) {
        final url = e.url ?? _client.downloadUri(e.path);
        bytes = await _client.download(url, onProgress: (rec, _) {
          onProgress?.call(
            '${e.name} 다운로드 중… ${(rec / 1024).toStringAsFixed(0)} KB',
            totalKb > 0 ? ((doneKb + rec / 1024) / totalKb).clamp(0.0, 1.0) : null,
          );
        });
        await _cache.put(e.path, bytes);
      }
      doneKb += e.sizeKb ?? 0;
      out[e.name] = bytes;
    }
    return out;
  }

  /// 하룻밤 데이터 다운로드 + 분석 (BRP 제외).
  Future<NightReport> loadNight(String folder,
      {ProgressCallback? onProgress, bool forceDownload = false}) async {
    final local = forceDownload ? null : await _localFiles(folder, const {'PLD', 'EVE', 'SAD', 'CSL'});
    if (local != null) {
      onProgress?.call('분석 중…', null);
      final report = await _Bg.night(folder, local);
      await _saveSummary(report.toSummary());
      return report;
    }
    await NetworkBinder.bindToWifi();
    onProgress?.call('파일 목록 가져오는 중…', null);
    final entries = await _listFolder(folder, forceNetwork: forceDownload);
    final wanted = entries
        .where((e) => !e.isDir && const {'PLD', 'EVE', 'SAD', 'CSL'}
            .contains(AirSenseAnalyzer.fileKind(e.name)))
        .toList();
    if (wanted.isEmpty) {
      throw EzShareException('$folder 폴더에 분석할 EDF 파일(PLD/EVE/SAD)이 없습니다.');
    }
    final files = await _fetchAll(wanted, onProgress, forceDownload: forceDownload);
    onProgress?.call('분석 중…', null);
    final report = await _Bg.night(folder, files);
    await _saveSummary(report.toSummary());
    return report;
  }

  /// BRP (고해상도 유량 파형) 크기 합계 (KB). 목록에 크기가 없으면 null.
  Future<int?> brpSizeKb(String folder) async {
    if (await _hasLocal(folder, 'BRP')) return 0; // 이미 받아 둠 → 확인 대화상자 불필요
    final entries = await _listFolder(folder);
    final brp = entries.where((e) => AirSenseAnalyzer.fileKind(e.name) == 'BRP');
    if (brp.isEmpty) return 0;
    if (brp.any((e) => e.sizeKb == null)) return null;
    return brp.fold<int>(0, (a, e) => a + e.sizeKb!);
  }

  Future<void> loadBrp(NightReport report, {ProgressCallback? onProgress}) async {
    var files = await _localFiles(report.folder, const {'BRP'});
    if (files == null) {
      await NetworkBinder.bindToWifi();
      final entries = await _listFolder(report.folder);
      final brp = entries.where((e) => AirSenseAnalyzer.fileKind(e.name) == 'BRP').toList();
      if (brp.isEmpty) throw EzShareException('BRP 파일이 없습니다.');
      files = await _fetchAll(brp, onProgress);
    }
    final brpFiles = files;
    onProgress?.call('파형 분석 중…', null);
    final r = await _Bg.brp(brpFiles);
    report.flow = r.flow;
    report.flowPressure = r.pressure;
  }

  /// SD 카드 루트의 STR.edf (전체 기간 일별 요약).
  Future<List<DailyStat>> loadDailyStats({ProgressCallback? onProgress}) async {
    await NetworkBinder.bindToWifi();
    final root = settings.rootPath;
    final strPath = root.isEmpty ? 'STR.edf' : '$root\\STR.edf';
    EzEntry entry;
    try {
      onProgress?.call('STR.edf 찾는 중…', null);
      final entries = await _client.listDir(root);
      entry = entries.firstWhere(
        (e) => !e.isDir && e.name.toUpperCase() == 'STR.EDF',
        orElse: () => throw EzShareException('SD 카드 루트에 STR.edf 가 없습니다.'),
      );
    } on EzShareException {
      // 오프라인: 캐시된 파일 사용
      final f = _cache.fileFor(strPath);
      if (!await f.exists()) rethrow;
      entry = EzEntry(name: 'STR.edf', path: strPath, isDir: false,
          sizeKb: ((await f.length()) / 1024).ceil());
    }
    final files = await _fetchAll([entry], onProgress);
    onProgress?.call('분석 중…', null);
    final bytes = files.values.first;
    return _Bg.str(bytes);
  }

  Future<int> cacheBytes() => _cache.totalBytes();

  Future<void> clearCache() async {
    await _cache.clear();
    _summaries.clear();
    _listing.clear();
  }
}

/// 백그라운드 Isolate 작업.
///
/// 인스턴스 메서드 안에서 만든 클로저는 `this`(저장소 → 연결 감시 타이머 → 위젯…)를
/// 함께 잡아서 Isolate 로 보낼 수 없다 ("object is unsendable"). 반드시 static 함수
/// 안에서 클로저를 만들어 넘길 값만 잡히게 한다.
abstract final class _Bg {
  static Future<void> zip(String dirPath, String zipPath, String folder) =>
      Isolate.run(() => CpapRepository._writeZip(dirPath, zipPath, folder));

  static Future<NightReport> night(String folder, Map<String, Uint8List> files) =>
      Isolate.run(() => AirSenseAnalyzer.analyzeNight(folder, files));

  static Future<({TimeSeries flow, TimeSeries pressure})> brp(Map<String, Uint8List> files) =>
      Isolate.run(() => AirSenseAnalyzer.parseBrp(files));

  static Future<List<DailyStat>> str(Uint8List bytes) =>
      Isolate.run(() => AirSenseAnalyzer.parseStr(bytes));

  static Future<({String html, NightSummary summary})> report(
          String folder, Map<String, Uint8List> files, Uint8List? strBytes) =>
      Isolate.run(() {
        final report = AirSenseAnalyzer.analyzeNight(folder, files);
        final daily = strBytes == null ? null : CpapRepository._tryStr(strBytes);
        final insights = SleepInsights.analyze(report, daily: daily);
        return (html: HtmlReport.build(insights), summary: report.toSummary());
      });
}
