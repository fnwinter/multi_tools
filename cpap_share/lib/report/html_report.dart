import 'dart:convert';
import 'dart:math' as math;

import '../analysis/models.dart';
import '../analysis/sleep_insights.dart';

/// [SleepInsights] 를 하나의 독립 HTML 문서로 만든다 (외부 리소스 없음, 오프라인 표시 가능).
class HtmlReport {
  static final _esc = const HtmlEscape();
  static String e(String s) => _esc.convert(s);

  static String f(double? v, [int d = 1]) => v == null || !v.isFinite ? '-' : v.toStringAsFixed(d);

  static const _weekdays = ['월', '화', '수', '목', '금', '토', '일'];

  static String _date(DateTime d) =>
      '${d.year}.${d.month.toString().padLeft(2, '0')}.${d.day.toString().padLeft(2, '0')} (${_weekdays[d.weekday - 1]})';

  static String _clock(DateTime t) => SleepInsights.clock(t);

  static const _eventColors = {
    EventType.obstructiveApnea: '#7b4fd6',
    EventType.centralApnea: '#2f80ed',
    EventType.hypopnea: '#e0a100',
    EventType.apnea: '#8e8e93',
    EventType.rera: '#27ae60',
    EventType.csr: '#00a3a3',
    EventType.other: '#b0b0b0',
  };

  static String _levelClass(Level l) => switch (l) {
        Level.good => 'good',
        Level.info => 'info',
        Level.warn => 'warn',
        Level.bad => 'bad',
      };

  static String _levelText(Level l) => switch (l) {
        Level.good => '좋음',
        Level.info => '참고',
        Level.warn => '주의',
        Level.bad => '경고',
      };

  static String build(SleepInsights s) {
    final r = s.report;
    final b = StringBuffer();
    b.write('''<!DOCTYPE html>
<html lang="ko"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>양압기 수면 분석 ${e(r.folder)}</title>
<style>$_css</style></head><body><main>
<header>
  <div class="eyebrow">양압기 수면 분석 보고서</div>
  <h1>${_date(r.date)} 밤</h1>
  <div class="muted">${s.settings != null ? '${e(s.settings!.modeLabel)} · ' : ''}세션 ${r.sessions.length}개 · 폴더 ${e(r.folder)}</div>
</header>
''');

    if (r.sessions.isEmpty) {
      b.write('<section class="card"><p>이 날짜에는 마스크 착용 기록이 없습니다.</p></section>');
      b.write(_footer());
      return b.toString();
    }

    _overview(b, s);
    _summary(b, s);
    _sleepSection(b, s);
    _eventSection(b, s);
    _pressureSection(b, s);
    _leakSection(b, s);
    _breathSection(b, s);
    if (s.spo2 != null) _spo2Section(b, s);
    if (s.history != null) _historySection(b, s);
    _glossary(b);
    b.write(_footer());
    // 좁은 화면에서 표가 넘치면 가로 스크롤
    return b.toString().replaceAll('<table', '<div class="tw"><table').replaceAll('</table>', '</table></div>');
  }

  // ---------------------------------------------------------------------------

  static void _overview(StringBuffer b, SleepInsights s) {
    final scoreColor = s.score >= 85
        ? 'var(--good)'
        : s.score >= 70
            ? 'var(--info)'
            : s.score >= 50
                ? 'var(--warn)'
                : 'var(--bad)';
    const r = 52.0;
    final circ = 2 * math.pi * r;
    final dash = circ * s.score / 100;
    final ahi = s.ahi;
    final ahiCls = ahi == null ? '' : ahi < 5 ? 'good' : ahi < 15 ? 'warn' : 'bad';
    final leak95 = s.leak?.p95;
    final usageH = s.usage.inSeconds / 3600;

    b.write('''
<section class="card overview">
  <div class="score">
    <svg viewBox="0 0 120 120" width="132" height="132" role="img" aria-label="치료 점수 ${s.score}점">
      <circle cx="60" cy="60" r="$r" fill="none" stroke="var(--track)" stroke-width="12"/>
      <circle cx="60" cy="60" r="$r" fill="none" stroke="$scoreColor" stroke-width="12" stroke-linecap="round"
        stroke-dasharray="${dash.toStringAsFixed(1)} ${circ.toStringAsFixed(1)}" transform="rotate(-90 60 60)"/>
      <text x="60" y="62" text-anchor="middle" class="score-num">${s.score}</text>
      <text x="60" y="82" text-anchor="middle" class="score-sub">/ 100</text>
    </svg>
    <div><div class="score-label" style="color:$scoreColor">${e(s.scoreLabel)}</div>
    <div class="muted small">오늘 밤 치료 점수<br>사용시간 40 · AHI 30 · 누출 15 · 수면 연속성 15</div></div>
  </div>
  <div class="tiles">
    ${_tile('사용 시간', SleepInsights.hm(s.usage), usageH >= 7 ? 'good' : usageH >= 4 ? '' : 'bad', '권장 7시간 이상')}
    ${_tile('AHI', f(ahi), ahiCls, ahi == null ? '' : _ahiSeverity(ahi))}
    ${_tile('깬 횟수', s.sleepEstimated ? '${s.awakenings}회' : '${s.maskOffCount}회', '', s.sleepEstimated ? '짧은 각성 ${s.briefArousals}회' : '마스크 벗은 횟수')}
    ${_tile('수면 효율', s.efficiency == null ? '-' : '${(s.efficiency! * 100).round()}%', (s.efficiency ?? 1) >= 0.85 ? 'good' : 'warn', '추정 수면 ${SleepInsights.hm(s.estSleep)}')}
    ${_tile('압력 95%', '${f(s.pressure?.p95)}<small> cmH₂O</small>', '', '중앙값 ${f(s.pressure?.median)}')}
    ${_tile('누출 95%', '${f(leak95)}<small> L/min</small>', leak95 == null ? '' : leak95 <= kLargeLeak ? 'good' : 'bad', '기준 24 미만')}
  </div>
</section>''');
  }

