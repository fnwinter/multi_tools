import 'dart:math' as math;

import 'models.dart';

/// ResMed 기준 대량 누출 임계값 (L/min)
const kLargeLeak = 24.0;

enum Level { good, info, warn, bad }

class Finding {
  const Finding(this.level, this.title, this.detail);
  final Level level;
  final String title;
  final String detail;
}

/// 깬 구간 종류
enum WakeKind {
  /// 잠들기 전 깨어 있던 시간 (마스크 착용 직후)
  latency('잠들기 전'),

  /// 마스크를 벗은 시간 (확실한 깸)
  maskOff('마스크 벗음'),

  /// 마스크를 쓴 채 3분 이상 호흡이 불규칙 (깬 것으로 추정)
  wake('깸(추정)'),

  /// 1~2분 짧은 불규칙 호흡 (짧은 각성 추정)
  brief('짧은 각성(추정)');

  const WakeKind(this.label);
  final String label;
}

class WakeEpisode {
  const WakeEpisode(this.kind, this.start, this.end);
  final WakeKind kind;
  final DateTime start;
  final DateTime end;
  Duration get duration => end.difference(start);
}

class EventStat {
  EventStat(this.type);
  final EventType type;
  int count = 0;
  double totalSec = 0;
  double maxSec = 0;
  double? index;
  double get meanSec => count == 0 ? 0 : totalSec / count;
}

class HourBin {
  HourBin(this.start);
  final DateTime start;
  int maskOnMinutes = 0;
  int ahiEvents = 0;
  final Map<EventType, int> counts = {};
  double? pressure;
  double? leak;
  int wakeMinutes = 0;
  double? get ahi => maskOnMinutes >= 10 ? ahiEvents / (maskOnMinutes / 60) : null;
}

/// 그날의 기기 설정 (STR.edf) 또는 압력 기록에서 추정한 값.
class TherapySettings {
  const TherapySettings({
    required this.modeLabel,
    required this.isAuto,
    this.minPress,
    this.maxPress,
    this.fixedPress,
    this.eprLevel,
    this.rampMinutes,
    required this.fromDevice,
  });
  final String modeLabel;
  final bool isAuto;
  final double? minPress;
  final double? maxPress;
  final double? fixedPress;
  final double? eprLevel;
  final double? rampMinutes;

  /// true: STR.edf 의 실제 설정, false: 압력 기록으로 추정
  final bool fromDevice;
}

class PressureVerdict {
  const PressureVerdict(this.level, this.title, this.reasons);
  final Level level;
  final String title;
  final List<String> reasons;
}

class HistorySummary {
  const HistorySummary({
    required this.days,
    required this.periodDays,
    required this.usedDays,
    required this.compliantDays,
    required this.meanUsageHours,
    required this.meanAhi,
    required this.meanLeak95,
    required this.meanPressure95,
    required this.totalDaysRecorded,
  });

  /// 최근 기간의 일별 기록 (오래된 순)
  final List<DailyStat> days;
  final int periodDays;
  final int usedDays;
  final int compliantDays; // 4시간 이상
  final double? meanUsageHours;
  final double? meanAhi;
  final double? meanLeak95;
  final double? meanPressure95;
  final int totalDaysRecorded;

  double get complianceRate => periodDays == 0 ? 0 : compliantDays / periodDays;
}

class _Acc {
  double sum = 0, sq = 0, max = double.negativeInfinity;
  int n = 0;
  void add(double v) {
    sum += v;
    sq += v * v;
    n++;
    if (v > max) max = v;
  }

  double get mean => sum / n;
  double get sd => math.sqrt(math.max(0, sq / n - mean * mean));
}

/// 하룻밤 데이터를 사람이 이해할 수 있는 수면/치료 정보로 해석한다.
///
/// 수면 단계는 뇌파 없이 알 수 없으므로, 깬 시간은 마스크 착용 기록과
/// 분당 호흡수·분당환기량·일회호흡량의 불규칙성으로 **추정**한다.
class SleepInsights {
  SleepInsights._(this.report);

  final NightReport report;

  // 시간
  DateTime? inBed;
  DateTime? outOfBed;
  Duration timeInBed = Duration.zero;
  Duration usage = Duration.zero;
  final List<WakeEpisode> episodes = [];

  // 추정 수면
  bool sleepEstimated = false;
  DateTime? sleepOnset;
  Duration? sleepLatency;
  Duration estWake = Duration.zero;
  Duration estSleep = Duration.zero;
  double? efficiency;
  int awakenings = 0;
  int briefArousals = 0;
  int maskOffCount = 0;

  // 이벤트
  final Map<EventType, EventStat> eventStats = {};
  double? ahi;
  double? ahiFirstHalf;
  double? ahiSecondHalf;
  int clusters = 0;
  int largestCluster = 0;
  CpapEvent? longestEvent;
  double csrMinutes = 0;
  final List<HourBin> hours = [];

  // 압력
  SeriesStats? pressure;
  SeriesStats? maskPressure;
  TherapySettings? settings;
  double? pressureAtEvents;
  double atMaxFraction = 0;
  PressureVerdict? verdict;

  // 누출
  SeriesStats? leak;
  double largeLeakMinutes = 0;
  double get largeLeakPct =>
      usage.inSeconds > 0 ? largeLeakMinutes * 60 / usage.inSeconds * 100 : 0;
  int eventsDuringLeak = 0;

  // 호흡
  SeriesStats? respRate;
  SeriesStats? tidalVolume;
  SeriesStats? minuteVent;
  SeriesStats? flowLimit;
  double flowLimitPct = 0;
  SeriesStats? snore;
  double snorePct = 0;

