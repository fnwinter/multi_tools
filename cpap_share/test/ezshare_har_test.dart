import 'dart:convert';
import 'dart:io';

import 'package:cpap_ezshare/services/ezshare_client.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// data/*.har 는 실제 ezShare 카드에서 캡처한 응답이다.
String _listingFromHar(String file) {
  final har = jsonDecode(File(file).readAsStringSync()) as Map<String, dynamic>;
  final entries = (har['log'] as Map<String, dynamic>)['entries'] as List;
  for (final e in entries.cast<Map<String, dynamic>>()) {
    final url = (e['request'] as Map<String, dynamic>)['url'] as String;
    if (url.contains('/dir?dir=')) {
      return ((e['response'] as Map<String, dynamic>)['content'] as Map<String, dynamic>)['text'] as String;
    }
  }
  throw StateError('목록 응답 없음: $file');
}

void main() {
  const base = 'http://ezshare.card';

  test('ezshare.card.har: 날짜 폴더 파일 목록 파싱', () {
    final html = _listingFromHar('data/ezshare.card.har');
    final entries = EzShareClient.parseListing(html, r'DATALOG\20260428', base);

    // '.' / '..' 는 제외되고 파일만 남는다
    expect(entries.every((e) => !e.isDir), isTrue);
    expect(entries.length, greaterThan(30));

    final csl = entries.firstWhere((e) => e.name == '20260428_230029_CSL.edf');
    expect(csl.path, r'DATALOG\20260428\20260428_230029_CSL.edf');
    // 다운로드는 8.3 짧은 이름 + 192.168.4.1 절대 주소를 그대로 사용해야 한다
    expect(csl.url.toString(), 'http://192.168.4.1/download?file=DATALOG%5C20260428%5C202604~1.EDF');
    expect(csl.sizeKb, 1);

    final brp = entries.firstWhere((e) => e.name == '20260429_002231_BRP.edf');
    expect(brp.sizeKb, 13);
    expect(brp.url!.queryParameters['file'], r'DATALOG\20260428\205C0B~1.EDF');
  });

  test('ezshare.card2.har: 큰 파일 크기와 전체 개수', () {
    final html = _listingFromHar('data/ezshare.card2.har');
    final entries = EzShareClient.parseListing(html, r'DATALOG\20260429', base);
    expect(entries.length, 10); // "Total Entries: 12" 는 '.' 과 '..' 을 포함한 값
    final sizes = {for (final e in entries) e.name: e.sizeKb};
    expect(sizes['20260430_045023_BRP.edf'], 898);
    expect(sizes['20260430_045023_PLD.edf'], 84);
    expect(sizes['20260430_045023_SAD.edf'], 38);
  });

  test('DATALOG 루트 목록: 날짜 폴더(DIR) 파싱', () {
    // HAR 의 링크 형식(Referer: dir?dir=A:%5CDATALOG)과 같은 형태
    const html = '''
<pre>
   2026-10-10   22:23:22         &lt;DIR&gt;   <a href="dir?dir=A:%5CDATALOG"> .</a>
   2026-10-10   22:23:22         &lt;DIR&gt;   <a href="dir?dir=A:"> ..</a>
   2026-10-10   22:23:22         &lt;DIR&gt;   <a href="dir?dir=A:%5CDATALOG%5C20260428"> 20260428</a>
   2026-10-10   22:23:24         &lt;DIR&gt;   <a href="dir?dir=A:%5CDATALOG%5C20260429"> 20260429</a>
</pre>''';
    final entries = EzShareClient.parseListing(html, 'DATALOG', base);
    expect(entries.map((e) => e.name), ['20260428', '20260429']);
    expect(entries.every((e) => e.isDir), isTrue);
  });

  test('dirUri 는 HAR 의 요청 주소와 같다', () {
    final c = EzShareClient(baseUrl: base);
    expect(c.dirUri(r'DATALOG\20260428').toString(), 'http://ezshare.card/dir?dir=A:%5CDATALOG%5C20260428');
    expect(c.dirUri('DATALOG').toString(), 'http://ezshare.card/dir?dir=A:%5CDATALOG');
    expect(c.dirUri('').toString(), 'http://ezshare.card/dir?dir=A:');
    c.close();
  });

  test('실제 서버 헤더(Content-Type: text/html;)에서도 목록을 읽는다', () async {
    // HAR 의 실제 응답 헤더. package:http 의 res.body 는 이 값에서 FormatException 을 던진다.
    const headers = {'content-type': 'text/html;', 'cache-control': 'no-store'};
    final html = _listingFromHar('data/ezshare.card2.har');
    final requested = <Uri>[];
    final mock = MockClient((req) async {
      requested.add(req.url);
      return http.Response.bytes(latin1.encode(html), 200, headers: headers);
    });
    final c = EzShareClient(baseUrl: base, client: mock);
    final entries = await c.listDir(r'DATALOG\20260429');
    expect(entries.length, 10);
    expect(requested.single.toString(), 'http://ezshare.card/dir?dir=A:%5CDATALOG%5C20260429');
  });

  test('목록 요청의 모든 예외는 EzShareException 으로 바뀐다', () async {
    final mock = MockClient((req) async => throw const FormatException('bad header'));
    final c = EzShareClient(baseUrl: base, client: mock);
    expect(() => c.listDir('DATALOG'), throwsA(isA<EzShareException>()));
  });
}