  static String _ahiSeverity(double a) => a < 5
      ? '치료 목표 달성'
      : a < 15
          ? '경도'
          : a < 30
              ? '중등도'
              : '중증';

  static String _tile(String label, String value, String cls, String sub) => '''
<div class="tile $cls"><div class="tile-label">${e(label)}</div><div class="tile-value">$value</div><div class="tile-sub">${e(sub)}</div></div>''';

  static void _summary(StringBuffer b, SleepInsights s) {
    b.write('<section class="card"><h2>종합 소견</h2>');
    for (final p in s.narrative) {
      b.write('<p>${e(p)}</p>');
    }
    b.write('<ul class="findings">');
    for (final fd in s.findings) {
      b.write('<li class="${_levelClass(fd.level)}"><span class="badge">${_levelText(fd.level)}</span>'
          '<div><strong>${e(fd.title)}</strong><p>${e(fd.detail)}</p></div></li>');
    }
    b.write('</ul></section>');
  }

  // ---------------------------------------------------------------------------
  // 수면 흐름

  static void _sleepSection(StringBuffer b, SleepInsights s) {
    final r = s.report;
    b.write('<section class="card"><h2>수면 흐름</h2>');
    b.write('<p class="muted small">뇌파 없이 마스크 착용 기록과 호흡 패턴(호흡수·환기량·일회호흡량의 불규칙성)으로 '
        '깬 시간을 추정했습니다. 수면다원검사의 수면 단계와는 다를 수 있습니다.</p>');
    b.write(_timeline(s));
    b.write('<div class="legend">'
        '<span><i style="background:var(--sleep)"></i>잠(추정)</span>'
        '<span><i style="background:var(--wake)"></i>깸</span>'
        '<span><i style="background:var(--brief)"></i>짧은 각성</span>'
        '<span><i style="background:var(--off)"></i>마스크 벗음</span>');
    for (final t in [EventType.obstructiveApnea, EventType.centralApnea, EventType.hypopnea, EventType.apnea]) {
      if (s.eventStats[t]!.count > 0) {
        b.write('<span><i style="background:${_eventColors[t]}"></i>${e(t.label)}</span>');
      }
    }
    b.write('</div>');

    b.write('<div class="kv">');
    b.write(_kv('잠자리에 든 시간', _clock(s.inBed!)));
    b.write(_kv('마지막으로 마스크 벗은 시간', _clock(s.outOfBed!)));
    if (s.sleepOnset != null) b.write(_kv('잠든 시각 (추정)', _clock(s.sleepOnset!)));
    if (s.sleepLatency != null) b.write(_kv('잠들기까지 (추정)', '${s.sleepLatency!.inMinutes}분'));
    b.write(_kv('잠자리에 있던 시간', SleepInsights.hm(s.timeInBed)));
    b.write(_kv('마스크 사용 시간', SleepInsights.hm(s.usage)));
    if (s.sleepEstimated) {
      b.write(_kv('실제 잔 시간 (추정)', SleepInsights.hm(s.estSleep)));
      b.write(_kv('깬 시간 합계 (추정)', SleepInsights.hm(s.estWake)));
      b.write(_kv('밤중 깬 횟수 (추정)', '${s.awakenings}회'));
      b.write(_kv('짧은 각성 (추정)', '${s.briefArousals}회'));
    }
    b.write(_kv('마스크 벗은 횟수', '${s.maskOffCount}회'));
    final rera = s.eventStats[EventType.rera]!.count;
    if (rera > 0) b.write(_kv('호흡노력 각성(RERA, 기기 기록)', '$rera회'));
    b.write('</div>');

    // 세션
    b.write('<h3>마스크 착용 세션</h3><table><thead><tr><th>#</th><th>시작</th><th>종료</th><th>시간</th></tr></thead><tbody>');
    for (var i = 0; i < r.sessions.length; i++) {
      final ses = r.sessions[i];
      b.write('<tr><td>${i + 1}</td><td>${_clock(ses.start)}</td><td>${_clock(ses.end)}</td>'
          '<td>${SleepInsights.hm(ses.duration)}</td></tr>');
    }
    b.write('</tbody></table>');

    final wakes = s.episodes.where((x) => x.kind != WakeKind.brief).toList();
    if (wakes.isNotEmpty) {
      b.write('<h3>깬 구간</h3><table><thead><tr><th>시각</th><th>길이</th><th>종류</th></tr></thead><tbody>');
      for (final w in wakes) {
        b.write('<tr><td>${_clock(w.start)}–${_clock(w.end)}</td><td>${SleepInsights.hm(w.duration)}</td>'
            '<td>${e(w.kind.label)}</td></tr>');
      }
      b.write('</tbody></table>');
    }
    b.write('</section>');
  }

  static String _kv(String k, String v) => '<div><span>${e(k)}</span><b>${e(v)}</b></div>';

  // 휴대폰 폭에서 글자가 읽히도록 좁은 좌표계를 쓴다.
  static const _w = 560.0;
  static const _padL = 52.0, _padR = 10.0;