  // 산소
  SeriesStats? spo2;
  SeriesStats? pulse;
  double? t90Minutes;
  double? odi;

  HistorySummary? history;
  DailyStat? todayStat;

  final List<Finding> findings = [];
  final List<String> narrative = [];
  int score = 0;

  String get scoreLabel => score >= 85
      ? '매우 좋음'
      : score >= 70
          ? '좋음'
          : score >= 50
              ? '보통'
              : '개선 필요';

  static SleepInsights analyze(NightReport report, {List<DailyStat>? daily}) {
    final s = SleepInsights._(report);
    s._timing();
    s._sleep();
    s._events();
    s._signals();
    s._spo2();
    s._history(daily);
    s._settings();
    s._pressureVerdict();
    s._hours();
    s._score();
    s._findings();
    s._narrative();
    return s;
  }

  // ---------------------------------------------------------------------------

  void _timing() {
    final sessions = report.sessions;
    if (sessions.isEmpty) return;
    inBed = report.firstStart;
    outOfBed = report.lastEnd;
    timeInBed = outOfBed!.difference(inBed!);
    usage = report.usage;
    for (var i = 1; i < sessions.length; i++) {
      final gap = sessions[i].start.difference(sessions[i - 1].end);
      if (gap.inSeconds >= 60) {
        episodes.add(WakeEpisode(WakeKind.maskOff, sessions[i - 1].end, sessions[i].start));
        maskOffCount++;
      }
    }
  }

  Map<int, _Acc> _perMinute(String key, {double? lo, double? hi}) {
    final out = <int, _Acc>{};
    final s = report.series[key];
    final origin = inBed;
    if (s == null || origin == null) return out;
    for (final seg in s.segments) {
      final off = seg.start.difference(origin).inMilliseconds / 1000.0;
      for (var i = 0; i < seg.values.length; i++) {
        final v = seg.values[i];
        if (!v.isFinite || (lo != null && v < lo) || (hi != null && v > hi)) continue;
        final m = ((off + i / seg.sampleRate) / 60).floor();
        (out[m] ??= _Acc()).add(v);
      }
    }
    return out;
  }

  DateTime _minuteTime(int m) => inBed!.add(Duration(minutes: m));

  late final Map<int, _Acc> _rr = _perMinute('respRate', lo: 1, hi: 60);
  late final Map<int, _Acc> _mv = _perMinute('minuteVent', lo: 0.1);
  late final Map<int, _Acc> _tv = _perMinute('tidalVolume', lo: 1);
  late final Map<int, _Acc> _press = _perMinute('pressure', lo: 0);
  late final Map<int, _Acc> _leak = _perMinute('leak', lo: 0);
  final Set<int> _wakeMinutes = {};

  static double _median(List<double> v) {
    if (v.isEmpty) return double.nan;
    final s = [...v]..sort();
    final mid = s.length ~/ 2;
    return s.length.isOdd ? s[mid] : (s[mid - 1] + s[mid]) / 2;
  }

  /// 분 단위로 호흡 불규칙성을 보고 깬 시간을 추정한다.
  ///
  /// 잠든 동안 호흡은 규칙적이고, 깨어 있거나 각성하면 호흡수·환기량이
  /// 주변 15분 기준값에서 크게 벗어나거나 한 분 안에서 일회호흡량이 크게 흔들린다.
  void _sleep() {
    final origin = inBed;
    if (origin == null || (_rr.isEmpty && _mv.isEmpty)) return;
    sleepEstimated = true;

    var wakeMin = 0;
    final sessions = report.sessions;
    for (var si = 0; si < sessions.length; si++) {
      final ses = sessions[si];
      final a = (ses.start.difference(origin).inSeconds / 60).floor();
      final b = (ses.end.difference(origin).inSeconds / 60).ceil();
      final mins = [for (var m = a; m < b; m++) m];
      if (mins.isEmpty) continue;

      final flagged = <int, bool>{};
      for (final m in mins) {
        final rr = _rr[m], mv = _mv[m], tv = _tv[m];
        if (rr == null && mv == null) continue;
        final win = [for (var k = m - 7; k <= m + 7; k++) k].where((k) => k >= a && k < b);
        var f = false;
        if (rr != null && rr.n >= 5) {
          final base = _median([for (final k in win) if (_rr[k] != null) _rr[k]!.mean]);
          if (base > 0 && (rr.mean - base).abs() / base > 0.30) f = true;
        }
        if (mv != null && mv.n >= 5) {
          final base = _median([for (final k in win) if (_mv[k] != null) _mv[k]!.mean]);
          if (base > 0 && (mv.mean - base).abs() / base > 0.45) f = true;
        }
        // 한 분 안에서 호흡수·일회호흡량이 크게 흔들림 (잠든 동안은 변동계수가 대개 0.2 미만)
        if (rr != null && rr.n >= 10 && rr.mean > 0 && rr.sd / rr.mean > 0.25) f = true;
        if (tv != null && tv.n >= 10 && tv.mean > 0 && tv.sd / tv.mean > 0.35) f = true;
        flagged[m] = f;
      }

      // 잠든 시점: 데이터가 있는 10분 연속 규칙 호흡이 시작되는 곳
      int? onset;
      if (b - a >= 10) {
        for (var i = 0; i < mins.length; i++) {
          var ok = 0;
          var j = i;
          while (j < mins.length && ok < 10) {
            final f = flagged[mins[j]];
            if (f == true) break;
            if (f == false) ok++;
            j++;
          }
          if (ok >= 10) {
            onset = mins[i];
            break;
          }
        }
      }
      if (onset == null) {
        // 짧거나 내내 불규칙한 세션은 깨어 있던 것으로 본다.
        episodes.add(WakeEpisode(WakeKind.latency, ses.start, ses.end));
        wakeMin += b - a;
        _wakeMinutes.addAll(mins);
        continue;
      }
      if (si == 0 || sleepOnset == null) {
        sleepOnset ??= _minuteTime(onset);
        if (si == 0) sleepLatency = _minuteTime(onset).difference(ses.start);
      }
      if (onset > a) {
        episodes.add(WakeEpisode(WakeKind.latency, ses.start, _minuteTime(onset)));
        wakeMin += onset - a;
        _wakeMinutes.addAll([for (var m = a; m < onset; m++) m]);
      }

      // 잠든 뒤 불규칙 구간 (1분 이하 틈은 이어 붙임)
      int? runStart;
      var lastFlag = -10;
      void close() {
        if (runStart == null) return;
        final rs = runStart!, re = lastFlag + 1;
        final len = re - rs;
        final touchesEnd = re >= b - 2;
        final kind = touchesEnd || len >= 3 ? WakeKind.wake : WakeKind.brief;
        episodes.add(WakeEpisode(kind, _minuteTime(rs),
            touchesEnd ? ses.end : _minuteTime(re)));
        wakeMin += touchesEnd ? b - rs : len;
        _wakeMinutes.addAll([for (var m = rs; m < (touchesEnd ? b : re); m++) m]);
        if (!touchesEnd) {
          if (kind == WakeKind.wake) {
            awakenings++;
          } else {
            briefArousals++;
          }
        }
        runStart = null;
      }

      for (final m in mins.where((m) => m >= onset!)) {
        if (flagged[m] == true) {
          if (runStart != null && m - lastFlag > 2) close();
          runStart ??= m;
          lastFlag = m;
        }
      }
      close();
    }

    awakenings += maskOffCount;
    estWake = Duration(minutes: math.min(wakeMin, usage.inMinutes));
    estSleep = usage - estWake;
    if (timeInBed.inMinutes > 0) {
      efficiency = estSleep.inSeconds / timeInBed.inSeconds;
    }
    episodes.sort((x, y) => x.start.compareTo(y.start));
  }

