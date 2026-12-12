import 'dart:io';
import 'dart:math' as math;

import 'package:cpap_ezshare/analysis/airsense_analyzer.dart';
import 'package:cpap_ezshare/analysis/models.dart';
import 'package:cpap_ezshare/analysis/sleep_insights.dart';
import 'package:cpap_ezshare/report/html_report.dart';
import 'package:flutter_test/flutter_test.dart';

import 'edf_test_utils.dart';

/// 0.5Hz PLD 세션 생성. [irregular] 구간(분)에는 깬 것처럼 호흡을 흔든다.
List<int> _pld(DateTime start, int minutes, {List<(int, int)> irregular = const [], double leakLps = 0.1}) {
  const spr = 30; // 60초 레코드 × 0.5Hz
  final n = minutes * spr;
  final rnd = math.Random(42);
  // 깨어 있을 때는 분마다 호흡 수준이 바뀌고 분 안에서도 흔들린다.
  final level = List.generate(minutes, (_) => (rnd.nextDouble() - 0.5) * 2);
  double lv(int i) => level[i ~/ spr];
  bool irr(int i) {
    final m = i ~/ spr;
    return irregular.any((r) => m >= r.$1 && m < r.$2);
  }

  return buildEdf(
    start: start,
    recordDuration: 60,
    numRecords: minutes,
    signals: [
      TestSignal('MaskPress.2s', 'cmH2O', -5, 30, spr, List.generate(n, (i) => 8.5 + (i % 300) / 300)),
      TestSignal('Press.2s', 'cmH2O', -5, 30, spr, List.generate(n, (i) => 8 + (i % 600) / 200)),
      TestSignal('Leak.2s', 'L/s', 0, 2, spr, List.filled(n, leakLps)),
      TestSignal('RespRate.2s', 'bpm', 0, 60, spr,
          List.generate(n, (i) => irr(i) ? 17 + lv(i) * 6 + (rnd.nextDouble() - 0.5) * 18 : 14.5 + (i % 7) * 0.1)),
      TestSignal('TidVol.2s', 'L', 0, 4, spr,
          List.generate(n, (i) => irr(i) ? 0.55 + lv(i) * 0.2 + (rnd.nextDouble() - 0.5) * 0.9 : 0.45)),
      TestSignal('MinVent.2s', 'L/min', 0, 30, spr,
          List.generate(n, (i) => irr(i) ? 8 + lv(i) * 4 + (rnd.nextDouble() - 0.5) * 6 : 6.5)),
      TestSignal('FlowLim.2s', '', 0, 1, spr, List.filled(n, 0.05)),
      TestSignal('Snore.2s', '', 0, 5, spr, List.filled(n, 0.0)),
    ],
  );
}

void main() {
  final s1 = DateTime(2026, 4, 28, 23, 0);
  final s2 = DateTime(2026, 4, 29, 2, 20); // 마스크를 20분 벗었다가 다시 착용

  final files = {
    // 잠들기 전 12분 불규칙 + 01:00 경 5분 깸 + 01:40 경 1분 짧은 각성
    '20260428_230000_PLD.edf': _pld(s1, 180, irregular: [(0, 12), (120, 125), (160, 161)]),
    '20260429_022000_PLD.edf': _pld(s2, 270, irregular: [(0, 5)]),
    '20260428_230000_EVE.edf': buildEdf(
      start: s1,
      recordDuration: 0,
      numRecords: 1,
      signals: [],
      annotationBytes: 600,
      annotationTals: [
        timekeeping(0) +
            tal(1, 'Recording starts') +
            tal(1800, 'Obstructive Apnea', duration: 14) +
            tal(1900, 'Obstructive Apnea', duration: 22) +
            tal(2000, 'Hypopnea', duration: 18) +
            tal(2100, 'Hypopnea', duration: 12) +
            tal(5400, 'Central Apnea', duration: 11) +
            tal(7000, 'Hypopnea', duration: 25)
      ],
    ),
    '20260429_022000_EVE.edf': buildEdf(
      start: s2,
      recordDuration: 0,
      numRecords: 1,
      signals: [],
      annotationBytes: 400,
      annotationTals: [
        timekeeping(0) +
            tal(1, 'Recording starts') +
            tal(9000, 'Obstructive Apnea', duration: 31) +
            tal(12000, 'Hypopnea', duration: 16)
      ],
    ),
  }.map((k, v) => MapEntry(k, v as dynamic));

  test('수면 추정: 잠든 시각, 깬 횟수, 수면 효율', () {
    final report = AirSenseAnalyzer.analyzeNight('20260428', files.cast());
    final s = SleepInsights.analyze(report);

    expect(report.sessions.length, 2);
    expect(s.maskOffCount, 1);
    expect(s.sleepEstimated, isTrue);
    // 잠들기 전 12분 불규칙 → 잠들기까지 약 12분
    expect(s.sleepLatency!.inMinutes, inInclusiveRange(10, 14));
    // 마스크 벗음 1회 + 01:00 경 5분 깸 1회
    expect(s.awakenings, 2);
    expect(s.briefArousals, 1);
    expect(s.efficiency, inInclusiveRange(0.8, 0.95));
    expect(s.ahi, closeTo(8 / (450 / 60), 0.01));
    expect(s.eventStats[EventType.obstructiveApnea]!.count, 3);
    expect(s.clusters, 1); // 30~35분 사이 4개 연속
    // AHI ≈ 1.1, 기기 설정(STR) 없음 → 추정 최대값에 닿았다는 이유로 깎이면 안 된다
    expect(s.verdict!.level, Level.good);
    expect(s.settings!.fromDevice, isFalse);
    expect(s.score, inInclusiveRange(40, 100));
  });

  test('HTML 보고서 생성', () {
    final report = AirSenseAnalyzer.analyzeNight('20260428', files.cast());
    final s = SleepInsights.analyze(report);
    final html = HtmlReport.build(s);
    expect(html, startsWith('<!DOCTYPE html>'));
    for (final text in ['종합 소견', '수면 흐름', '호흡 이벤트', '압력 분석', '마스크 누출', '호흡 패턴', '용어 설명', '<svg']) {
      expect(html, contains(text));
    }
    expect(html, isNot(contains('NaN')));
    expect(html, isNot(contains('Infinity')));
    final out = Platform.environment['REPORT_OUT'];
    if (out != null) File(out).writeAsStringSync(html);
    // mock 서버용 SD 카드 폴더 생성 (EDF_OUT=.../Data)
    final edfOut = Platform.environment['EDF_OUT'];
    if (edfOut != null) {
      final dir = Directory('$edfOut/DATALOG/20260428')..createSync(recursive: true);
      files.forEach((name, bytes) => File('${dir.path}/$name').writeAsBytesSync(bytes as List<int>));
    }
  });

  test('기록 없는 날도 보고서가 만들어진다', () {
    final report = AirSenseAnalyzer.analyzeNight('20260101', {});
    final html = HtmlReport.build(SleepInsights.analyze(report));
    expect(html, contains('착용 기록이 없습니다'));
  });
}