  static double _x(SleepInsights s, DateTime t) {
    final total = s.timeInBed.inSeconds.toDouble();
    final off = t.difference(s.inBed!).inSeconds.toDouble();
    return _padL + (total <= 0 ? 0 : off / total) * (_w - _padL - _padR);
  }

  static String _hourGrid(SleepInsights s, double top, double bottom) {
    final sb = StringBuffer();
    final start = s.inBed!;
    var t = DateTime(start.year, start.month, start.day, start.hour).add(const Duration(hours: 1));
    while (t.isBefore(s.outOfBed!)) {
      final x = _x(s, t);
      sb.write('<line x1="${x.toStringAsFixed(1)}" y1="$top" x2="${x.toStringAsFixed(1)}" y2="$bottom" class="grid"/>'
          '<text x="${x.toStringAsFixed(1)}" y="${bottom + 14}" text-anchor="middle" class="axis">${t.hour.toString().padLeft(2, '0')}시</text>');
      t = t.add(const Duration(hours: 1));
    }
    return sb.toString();
  }

  static String _timeline(SleepInsights s) {
    const h = 150.0;
    final sb = StringBuffer('<svg viewBox="0 0 $_w $h" class="chart" role="img" aria-label="수면 흐름">');
    sb.write(_hourGrid(s, 6, h - 20));
    const rowSleep = 14.0, rowEvents = 74.0;
    sb.write('<text x="4" y="${rowSleep + 22}" class="axis">수면</text>');
    sb.write('<text x="4" y="${rowEvents + 22}" class="axis">이벤트</text>');
    // 배경: 마스크 벗음
    sb.write('<rect x="$_padL" y="$rowSleep" width="${_w - _padL - _padR}" height="36" rx="4" fill="var(--off)"/>');
    for (final ses in s.report.sessions) {
      final x0 = _x(s, ses.start), x1 = _x(s, ses.end);
      sb.write('<rect x="${x0.toStringAsFixed(1)}" y="$rowSleep" width="${math.max(1, x1 - x0).toStringAsFixed(1)}" height="36" fill="var(--sleep)"/>');
    }
    for (final w in s.episodes) {
      if (w.kind == WakeKind.maskOff) continue;
      final color = w.kind == WakeKind.brief ? 'var(--brief)' : 'var(--wake)';
      final x0 = _x(s, w.start), x1 = _x(s, w.end);
      sb.write('<rect x="${x0.toStringAsFixed(1)}" y="$rowSleep" width="${math.max(1.5, x1 - x0).toStringAsFixed(1)}" height="36" fill="$color"/>');
    }
    // 이벤트 눈금
    sb.write('<line x1="$_padL" y1="${rowEvents + 36}" x2="${_w - _padR}" y2="${rowEvents + 36}" class="grid"/>');
    for (final ev in s.report.events) {
      if (!ev.type.countsForAhi) continue;
      final x = _x(s, ev.time);
      final hgt = (8 + math.min(ev.duration, 60) / 60 * 28).clamp(8, 36);
      sb.write('<rect x="${(x - 1).toStringAsFixed(1)}" y="${(rowEvents + 36 - hgt).toStringAsFixed(1)}" width="2.2" height="${hgt.toStringAsFixed(1)}" fill="${_eventColors[ev.type]}">'
          '<title>${_clock(ev.time)} ${e(ev.type.label)} ${ev.duration.toStringAsFixed(0)}초</title></rect>');
    }
    sb.write('</svg>');
    return sb.toString();
  }

  // ---------------------------------------------------------------------------
  // 이벤트

  static void _eventSection(StringBuffer b, SleepInsights s) {
    final r = s.report;
    b.write('<section class="card"><h2>호흡 이벤트</h2>');
    b.write('<table><thead><tr><th>종류</th><th>횟수</th><th>시간당</th><th>평균 길이</th><th>최대 길이</th></tr></thead><tbody>');
    for (final t in [EventType.obstructiveApnea, EventType.centralApnea, EventType.hypopnea, EventType.apnea, EventType.rera]) {
      final st = s.eventStats[t]!;
      b.write('<tr><td><i class="dot" style="background:${_eventColors[t]}"></i>${e(t.label)}</td><td>${st.count}</td>'
          '<td>${f(st.index)}</td><td>${st.count == 0 ? '-' : '${st.meanSec.toStringAsFixed(0)}초'}</td>'
          '<td>${st.count == 0 ? '-' : '${st.maxSec.toStringAsFixed(0)}초'}</td></tr>');
    }
    final ahiN = r.events.where((x) => x.type.countsForAhi).length;
    b.write('<tr class="total"><td>AHI 합계</td><td>$ahiN</td><td>${f(s.ahi)}</td><td></td><td></td></tr>');
    b.write('</tbody></table>');

    b.write('<div class="kv">');
    if (s.ahiFirstHalf != null) b.write(_kv('전반부 AHI', f(s.ahiFirstHalf)));
    if (s.ahiSecondHalf != null) b.write(_kv('후반부 AHI', f(s.ahiSecondHalf)));
    b.write(_kv('이벤트 군집 (3분 내 3회+)', '${s.clusters}곳'));
    if (s.longestEvent != null) {
      b.write(_kv('가장 긴 이벤트',
          '${_clock(s.longestEvent!.time)} ${s.longestEvent!.type.label} ${s.longestEvent!.duration.toStringAsFixed(0)}초'));
    }
    if (s.csrMinutes > 0) b.write(_kv('체인-스토크스 호흡', '${s.csrMinutes.toStringAsFixed(0)}분'));
    b.write('</div>');

    if (s.hours.isNotEmpty) {
      b.write('<h3>시간대별 AHI</h3>');
      b.write(_hourBars(s));
      b.write('<table class="compact"><thead><tr><th>시간</th><th>착용</th><th>이벤트</th><th>AHI</th><th>평균 압력</th><th>평균 누출</th><th>깸</th></tr></thead><tbody>');
      for (final h in s.hours) {
        if (h.maskOnMinutes == 0) continue;
        b.write('<tr><td>${h.start.hour.toString().padLeft(2, '0')}시</td><td>${h.maskOnMinutes}분</td><td>${h.ahiEvents}</td>'
            '<td>${f(h.ahi)}</td><td>${f(h.pressure)}</td><td>${f(h.leak)}</td><td>${h.wakeMinutes}분</td></tr>');
      }
      b.write('</tbody></table>');
    }

    final list = r.events.where((x) => x.type != EventType.other).toList();
    if (list.isNotEmpty) {
      b.write('<details><summary>이벤트 전체 목록 (${list.length}개)</summary><table class="compact"><thead><tr><th>시각</th><th>종류</th><th>길이</th></tr></thead><tbody>');
      for (final ev in list) {
        b.write('<tr><td>${SleepInsights.clock(ev.time)}:${ev.time.second.toString().padLeft(2, '0')}</td>'
            '<td><i class="dot" style="background:${_eventColors[ev.type]}"></i>${e(ev.type.label)}</td>'
            '<td>${ev.duration > 0 ? '${ev.duration.toStringAsFixed(0)}초' : '-'}</td></tr>');
      }
      b.write('</tbody></table></details>');
    }
    b.write('</section>');
  }