  void _events() {
    for (final t in EventType.values) {
      eventStats[t] = EventStat(t);
    }
    final hours = report.usageHours;
    for (final e in report.events) {
      final st = eventStats[e.type]!;
      st.count++;
      st.totalSec += e.duration;
      if (e.duration > st.maxSec) st.maxSec = e.duration;
      if (e.type.countsForAhi && (longestEvent == null || e.duration > longestEvent!.duration)) {
        longestEvent = e;
      }
      if (e.type == EventType.csr) csrMinutes += e.duration / 60;
    }
    for (final st in eventStats.values) {
      st.index = hours > 0 ? st.count / hours : null;
    }
    ahi = report.ahi;

    final ahiEvents = report.events.where((e) => e.type.countsForAhi).toList();

    // 전반/후반 비교 (후반부는 렘수면 비중이 높다)
    if (inBed != null && timeInBed.inMinutes >= 120) {
      final mid = inBed!.add(timeInBed ~/ 2);
      double maskOnBetween(DateTime a, DateTime b) {
        var sec = 0;
        for (final s in report.sessions) {
          final st = s.start.isAfter(a) ? s.start : a;
          final en = s.end.isBefore(b) ? s.end : b;
          if (en.isAfter(st)) sec += en.difference(st).inSeconds;
        }
        return sec / 3600;
      }

      final h1 = maskOnBetween(inBed!, mid), h2 = maskOnBetween(mid, outOfBed!);
      final n1 = ahiEvents.where((e) => e.time.isBefore(mid)).length;
      final n2 = ahiEvents.length - n1;
      if (h1 >= 0.5) ahiFirstHalf = n1 / h1;
      if (h2 >= 0.5) ahiSecondHalf = n2 / h2;
    }

    // 3분 이내로 이어지는 이벤트 3개 이상 = 군집
    var run = 1;
    for (var i = 1; i <= ahiEvents.length; i++) {
      if (i < ahiEvents.length &&
          ahiEvents[i].time.difference(ahiEvents[i - 1].time).inSeconds <= 180) {
        run++;
      } else {
        if (run >= 3) {
          clusters++;
          largestCluster = math.max(largestCluster, run);
        }
        run = 1;
      }
    }

    // 이벤트 시점의 압력 / 누출
    if (inBed != null && ahiEvents.isNotEmpty) {
      final ps = <double>[];
      for (final e in ahiEvents) {
        final m = (e.time.difference(inBed!).inSeconds / 60).floor();
        final p = _press[m] ?? _press[m - 1];
        if (p != null) ps.add(p.mean);
        final l = _leak[m] ?? _leak[m - 1];
        if (l != null && l.mean > kLargeLeak) eventsDuringLeak++;
      }
      if (ps.isNotEmpty) pressureAtEvents = ps.reduce((a, b) => a + b) / ps.length;
    }
  }

  static double _fractionAbove(TimeSeries? s, double threshold) {
    if (s == null) return 0;
    var n = 0, above = 0;
    for (final v in s.allValues) {
      if (!v.isFinite) continue;
      n++;
      if (v >= threshold) above++;
    }
    return n == 0 ? 0 : above / n;
  }

  static double _minutesAbove(TimeSeries? s, double threshold) {
    if (s == null) return 0;
    var sec = 0.0;
    for (final seg in s.segments) {
      for (final v in seg.values) {
        if (v.isFinite && v > threshold) sec += 1 / seg.sampleRate;
      }
    }
    return sec / 60;
  }