  static String _hourBars(SleepInsights s) {
    final bins = s.hours;
    const h = 170.0, top = 14.0, bottom = 146.0;
    final maxAhi = math.max(10.0, bins.map((x) => x.ahi ?? 0).fold<double>(0, math.max));
    final bw = (_w - _padL - _padR) / bins.length;
    final sb = StringBuffer('<svg viewBox="0 0 $_w $h" class="chart" role="img" aria-label="시간대별 AHI">');
    double y(double v) => bottom - v / maxAhi * (bottom - top);
    for (final ref in [5.0, 15.0, 30.0]) {
      if (ref > maxAhi) continue;
      sb.write('<line x1="$_padL" y1="${y(ref).toStringAsFixed(1)}" x2="${_w - _padR}" y2="${y(ref).toStringAsFixed(1)}" class="ref"/>'
          '<text x="${_padL - 6}" y="${(y(ref) + 4).toStringAsFixed(1)}" text-anchor="end" class="axis">${ref.toInt()}</text>');
    }
    sb.write('<line x1="$_padL" y1="$bottom" x2="${_w - _padR}" y2="$bottom" class="grid"/>');
    for (var i = 0; i < bins.length; i++) {
      final bin = bins[i];
      final x = _padL + i * bw;
      final a = bin.ahi;
      if (a != null) {
        final color = a < 5 ? 'var(--good)' : a < 15 ? 'var(--warn)' : 'var(--bad)';
        final yy = y(a);
        sb.write('<rect x="${(x + bw * 0.18).toStringAsFixed(1)}" y="${yy.toStringAsFixed(1)}" width="${(bw * 0.64).toStringAsFixed(1)}" '
            'height="${math.max(1, bottom - yy).toStringAsFixed(1)}" rx="3" fill="$color"/>'
            '<text x="${(x + bw / 2).toStringAsFixed(1)}" y="${(yy - 4).toStringAsFixed(1)}" text-anchor="middle" class="axis">${a.toStringAsFixed(1)}</text>');
      }
      sb.write('<text x="${(x + bw / 2).toStringAsFixed(1)}" y="${bottom + 16}" text-anchor="middle" class="axis">${bin.start.hour.toString().padLeft(2, '0')}시</text>');
    }
    sb.write('</svg>');
    return sb.toString();
  }

  // ---------------------------------------------------------------------------
  // 선 그래프