  void _signals() {
    pressure = report.stat('pressure');
    maskPressure = report.stat('maskPressure');
    leak = report.stat('leak');
    largeLeakMinutes = _minutesAbove(report.series['leak'], kLargeLeak);
    respRate = report.series['respRate']?.stats(validMin: 1, validMax: 60);
    tidalVolume = report.series['tidalVolume']?.stats(validMin: 1);
    minuteVent = report.series['minuteVent']?.stats(validMin: 0.1);
    flowLimit = report.stat('flowLimit');
    flowLimitPct = _fractionAbove(report.series['flowLimit'], 0.3) * 100;
    snore = report.stat('snore');
    snorePct = _fractionAbove(report.series['snore'], 0.2) * 100;
  }

  void _spo2() {
    final s = report.series['spo2'];
    if (s == null) return;
    spo2 = s.stats(validMin: 50, validMax: 100);
    pulse = report.stat('pulse');
    if (spo2 == null || spo2!.count < 600) {
      spo2 = null;
      return;
    }
    var below = 0.0, validSec = 0.0;
    var drops = 0;
    for (final seg in s.segments) {
      final dt = 1 / seg.sampleRate;
      final win = (120 * seg.sampleRate).round();
      var inDrop = false;
      for (var i = 0; i < seg.values.length; i++) {
        final v = seg.values[i];
        if (!v.isFinite || v < 50 || v > 100) continue;
        validSec += dt;
        if (v < 90) below += dt;
        var base = v;
        for (var k = math.max(0, i - win); k < i; k++) {
          final x = seg.values[k];
          if (x.isFinite && x <= 100 && x > base) base = x;
        }
        if (!inDrop && v <= base - 3) {
          drops++;
          inDrop = true;
        } else if (inDrop && v >= base - 1) {
          inDrop = false;
        }
      }
    }
    t90Minutes = below / 60;
    if (validSec > 1800) odi = drops / (validSec / 3600);
  }