  static String _lineChart(
    SleepInsights s,
    String key, {
    required String color,
    String unit = '',
    double? yMin,
    double? yMax,
    List<(double, String)> refs = const [],
    bool markEvents = false,
    double height = 170,
  }) {
    final series = s.report.series[key];
    if (series == null || series.isEmpty) return '';
    final origin = s.inBed!;
    final pts = downsample(series, origin, maxPoints: 700);
    final ys = pts.where((p) => p.y.isFinite).map((p) => p.y).toList();
    if (ys.isEmpty) return '';
    var lo = yMin ?? ys.reduce(math.min);
    var hi = yMax ?? ys.reduce(math.max);
    for (final r in refs) {
      hi = math.max(hi, r.$1 * 1.05);
    }
    if (hi - lo < 1e-6) {
      hi += 1;
      lo -= 1;
    }
    final pad = (hi - lo) * 0.08;
    if (yMax == null) hi += pad;
    if (yMin == null) lo = math.max(lo - pad, lo < 0 ? lo - pad : 0);
    const top = 24.0;
    final bottom = height - 24;
    final totalH = s.timeInBed.inSeconds / 3600;
    double px(double hours) => _padL + (totalH <= 0 ? 0 : hours / totalH) * (_w - _padL - _padR);
    double py(double v) => bottom - (v - lo) / (hi - lo) * (bottom - top);

    final sb = StringBuffer('<svg viewBox="0 0 $_w $height" class="chart" role="img" aria-label="${e(series.label)}">');
    sb.write(_hourGrid(s, top, bottom));
    for (var i = 0; i <= 3; i++) {
      final v = lo + (hi - lo) * i / 3;
      sb.write('<text x="${_padL - 6}" y="${(py(v) + 4).toStringAsFixed(1)}" text-anchor="end" class="axis">${v.abs() >= 100 ? v.toStringAsFixed(0) : v.toStringAsFixed(v.abs() < 2 ? 2 : 1)}</text>');
    }
    sb.write('<line x1="$_padL" y1="$bottom" x2="${_w - _padR}" y2="$bottom" class="grid"/>');
    if (markEvents) {
      for (final ev in s.report.events.where((x) => x.type.countsForAhi)) {
        final x = px(ev.time.difference(origin).inSeconds / 3600);
        sb.write('<line x1="${x.toStringAsFixed(1)}" y1="$top" x2="${x.toStringAsFixed(1)}" y2="$bottom" stroke="${_eventColors[ev.type]}" stroke-opacity=".35" stroke-width="1.5"/>');
      }
    }
    for (final r in refs) {
      final yy = py(r.$1);
      sb.write('<line x1="$_padL" y1="${yy.toStringAsFixed(1)}" x2="${_w - _padR}" y2="${yy.toStringAsFixed(1)}" class="ref"/>'
          '<text x="${_w - _padR - 2}" y="${(yy - 4).toStringAsFixed(1)}" text-anchor="end" class="axis ref-label">${e(r.$2)}</text>');
    }
    final path = StringBuffer();
    var pen = false;
    for (final p in pts) {
      if (!p.y.isFinite) {
        pen = false;
        continue;
      }
      final yy = py(p.y.clamp(lo, hi));
      path.write('${pen ? 'L' : 'M'}${px(p.x).toStringAsFixed(1)} ${yy.toStringAsFixed(1)}');
      pen = true;
    }
    sb.write('<path d="$path" fill="none" stroke="$color" stroke-width="1.6" stroke-linejoin="round"/>');
    if (unit.isNotEmpty) sb.write('<text x="4" y="14" class="axis">${e(unit)}</text>');
    sb.write('</svg>');
    return sb.toString();
  }

  static String _statsRow(SeriesStats? st, String unit, {int d = 1}) {
    if (st == null) return '';
    return '<div class="kv">'
        '${_kv('중앙값', '${st.median.toStringAsFixed(d)} $unit')}'
        '${_kv('95%', '${st.p95.toStringAsFixed(d)} $unit')}'
        '${_kv('최대', '${st.max.toStringAsFixed(d)} $unit')}'
        '${_kv('최소', '${st.min.toStringAsFixed(d)} $unit')}'
        '</div>';
  }

  // ---------------------------------------------------------------------------

  static void _pressureSection(StringBuffer b, SleepInsights s) {
    b.write('<section class="card"><h2>압력 분석</h2>');
    final v = s.verdict;
    if (v != null) {
      b.write('<div class="verdict ${_levelClass(v.level)}"><strong>${e(v.title)}</strong><ul>');
      for (final r in v.reasons) {
        b.write('<li>${e(r)}</li>');
      }
      b.write('</ul></div>');
    }
    final st = s.settings;
    final refs = <(double, String)>[];
    if (st != null) {
      if (st.minPress != null) refs.add((st.minPress!, '최소 ${f(st.minPress)}'));
      if (st.maxPress != null) refs.add((st.maxPress!, '최대 ${f(st.maxPress)}'));
    }
    final key = s.report.series.containsKey('pressure') ? 'pressure' : 'maskPressure';
    b.write(_lineChart(s, key, color: 'var(--accent)', unit: 'cmH₂O', refs: refs, markEvents: true));
    b.write('<p class="muted small">세로 줄은 무호흡·저호흡 이벤트 위치입니다. 자동 압력 기기는 이벤트 뒤에 압력을 올립니다.</p>');
    b.write(_statsRow(s.pressure, 'cmH₂O'));
    b.write('<div class="kv">');
    if (st != null) {
      b.write(_kv('치료 모드', '${st.modeLabel}${st.fromDevice ? '' : ' (기록으로 추정)'}'));
      if (st.isAuto) {
        if (st.minPress != null) b.write(_kv('최소 압력 설정', '${f(st.minPress)} cmH₂O'));
        if (st.maxPress != null) b.write(_kv('최대 압력 설정', '${f(st.maxPress)} cmH₂O'));
      } else if (st.fixedPress != null) {
        b.write(_kv('고정 압력', '${f(st.fixedPress)} cmH₂O'));
      }
      if (st.eprLevel != null) b.write(_kv('EPR (날숨 압력 완화)', st.eprLevel == 0 ? '꺼짐' : '레벨 ${st.eprLevel!.round()}'));
      if (st.rampMinutes != null && st.rampMinutes! > 0) b.write(_kv('램프 시간', '${st.rampMinutes!.round()}분'));
    }
    if (s.pressureAtEvents != null) b.write(_kv('이벤트 발생 시 평균 압력', '${f(s.pressureAtEvents)} cmH₂O'));
    if (st != null && st.fromDevice && st.isAuto && st.maxPress != null) {
      b.write(_kv('최대 압력 부근에서 생긴 이벤트', '${(s.atMaxFraction * 100).round()}%'));
    }
    if (s.maskPressure != null) b.write(_kv('마스크 압력 95%', '${f(s.maskPressure!.p95)} cmH₂O'));
    b.write('</div></section>');
  }

  static void _leakSection(StringBuffer b, SleepInsights s) {
    if (s.leak == null) return;
    b.write('<section class="card"><h2>마스크 누출</h2>');
    b.write(_lineChart(s, 'leak', color: 'var(--leak)', unit: 'L/min', yMin: 0, refs: [(kLargeLeak, '대량 누출 24')]));
    b.write(_statsRow(s.leak, 'L/min'));
    b.write('<div class="kv">');
    b.write(_kv('대량 누출 시간 (24 L/min 초과)', '${s.largeLeakMinutes.toStringAsFixed(0)}분 (${s.largeLeakPct.toStringAsFixed(1)}%)'));
    if (s.eventsDuringLeak > 0) b.write(_kv('누출 중 기록된 이벤트', '${s.eventsDuringLeak}개'));
    b.write('</div>');
    b.write('<p class="muted small">ResMed 기기에서 누출 값은 마스크 의도적 배출량을 뺀 값입니다. 95% 값이 24 L/min 미만이면 양호합니다.</p>');
    b.write('</section>');
  }

  static void _breathSection(StringBuffer b, SleepInsights s) {
    b.write('<section class="card"><h2>호흡 패턴</h2>');
    if (s.respRate != null) {
      b.write('<h3>호흡수</h3>');
      b.write(_lineChart(s, 'respRate', color: 'var(--accent2)', unit: '회/분', height: 150));
      b.write(_statsRow(s.respRate, '회/분', d: 0));
      b.write('<p class="muted small">수면 중 성인 정상 범위는 대략 12~20회/분입니다. 갑자기 빨라지거나 들쭉날쭉한 구간은 깨어 있거나 각성한 시간일 가능성이 큽니다.</p>');
    }
    if (s.minuteVent != null) {
      b.write('<h3>분당 환기량</h3>');
      b.write(_lineChart(s, 'minuteVent', color: 'var(--accent2)', unit: 'L/min', height: 150));
      b.write(_statsRow(s.minuteVent, 'L/min'));
    }
    if (s.tidalVolume != null) {
      b.write('<h3>일회 호흡량</h3>');
      b.write(_lineChart(s, 'tidalVolume', color: 'var(--accent2)', unit: 'mL', height: 150));
      b.write(_statsRow(s.tidalVolume, 'mL', d: 0));
    }
    if (s.flowLimit != null) {
      b.write('<h3>유량 제한</h3>');
      b.write(_lineChart(s, 'flowLimit', color: 'var(--warn)', yMin: 0, height: 130));
      b.write('<div class="kv">${_kv('중앙값', f(s.flowLimit!.median, 2))}${_kv('95%', f(s.flowLimit!.p95, 2))}'
          '${_kv('0.3 이상 시간 비율', '${s.flowLimitPct.toStringAsFixed(1)}%')}</div>');
      b.write('<p class="muted small">0이면 기도가 완전히 열린 상태, 1에 가까울수록 들숨이 막혀 납작해진 상태입니다. 높은 값이 자주 보이면 압력이 약간 부족하다는 신호일 수 있습니다.</p>');
    }
    if (s.snore != null) {
      b.write('<h3>코골이</h3>');
      b.write(_lineChart(s, 'snore', color: 'var(--leak)', yMin: 0, height: 130));
      b.write('<div class="kv">${_kv('95%', f(s.snore!.p95, 2))}${_kv('감지 시간 비율', '${s.snorePct.toStringAsFixed(1)}%')}</div>');
    }
    b.write('</section>');
  }

  static void _spo2Section(StringBuffer b, SleepInsights s) {
    b.write('<section class="card"><h2>산소포화도</h2>');
    b.write(_lineChart(s, 'spo2', color: 'var(--bad)', unit: '%', yMin: 80, yMax: 100, refs: [(90, '90%')]));
    b.write('<div class="kv">');
    b.write(_kv('평균', '${f(s.spo2!.mean, 0)}%'));
    b.write(_kv('최저', '${f(s.spo2!.min, 0)}%'));
    b.write(_kv('90% 미만 시간', '${f(s.t90Minutes, 0)}분'));
    if (s.odi != null) b.write(_kv('산소 저하 지수 (ODI 3%)', '${f(s.odi)}/시간'));
    if (s.pulse != null) b.write(_kv('맥박 중앙값', '${f(s.pulse!.median, 0)} bpm'));
    b.write('</div></section>');
  }