  void _history(List<DailyStat>? daily) {
    if (daily == null || daily.isEmpty) return;
    final night = DateTime(report.date.year, report.date.month, report.date.day);
    for (final d in daily) {
      if (d.date.year == night.year && d.date.month == night.month && d.date.day == night.day) {
        todayStat = d;
      }
    }
    const period = 30;
    final from = night.subtract(const Duration(days: period - 1));
    final recent = daily
        .where((d) => !d.date.isBefore(from) && !d.date.isAfter(night))
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));
    if (recent.isEmpty) return;
    final used = recent.where((d) => (d.usageHours ?? 0) > 0).toList();
    double? avg(Iterable<double?> v) {
      final x = v.whereType<double>().toList();
      return x.isEmpty ? null : x.reduce((a, b) => a + b) / x.length;
    }

    // 기록이 시작된 날부터만 기간으로 센다 (사용 시작 후 30일 미만일 때)
    final firstDay = daily.map((d) => d.date).reduce((a, b) => a.isBefore(b) ? a : b);
    final start = firstDay.isAfter(from) ? firstDay : from;
    final periodDays = night.difference(start).inDays + 1;

    history = HistorySummary(
      days: recent,
      periodDays: periodDays.clamp(1, period),
      usedDays: used.length,
      compliantDays: used.where((d) => d.usageHours! >= 4).length,
      meanUsageHours: avg(used.map((d) => d.usageHours)),
      meanAhi: avg(used.map((d) => d.ahi)),
      meanLeak95: avg(used.map((d) => d.leak95)),
      meanPressure95: avg(used.map((d) => d.pressure95)),
      totalDaysRecorded: daily.length,
    );
  }

  void _settings() {
    final v = todayStat?.values ?? history?.days.lastOrNull?.values;
    if (v != null && v.containsKey('mode')) {
      final mode = v['mode']!.round();
      final label = switch (mode) {
        0 => 'CPAP (고정 압력)',
        1 => 'AutoSet (자동 압력)',
        11 => 'AutoSet for Her (자동 압력)',
        _ => '모드 $mode',
      };
      final isAuto = mode == 1 || mode == 11 || (v['setMaxPress'] != null && mode != 0);
      settings = TherapySettings(
        modeLabel: label,
        isAuto: isAuto,
        minPress: v['setMinPress'],
        maxPress: v['setMaxPress'],
        fixedPress: v['setPress'],
        eprLevel: (v['eprEnable'] ?? 1) > 0 ? v['eprLevel'] : 0,
        rampMinutes: v['rampTime'],
        fromDevice: true,
      );
      return;
    }
    final p = pressure;
    if (p == null) return;
    final auto = p.p95 - _pct('pressure', 0.05) > 1.0;
    settings = TherapySettings(
      modeLabel: auto ? '자동 압력으로 추정' : '고정 압력으로 추정',
      isAuto: auto,
      minPress: auto ? _pct('pressure', 0.02) : null,
      maxPress: auto ? p.max : null,
      fixedPress: auto ? null : p.median,
      fromDevice: false,
    );
  }

  double _pct(String key, double q) {
    final v = report.series[key]?.allValues.where((x) => x.isFinite).toList();
    if (v == null || v.isEmpty) return double.nan;
    v.sort();
    return v[((v.length - 1) * q).round()];
  }

  void _pressureVerdict() {
    final reasons = <String>[];
    final a = ahi;
    final st = settings;
    final p = pressure;
    if (a == null || p == null) {
      verdict = const PressureVerdict(Level.info, '압력 판단에 필요한 데이터가 부족합니다', []);
      return;
    }
    final oai = eventStats[EventType.obstructiveApnea]!.index ?? 0;
    final cai = eventStats[EventType.centralApnea]!.index ?? 0;
    final hi = eventStats[EventType.hypopnea]!.index ?? 0;
    final ahiCount = report.events.where((e) => e.type.countsForAhi).length;
    final caShare = ahiCount == 0 ? 0 : eventStats[EventType.centralApnea]!.count / ahiCount;
    final leakBad = (leak?.p95 ?? 0) > kLargeLeak;
    // 추정 설정의 최대값은 기록의 최대 압력이므로 '최대에 닿음' 판단은 실제 기기 설정일 때만 한다.
    final deviceMax = st != null && st.fromDevice && st.isAuto && st.maxPress != null;
    final nearMax = deviceMax && p.p95 >= st.maxPress! - 0.5;

    if (deviceMax && inBed != null) {
      var atMax = 0, n = 0;
      for (final e in report.events.where((e) => e.type.countsForAhi)) {
        final m = (e.time.difference(inBed!).inSeconds / 60).floor();
        final pr = _press[m];
        if (pr == null) continue;
        n++;
        if (pr.mean >= st.maxPress! - 0.5) atMax++;
      }
      atMaxFraction = n == 0 ? 0 : atMax / n;
    }

    if (leakBad) {
      reasons.add('누출 95% 값이 ${leak!.p95.toStringAsFixed(1)} L/min 으로 높아 기기가 압력과 이벤트를 정확히 판단하기 어렵습니다. '
          '압력보다 먼저 마스크 착용 상태를 점검하세요.');
    }

    Level level;
    String title;
    if (a < 5 && cai < 5) {
      level = Level.good;
      title = '현재 압력은 적절해 보입니다';
      reasons.add('잔여 AHI ${a.toStringAsFixed(1)} 로 치료 목표(5 미만)를 달성했습니다.');
      if (nearMax) {
        reasons.add('다만 압력 95% 값(${p.p95.toStringAsFixed(1)})이 최대 설정(${st.maxPress!.toStringAsFixed(1)})에 닿아 있어, '
            '이벤트가 늘어나는 날이 있다면 최대 압력 상향을 의료진과 상의해 볼 수 있습니다.');
        level = Level.info;
      } else if (deviceMax) {
        reasons.add('압력 95% 값(${p.p95.toStringAsFixed(1)} cmH₂O)이 최대 설정(${st.maxPress!.toStringAsFixed(1)})보다 낮아 여유가 있습니다.');
      }
    } else if (cai >= 5 || (a >= 5 && caShare > 0.5)) {
      level = Level.bad;
      title = '중추성 무호흡이 많아 의료진 상담이 필요합니다';
      reasons.add('중추성 무호흡 지수 ${cai.toStringAsFixed(1)}/시간 (이벤트의 ${(caShare * 100).round()}%). '
          '중추성 무호흡은 기도가 막혀서가 아니라 호흡 신호가 멈추는 것이라 압력을 올려도 좋아지지 않고, '
          '오히려 압력이 높으면 늘어날 수 있습니다(치료 관련 중추성 무호흡).');
      if (csrMinutes > 0) {
        reasons.add('체인-스토크스 호흡이 ${csrMinutes.toStringAsFixed(0)}분 기록되었습니다. 심장 기능 확인이 권장됩니다.');
      }
    } else if (oai + hi >= 5) {
      level = Level.warn;
      title = '압력이 다소 부족할 수 있습니다';
      reasons.add('폐쇄성 무호흡 ${oai.toStringAsFixed(1)}/시간, 저호흡 ${hi.toStringAsFixed(1)}/시간으로 기도가 막히는 이벤트가 남아 있습니다.');
      if (nearMax) {
        reasons.add('자동 압력이 최대값(${st.maxPress!.toStringAsFixed(1)} cmH₂O)까지 올라간 상태에서도 이벤트가 생겼습니다'
            '${atMaxFraction > 0 ? ' (이벤트의 ${(atMaxFraction * 100).round()}%가 최대 압력 부근)' : ''}. 최대 압력 상향을 의료진과 상의하세요.');
      } else if (st?.isAuto == true) {
        reasons.add('자동 압력에 아직 여유가 있으므로 최소 압력을 1~2 cmH₂O 올리면 초반 이벤트가 줄어드는 경우가 많습니다.');
      } else {
        reasons.add('고정 압력이라면 1~2 cmH₂O 정도 상향을 의료진과 상의해 볼 수 있습니다.');
      }
      if (leakBad) reasons.add('누출이 많은 날은 이벤트가 과대·과소 측정될 수 있으니 누출을 먼저 줄이세요.');
    } else {
      level = Level.info;
      title = '압력은 대체로 괜찮지만 이벤트가 약간 남아 있습니다';
      reasons.add('AHI ${a.toStringAsFixed(1)} 로 목표(5 미만)를 조금 넘었습니다. 하루 기록만으로 판단하기보다 며칠 추세를 함께 보세요.');
    }

    if ((flowLimit?.p95 ?? 0) >= 0.3 && a >= 3) {
      reasons.add('유량 제한(기도가 부분적으로 좁아짐)이 자주 나타납니다(95% 값 ${flowLimit!.p95.toStringAsFixed(2)}). 압력이 약간 부족하다는 신호일 수 있습니다.');
    }
    if ((maskPressure?.p95 ?? p.p95) >= 15 && (leak?.p95 ?? 0) > 20) {
      reasons.add('압력이 15 cmH₂O 이상으로 높을 때 누출이 커집니다. 입 벌림(턱끈·풀페이스 마스크) 여부를 확인해 보세요.');
    }
    verdict = PressureVerdict(level, title, reasons);
  }

  void _hours() {
    final origin = inBed;
    if (origin == null) return;
    final start = DateTime(origin.year, origin.month, origin.day, origin.hour);
    for (var t = start; t.isBefore(outOfBed!); t = t.add(const Duration(hours: 1))) {
      hours.add(HourBin(t));
    }
    HourBin? binFor(DateTime t) {
      final i = t.difference(start).inMinutes ~/ 60;
      return i >= 0 && i < hours.length ? hours[i] : null;
    }

    final pAcc = <HourBin, _Acc>{}, lAcc = <HourBin, _Acc>{};
    for (final s in report.sessions) {
      for (var t = s.start; t.isBefore(s.end); t = t.add(const Duration(minutes: 1))) {
        final b = binFor(t);
        if (b == null) continue;
        b.maskOnMinutes++;
        final m = (t.difference(origin).inSeconds / 60).floor();
        if (_wakeMinutes.contains(m)) b.wakeMinutes++;
        final p = _press[m];
        if (p != null) (pAcc[b] ??= _Acc()).add(p.mean);
        final l = _leak[m];
        if (l != null) (lAcc[b] ??= _Acc()).add(l.mean);
      }
    }
    pAcc.forEach((b, a) => b.pressure = a.mean);
    lAcc.forEach((b, a) => b.leak = a.mean);
    for (final e in report.events) {
      final b = binFor(e.time);
      if (b == null) continue;
      b.counts[e.type] = (b.counts[e.type] ?? 0) + 1;
      if (e.type.countsForAhi) b.ahiEvents++;
    }
  }

  void _score() {
    final h = usage.inSeconds / 3600;
    var sc = math.min(h / 7, 1) * 40;
    final a = ahi;
    if (a != null) {
      sc += a < 1
          ? 30
          : a < 5
              ? 30 - (a - 1) * 2.5
              : a < 15
                  ? 20 - (a - 5) * 1.2
                  : a < 30
                      ? math.max(0.5, 8 - (a - 15) * 0.5)
                      : 0;
    }
    final l = leak?.p95;
    sc += l == null
        ? 10
        : l < 12
            ? 15
            : l < kLargeLeak
                ? 15 - (l - 12) / 12 * 7
                : math.max(0, 8 - (l - kLargeLeak) / 2);
    final wakes = sleepEstimated ? awakenings : maskOffCount;
    sc += switch (wakes) { 0 || 1 => 15, 2 => 12, 3 => 9, 4 => 6, _ => 3 };
    score = sc.round().clamp(0, 100);
  }

  static String hm(Duration d) {
    final h = d.inHours, m = d.inMinutes.remainder(60);
    if (h == 0) return '$m분';
    return '$h시간 ${m.toString().padLeft(2, '0')}분';
  }

  static String clock(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  void _findings() {
    final h = usage.inSeconds / 3600;
    if (report.sessions.isEmpty) {
      findings.add(const Finding(Level.bad, '사용 기록 없음', '이 날짜에는 마스크 착용 기록이 없습니다.'));
      return;
    }

    // 사용시간
    if (h >= 7) {
      findings.add(Finding(Level.good, '충분한 사용 시간 (${hm(usage)})',
          '성인 권장 수면 시간(7시간 이상) 동안 양압기를 사용했습니다.'));
    } else if (h >= 4) {
      findings.add(Finding(Level.info, '사용 시간 ${hm(usage)}',
          '순응 기준(하루 4시간 이상)은 충족했지만, 치료 효과는 잠자는 내내 사용할 때 가장 큽니다. 새벽 시간대에 무호흡이 많아지는 경우가 흔하므로 아침까지 착용해 보세요.'));
    } else {
      findings.add(Finding(Level.bad, '사용 시간 부족 (${hm(usage)})',
          '하루 4시간 미만은 치료 효과가 크게 떨어지고 건강보험 순응 기준에도 미달합니다. 마스크 불편, 압력 불편, 입 마름 등 벗게 되는 이유를 찾아보세요.'));
    }

    // AHI
    final a = ahi;
    if (a != null) {
      final sev = a < 5
          ? '정상 범위(치료 목표 달성)'
          : a < 15
              ? '경도'
              : a < 30
                  ? '중등도'
                  : '중증';
      findings.add(Finding(
        a < 5 ? Level.good : a < 15 ? Level.warn : Level.bad,
        '무호흡·저호흡 지수(AHI) ${a.toStringAsFixed(1)} — $sev',
        '시간당 평균 ${a.toStringAsFixed(1)}번 호흡이 멈추거나(무호흡) 크게 약해졌습니다(저호흡). '
            '양압기 치료 중에는 5 미만이 목표이며, 1 미만이면 매우 잘 조절되는 상태입니다.',
      ));
    }

    // 이벤트 구성
    final oa = eventStats[EventType.obstructiveApnea]!, ca = eventStats[EventType.centralApnea]!;
    final hy = eventStats[EventType.hypopnea]!, ua = eventStats[EventType.apnea]!;
    final total = oa.count + ca.count + hy.count + ua.count;
    if (total > 0) {
      final parts = <String>[
        if (oa.count > 0) '폐쇄성 무호흡 ${oa.count}번',
        if (ca.count > 0) '중추성 무호흡 ${ca.count}번',
        if (hy.count > 0) '저호흡 ${hy.count}번',
        if (ua.count > 0) '미분류 무호흡 ${ua.count}번',
      ];
      final dominant = [oa, ca, hy, ua].reduce((x, y) => x.count >= y.count ? x : y);
      final le = longestEvent;
      findings.add(Finding(Level.info, '호흡 이벤트 총 $total번',
          '${parts.join(', ')}. 가장 많은 유형은 ${dominant.type.label}입니다.'
              '${le != null ? ' 가장 긴 이벤트는 ${clock(le.time)}의 ${le.type.label} ${le.duration.toStringAsFixed(0)}초였습니다.' : ''}'
              '${le != null && le.duration >= 60 ? ' 1분 이상 지속된 이벤트는 주의가 필요합니다.' : ''}'));
    }
    if (clusters > 0) {
      findings.add(Finding(Level.warn, '이벤트 군집 $clusters곳',
          '3분 안에 연달아 3번 이상 이벤트가 생긴 구간이 $clusters곳(최대 $largestCluster번 연속) 있습니다. '
              '똑바로 누운 자세, 렘수면, 또는 누출 순간에 생기는 경우가 많습니다.'));
    }
    if (ahiFirstHalf != null && ahiSecondHalf != null && ahiSecondHalf! >= 3 && ahiSecondHalf! > ahiFirstHalf! * 2) {
      findings.add(Finding(Level.info, '새벽 시간대에 이벤트 집중',
          '후반부 AHI ${ahiSecondHalf!.toStringAsFixed(1)} 로 전반부(${ahiFirstHalf!.toStringAsFixed(1)})보다 높습니다. '
              '새벽에는 렘수면이 많아 근육이 이완되면서 기도가 더 잘 막힙니다.'));
    }

    // 수면 연속성
    if (sleepEstimated) {
      final lat = sleepLatency;
      if (lat != null) {
        final lm = lat.inMinutes;
        findings.add(Finding(lm <= 30 ? Level.good : Level.warn, '잠들기까지 약 $lm분 (추정)',
            lm <= 30
                ? '마스크를 쓰고 비교적 빨리 잠든 것으로 보입니다 (정상 30분 이내).'
                : '잠들기까지 30분 넘게 걸린 것으로 보입니다. 압력 램프(Ramp) 설정이나 마스크 적응이 도움이 될 수 있습니다.'));
      }
      findings.add(Finding(
        awakenings <= 2 ? Level.good : awakenings <= 5 ? Level.info : Level.warn,
        '밤중에 깬 횟수 약 $awakenings번 (추정)',
        '마스크를 벗은 $maskOffCount번과, 마스크를 쓴 채 3분 이상 호흡이 불규칙했던 ${awakenings - maskOffCount}번을 합친 값입니다. '
            '이 밖에 1~2분 짧은 각성으로 보이는 구간이 $briefArousals번 있었습니다. 깬 시간은 총 약 ${hm(estWake)} 입니다.',
      ));
      final ef = efficiency;
      if (ef != null) {
        final pct = (ef * 100).round();
        findings.add(Finding(pct >= 85 ? Level.good : pct >= 75 ? Level.info : Level.warn,
            '수면 효율 약 $pct% (추정)',
            '잠자리에 있던 ${hm(timeInBed)} 중 실제로 잔 것으로 보이는 시간은 ${hm(estSleep)} 입니다. 85% 이상이면 양호합니다.'));
      }
    } else if (maskOffCount > 0) {
      findings.add(Finding(Level.info, '마스크를 $maskOffCount번 벗음',
          '밤중에 마스크를 벗었다 다시 쓴 기록이 있습니다. 화장실 등으로 깬 횟수로 볼 수 있습니다.'));
    }

    // 누출
    final l = leak;
    if (l != null) {
      if (l.p95 <= kLargeLeak && largeLeakMinutes < 5) {
        findings.add(Finding(Level.good, '마스크 밀착 양호 (누출 95% ${l.p95.toStringAsFixed(1)} L/min)',
            '누출이 기준(24 L/min) 아래로 잘 유지되었습니다.'));
      } else {
        findings.add(Finding(largeLeakPct > 10 ? Level.bad : Level.warn,
            '누출 많음 (95% ${l.p95.toStringAsFixed(1)} L/min, 대량 누출 ${largeLeakMinutes.toStringAsFixed(0)}분)',
            '사용 시간의 ${largeLeakPct.toStringAsFixed(0)}% 동안 대량 누출이 있었습니다. 마스크 크기·착용 위치·쿠션 마모를 확인하고, '
                '입으로 새는 경우 턱끈이나 풀페이스 마스크를 고려하세요.'
                '${eventsDuringLeak > 0 ? ' 이벤트 $eventsDuringLeak번은 누출 중에 기록되어 정확도가 낮을 수 있습니다.' : ''}'));
      }
    }

    // 호흡
    final rr = respRate;
    if (rr != null) {
      final ok = rr.median >= 10 && rr.median <= 22;
      findings.add(Finding(ok ? Level.good : Level.warn, '호흡수 중앙값 ${rr.median.toStringAsFixed(0)}회/분',
          ok ? '수면 중 정상 범위(12~20회/분 내외)입니다.' : '수면 중 일반적인 범위(10~22회/분)를 벗어났습니다. 계속 반복되면 의료진과 상의하세요.'));
    }
    if (snore != null && snorePct >= 10) {
      findings.add(Finding(Level.warn, '코골이 감지 (${snorePct.toStringAsFixed(0)}%)',
          '양압기 사용 중에도 코골이가 감지되었습니다. 압력이 약간 부족하거나 입 누출이 있을 때 흔합니다.'));
    }
    if (csrMinutes > 0) {
      findings.add(Finding(Level.warn, '체인-스토크스 호흡 ${csrMinutes.toStringAsFixed(0)}분',
          '호흡이 점점 커졌다 작아지기를 반복하는 패턴입니다. 심부전 등과 관련될 수 있어 의료진에게 알리는 것이 좋습니다.'));
    }

    // 산소
    if (spo2 != null) {
      final t90 = t90Minutes ?? 0;
      final bad = spo2!.min < 88 || t90 > 5;
      findings.add(Finding(bad ? Level.warn : Level.good,
          '산소포화도 평균 ${spo2!.mean.toStringAsFixed(0)}%, 최저 ${spo2!.min.toStringAsFixed(0)}%',
          '90% 미만 시간 ${t90.toStringAsFixed(0)}분'
              '${odi != null ? ', 산소 저하 지수(ODI) ${odi!.toStringAsFixed(1)}/시간' : ''}. '
              '${bad ? '산소가 떨어지는 구간이 있어 의료진 확인이 권장됩니다.' : '산소가 안정적으로 유지되었습니다.'}'));
    }

    // 추세
    final hs = history;
    if (hs != null && hs.usedDays > 0) {
      final rate = (hs.complianceRate * 100).round();
      findings.add(Finding(rate >= 70 ? Level.good : Level.warn,
          '최근 ${hs.periodDays}일 순응률 $rate%',
          '${hs.periodDays}일 중 ${hs.compliantDays}일 4시간 이상 사용 (평균 ${hs.meanUsageHours?.toStringAsFixed(1) ?? '-'}시간, 평균 AHI ${hs.meanAhi?.toStringAsFixed(1) ?? '-'}). '
              '건강보험 기준은 첫 90일 중 연속 30일 동안 70% 이상(21일 이상)입니다.'));
    }
  }

  void _narrative() {
    if (report.sessions.isEmpty || inBed == null) return;
    final a = ahi;
    final sb = StringBuffer()
      ..write('${clock(inBed!)}에 마스크를 착용해 ${clock(outOfBed!)}에 마지막으로 벗었습니다. ')
      ..write('잠자리에 있던 시간은 ${hm(timeInBed)}, 실제 양압기 사용 시간은 ${hm(usage)} 입니다.');
    if (maskOffCount > 0) {
      final times = episodes.where((e) => e.kind == WakeKind.maskOff).map((e) => clock(e.start)).join(', ');
      sb.write(' 밤사이 마스크를 $maskOffCount번 벗었습니다($times 무렵).');
    }
    narrative.add(sb.toString());

    if (sleepEstimated) {
      final s2 = StringBuffer();
      if (sleepOnset != null) {
        s2.write('호흡 패턴으로 보면 ${clock(sleepOnset!)} 무렵 잠든 것으로 보이며');
        if (sleepLatency != null) s2.write('(잠들기까지 약 ${sleepLatency!.inMinutes}분)');
        s2.write(', ');
      }
      s2.write('밤중에 약 $awakenings번 깼고 깬 시간은 모두 합쳐 약 ${hm(estWake)}입니다. ');
      s2.write('실제로 잔 시간은 약 ${hm(estSleep)}');
      if (efficiency != null) s2.write(', 수면 효율은 약 ${(efficiency! * 100).round()}%');
      s2.write('로 추정됩니다.');
      narrative.add(s2.toString());
    }

    if (a != null) {
      final oa = eventStats[EventType.obstructiveApnea]!.count;
      final ca = eventStats[EventType.centralApnea]!.count;
      final hy = eventStats[EventType.hypopnea]!.count;
      final ua = eventStats[EventType.apnea]!.count;
      final total = oa + ca + hy + ua;
      final s3 = StringBuffer('수면 중 호흡이 멈추거나 약해진 이벤트는 모두 $total번(AHI ${a.toStringAsFixed(1)})으로 ');
      s3.write(a < 1
          ? '매우 잘 조절되었습니다.'
          : a < 5
              ? '치료 목표인 5 미만을 달성했습니다.'
              : a < 15
                  ? '치료 목표(5 미만)를 넘어 경도 수준의 이벤트가 남아 있습니다.'
                  : '치료 중임에도 이벤트가 많이 남아 있어 점검이 필요합니다.');
      if (total > 0) {
        s3.write(' 그중 무호흡이 ${oa + ca + ua}번(폐쇄성 $oa, 중추성 $ca${ua > 0 ? ', 미분류 $ua' : ''}), 저호흡이 $hy번이었습니다.');
      }
      narrative.add(s3.toString());
    }

    final v = verdict;
    final p = pressure;
    if (v != null && p != null) {
      final st = settings;
      final range = st == null
          ? ''
          : st.isAuto && st.minPress != null && st.maxPress != null
              ? ' (설정 ${st.minPress!.toStringAsFixed(1)}~${st.maxPress!.toStringAsFixed(1)} cmH₂O${st.fromDevice ? '' : ', 추정'})'
              : st.fixedPress != null
                  ? ' (고정 ${st.fixedPress!.toStringAsFixed(1)} cmH₂O)'
                  : '';
      narrative.add('치료 압력은 중앙값 ${p.median.toStringAsFixed(1)}, 95% ${p.p95.toStringAsFixed(1)}, '
          '최대 ${p.max.toStringAsFixed(1)} cmH₂O$range 였습니다. ${v.title}.');
    }

    final l = leak;
    if (l != null) {
      narrative.add(l.p95 <= kLargeLeak
          ? '마스크 누출은 95% 값 ${l.p95.toStringAsFixed(1)} L/min 으로 양호했습니다.'
          : '마스크 누출이 95% 값 ${l.p95.toStringAsFixed(1)} L/min 으로 기준(24)을 넘었고, 대량 누출이 ${largeLeakMinutes.toStringAsFixed(0)}분 있었습니다.');
    }
  }
}