  static void _historySection(StringBuffer b, SleepInsights s) {
    final h = s.history!;
    b.write('<section class="card"><h2>최근 ${h.periodDays}일 추세</h2>');
    b.write('<div class="kv">');
    b.write(_kv('사용한 날', '${h.usedDays}일 / ${h.periodDays}일'));
    b.write(_kv('4시간 이상 사용 (순응)', '${h.compliantDays}일 (${(h.complianceRate * 100).round()}%)'));
    b.write(_kv('평균 사용 시간', '${f(h.meanUsageHours)}시간'));
    b.write(_kv('평균 AHI', f(h.meanAhi)));
    b.write(_kv('평균 누출 95%', '${f(h.meanLeak95)} L/min'));
    b.write(_kv('평균 압력 95%', '${f(h.meanPressure95)} cmH₂O'));
    b.write('</div>');

    final usageH = s.usage.inSeconds / 3600;
    if (h.meanUsageHours != null && h.meanAhi != null && s.ahi != null) {
      final du = usageH - h.meanUsageHours!;
      final da = s.ahi! - h.meanAhi!;
      b.write('<p>오늘 밤은 평소보다 사용 시간이 ${du.abs().toStringAsFixed(1)}시간 ${du >= 0 ? '길었고' : '짧았고'}, '
          'AHI는 ${da.abs().toStringAsFixed(1)} ${da >= 0 ? '높았습니다' : '낮았습니다'}.</p>');
    }

    b.write('<h3>일별 사용 시간</h3>');
    b.write(_dailyBars(h.days, (d) => d.usageHours ?? 0, (v) => v >= 4 ? 'var(--good)' : 'var(--warn)', ref: 4, refLabel: '4시간', fmt: (v) => v.toStringAsFixed(1)));
    b.write('<h3>일별 AHI</h3>');
    b.write(_dailyBars(h.days, (d) => d.ahi ?? 0, (v) => v < 5 ? 'var(--good)' : v < 15 ? 'var(--warn)' : 'var(--bad)', ref: 5, refLabel: '5', fmt: (v) => v.toStringAsFixed(1)));
    b.write('</section>');
  }

  static String _dailyBars(List<DailyStat> days, double Function(DailyStat) val, String Function(double) color,
      {required double ref, required String refLabel, required String Function(double) fmt}) {
    if (days.isEmpty) return '';
    const h = 150.0, top = 12.0, bottom = 126.0;
    final maxV = math.max(ref * 1.6, days.map(val).fold<double>(0, math.max));
    final bw = (_w - _padL - _padR) / days.length;
    double y(double v) => bottom - v / maxV * (bottom - top);
    final sb = StringBuffer('<svg viewBox="0 0 $_w $h" class="chart" role="img">');
    sb.write('<line x1="$_padL" y1="${y(ref).toStringAsFixed(1)}" x2="${_w - _padR}" y2="${y(ref).toStringAsFixed(1)}" class="ref"/>'
        '<text x="${_padL - 6}" y="${(y(ref) + 4).toStringAsFixed(1)}" text-anchor="end" class="axis">${e(refLabel)}</text>');
    sb.write('<line x1="$_padL" y1="$bottom" x2="${_w - _padR}" y2="$bottom" class="grid"/>');
    final labelEvery = math.max(1, (days.length / 8).ceil());
    for (var i = 0; i < days.length; i++) {
      final v = val(days[i]);
      final x = _padL + i * bw;
      if (v > 0) {
        final yy = y(v);
        sb.write('<rect x="${(x + bw * 0.15).toStringAsFixed(1)}" y="${yy.toStringAsFixed(1)}" width="${(bw * 0.7).toStringAsFixed(1)}" '
            'height="${(bottom - yy).toStringAsFixed(1)}" rx="2" fill="${color(v)}"><title>${days[i].date.month}/${days[i].date.day}: ${fmt(v)}</title></rect>');
      }
      if (i % labelEvery == 0 || i == days.length - 1) {
        sb.write('<text x="${(x + bw / 2).toStringAsFixed(1)}" y="${bottom + 16}" text-anchor="middle" class="axis">${days[i].date.month}/${days[i].date.day}</text>');
      }
    }
    sb.write('</svg>');
    return sb.toString();
  }

  static void _glossary(StringBuffer b) {
    b.write('''
<section class="card"><h2>용어 설명</h2><dl>
<dt>AHI (무호흡·저호흡 지수)</dt><dd>시간당 무호흡과 저호흡 횟수. 치료 중 목표는 5 미만. 5~15 경도, 15~30 중등도, 30 이상 중증.</dd>
<dt>폐쇄성 무호흡</dt><dd>숨 쉬려는 노력은 있지만 목 안 기도가 막혀 10초 이상 공기가 흐르지 않는 상태. 압력이 부족할 때 늘어납니다.</dd>
<dt>중추성 무호흡</dt><dd>뇌에서 호흡 신호가 잠시 멈춰 숨 쉬려는 노력 자체가 없는 상태. 압력을 올려도 해결되지 않으며 많으면 의료진 상담이 필요합니다.</dd>
<dt>저호흡</dt><dd>호흡이 완전히 멈추지는 않지만 공기 흐름이 크게(대략 절반 이하로) 줄어든 상태가 10초 이상 이어진 것.</dd>
<dt>RERA (호흡노력 관련 각성)</dt><dd>무호흡·저호흡 기준에는 못 미치지만 호흡이 힘들어져 잠이 얕아지거나 깨는 것.</dd>
<dt>누출</dt><dd>마스크 틈이나 입으로 새는 공기 양. 많으면 압력 전달과 이벤트 감지가 부정확해집니다.</dd>
<dt>유량 제한</dt><dd>기도가 부분적으로 좁아져 들숨 모양이 납작해지는 정도 (0~1).</dd>
<dt>EPR</dt><dd>숨을 내쉴 때 압력을 잠시 낮춰 편하게 해 주는 기능.</dd>
<dt>추정 수면/깸</dt><dd>이 보고서의 수면 시간과 깬 횟수는 호흡 패턴으로 추정한 값이며 뇌파 기반 수면다원검사와 다를 수 있습니다.</dd>
</dl></section>''');
  }

  static String _footer() => '''
<footer>이 보고서는 양압기 기록을 바탕으로 자동 생성된 참고 자료이며 의학적 진단이나 처방을 대신하지 않습니다.
압력 변경 등 치료 조정은 반드시 담당 의료진과 상의하세요.</footer>
</main></body></html>''';

  static const _css = '''
:root{--bg:#f4f6fa;--card:#fff;--text:#1d2433;--muted:#6b7385;--line:#e3e7ef;--track:#e8ecf3;
--good:#2e9e5b;--info:#2b6cb0;--warn:#d98e04;--bad:#d03030;--accent:#2b6cb0;--accent2:#6a5acd;--leak:#c2571a;
--sleep:#3b6fd8;--wake:#e8573f;--brief:#f2a33a;--off:#d5dae4}
@media (prefers-color-scheme:dark){:root{--bg:#10131a;--card:#1a1f2b;--text:#e7eaf1;--muted:#9aa3b5;--line:#2a3142;--track:#2a3142;
--good:#4cc282;--info:#6aa5f0;--warn:#f0b43c;--bad:#f06a6a;--accent:#6aa5f0;--accent2:#a99cf5;--leak:#f08a4c;
--sleep:#4d82ea;--wake:#f06a55;--brief:#f5b350;--off:#353d50}}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--text);font:15px/1.6 -apple-system,"Noto Sans KR","Malgun Gothic",sans-serif}
main{max-width:860px;margin:0 auto;padding:16px}
header{padding:8px 4px 16px}
h1{font-size:24px;margin:2px 0 4px}
h2{font-size:18px;margin:0 0 12px}
h3{font-size:15px;margin:18px 0 8px}
.eyebrow{color:var(--accent);font-weight:600;font-size:13px}
.muted{color:var(--muted)}.small{font-size:13px}
.card{background:var(--card);border-radius:14px;padding:18px;margin:0 0 14px;box-shadow:0 1px 3px rgba(0,0,0,.06)}
.overview{display:flex;flex-wrap:wrap;gap:18px;align-items:center}
.score{display:flex;align-items:center;gap:12px}
.score-num{font-size:34px;font-weight:700;fill:var(--text)}
.score-sub{font-size:12px;fill:var(--muted)}
.score-label{font-size:20px;font-weight:700}
.tiles{flex:1;display:grid;grid-template-columns:repeat(auto-fit,minmax(118px,1fr));gap:10px;min-width:260px}
.tile{border:1px solid var(--line);border-radius:10px;padding:10px 12px}
.tile-label{font-size:12px;color:var(--muted)}
.tile-value{font-size:22px;font-weight:700}
.tile-value small{font-size:12px;font-weight:500;color:var(--muted)}
.tile-sub{font-size:12px;color:var(--muted)}
.tile.good .tile-value{color:var(--good)}.tile.warn .tile-value{color:var(--warn)}.tile.bad .tile-value{color:var(--bad)}
.findings{list-style:none;padding:0;margin:14px 0 0}
.findings li{display:flex;gap:10px;padding:10px 0;border-top:1px solid var(--line)}
.findings li p{margin:2px 0 0;color:var(--muted);font-size:14px}
.badge{flex:none;font-size:12px;font-weight:700;border-radius:6px;padding:2px 8px;height:fit-content;color:#fff}
li.good .badge{background:var(--good)}li.info .badge{background:var(--info)}li.warn .badge{background:var(--warn)}li.bad .badge{background:var(--bad)}
.verdict{border-left:5px solid var(--info);background:color-mix(in srgb,var(--info) 9%,transparent);border-radius:8px;padding:12px 14px;margin-bottom:12px}
.verdict.good{border-color:var(--good);background:color-mix(in srgb,var(--good) 10%,transparent)}
.verdict.warn{border-color:var(--warn);background:color-mix(in srgb,var(--warn) 10%,transparent)}
.verdict.bad{border-color:var(--bad);background:color-mix(in srgb,var(--bad) 10%,transparent)}
.verdict ul{margin:6px 0 0;padding-left:18px}.verdict li{margin:4px 0;font-size:14px}
.kv{display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:6px 18px;margin:10px 0}
.kv div{display:flex;justify-content:space-between;gap:8px;border-bottom:1px dashed var(--line);padding:4px 0;font-size:14px}
.kv span{color:var(--muted)}

.tw{overflow-x:auto;-webkit-overflow-scrolling:touch}
table{width:100%;border-collapse:collapse;font-size:14px;margin:8px 0}
th,td{text-align:left;padding:6px 8px;border-bottom:1px solid var(--line)}
th{color:var(--muted);font-weight:600;font-size:13px}
tr.total td{font-weight:700}
table.compact td,table.compact th{padding:4px 6px;font-size:13px}
.dot{display:inline-block;width:9px;height:9px;border-radius:50%;margin-right:6px}
.chart{width:100%;height:auto;display:block;margin:6px 0}
.chart .grid{stroke:var(--line);stroke-width:1}
.chart .ref{stroke:var(--muted);stroke-width:1;stroke-dasharray:4 4}
.chart .axis{fill:var(--muted);font-size:15px}
.legend{display:flex;flex-wrap:wrap;gap:6px 14px;font-size:12px;color:var(--muted)}
.legend i{display:inline-block;width:12px;height:12px;border-radius:3px;margin-right:5px;vertical-align:-2px}
details summary{cursor:pointer;color:var(--accent);margin-top:10px}
dt{font-weight:600;margin-top:10px}dd{margin:2px 0 0;color:var(--muted);font-size:14px}
footer{color:var(--muted);font-size:12px;text-align:center;padding:16px 8px 32px}
''';
}
