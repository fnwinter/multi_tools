import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'ezshare_client.dart';

/// 화면에 보이지 않는 WebView 로 EzShare 에 접속한다.
///
/// 실제 EzShare 카드는 브라우저 요청은 받아 주지만 dart:io HTTP 요청에는
/// HTTP 400 을 돌려주는 경우가 있다. WebView(Chromium)는 브라우저와 똑같은
/// 요청을 보내므로 이 문제를 피할 수 있다.
///
/// - 목록: WebView 로 `dir?dir=A:%5C...` 페이지를 열고 HTML 을 그대로 가져온다.
/// - 파일: 같은 호스트의 폴더 페이지를 먼저 연 뒤(같은 출처 규칙),
///   페이지 안에서 `fetch()` 로 파일을 읽어 base64 조각으로 앱에 넘긴다.
///
/// WebView 하나를 쓰므로 모든 요청은 순서대로 처리한다.
/// [HiddenWebViewHost] 를 위젯 트리에 넣어 WebView 가 계속 붙어 있게 해야 한다.
class WebViewTransport implements EzTransport {
  WebViewTransport._() {
    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: (_) {
          final nav = _nav;
          if (nav != null && !nav.isCompleted) nav.complete();
        },
        onWebResourceError: (err) {
          if (err.isForMainFrame == false) return;
          final nav = _nav;
          if (nav != null && !nav.isCompleted) {
            nav.completeError(EzShareException(
                'EzShare 페이지를 열 수 없습니다 (${_navTarget ?? ''}): ${err.description} (${err.errorCode})'));
          }
        },
        onHttpError: (err) {
          // favicon 등 부속 요청의 오류는 무시하고 열려는 페이지의 상태만 본다.
          final target = _navTarget;
          final u = err.request?.uri;
          if (target == null || u == null || u.path != target.path) return;
          _navStatus = err.response?.statusCode;
        },
      ))
      ..addJavaScriptChannel('EzBridge', onMessageReceived: _onMessage);
  }

  static final WebViewTransport instance = WebViewTransport._();

  final WebViewController controller = WebViewController();

  Completer<void>? _nav;
  Uri? _navTarget;
  int? _navStatus;
  String? _currentOrigin;

  int _nextId = 1;
  final Map<int, Completer<String>> _html = {};
  final Map<int, _Download> _downloads = {};

  Future<void> _tail = Future.value();

  static const pageTimeout = Duration(seconds: 25);
  static const idleTimeout = Duration(seconds: 30);

  Future<T> _serial<T>(Future<T> Function() op) {
    final result = _tail.then((_) => op());
    _tail = result.then((_) {}, onError: (_) {});
    return result;
  }

  Future<void> _navigate(Uri uri) async {
    final done = Completer<void>();
    _nav = done;
    _navTarget = uri;
    _navStatus = null;
    _currentOrigin = null;
    await controller.loadRequest(uri);
    try {
      await done.future.timeout(pageTimeout);
    } on TimeoutException {
      throw EzShareException('EzShare 페이지 응답 시간 초과 ($uri). WiFi 연결을 확인하세요.');
    } finally {
      _nav = null;
    }
    final status = _navStatus;
    if (status != null && status >= 400) {
      throw EzShareException('EzShare 가 HTTP $status 를 돌려주었습니다 ($uri)');
    }
    _currentOrigin = uri.origin;
  }

  @override
  Future<String> getHtml(Uri url) => _serial(() async {
        await _navigate(url);
        final id = _nextId++;
        final c = Completer<String>();
        _html[id] = c;
        try {
          await controller.runJavaScript(
              'EzBridge.postMessage(JSON.stringify({id:$id,t:"html",d:document.documentElement.outerHTML}));');
          return await c.future.timeout(const Duration(seconds: 15));
        } on TimeoutException {
          throw EzShareException('페이지 내용을 읽지 못했습니다 ($url)');
        } finally {
          _html.remove(id);
        }
      });

  @override
  Future<Uint8List> getBytes(Uri url, {Uri? originPage, void Function(int, int?)? onProgress}) =>
      _serial(() async {
        if (_currentOrigin != url.origin) {
          await _navigate(originPage ?? Uri.parse('${url.origin}/'));
        }
        final id = _nextId++;
        final d = _Download(onProgress);
        _downloads[id] = d;
        d.touch(idleTimeout, () => d.fail(EzShareException('다운로드가 멈췄습니다 ($url)')));
        try {
          await controller.runJavaScript(_fetchScript(id, url.toString()));
          return await d.completer.future;
        } finally {
          d.cancel();
          _downloads.remove(id);
        }
      });

  void _onMessage(JavaScriptMessage msg) {
    final Map<String, dynamic> m;
    try {
      m = jsonDecode(msg.message) as Map<String, dynamic>;
    } on Object {
      return;
    }
    final id = (m['id'] as num?)?.toInt();
    if (id == null) return;
    switch (m['t']) {
      case 'html':
        final c = _html[id];
        if (c != null && !c.isCompleted) c.complete(m['d'] as String? ?? '');
      case 'chunk':
        final d = _downloads[id];
        if (d == null) return;
        d.builder.add(base64Decode(m['d'] as String));
        d.onProgress?.call(d.builder.length, (m['total'] as num?)?.toInt());
        d.touch(idleTimeout, () => d.fail(EzShareException('다운로드가 멈췄습니다')));
      case 'done':
        _downloads[id]?.finish();
      case 'err':
        _downloads[id]?.fail(EzShareException('다운로드 실패: ${m['m']}'));
    }
  }

  /// 페이지 안에서 파일을 받아 약 256KB 단위 base64 로 나눠 보낸다.
  static String _fetchScript(int id, String url) => '''
(async function(){
  const id = $id;
  const post = (o) => { o.id = id; EzBridge.postMessage(JSON.stringify(o)); };
  const b64 = (u8) => {
    let s = '';
    for (let i = 0; i < u8.length; i += 0x8000) s += String.fromCharCode.apply(null, u8.subarray(i, i + 0x8000));
    return btoa(s);
  };
  try {
    const r = await fetch(${jsonEncode(url)}, {cache: 'no-store', credentials: 'same-origin'});
    if (!r.ok) { post({t: 'err', m: 'HTTP ' + r.status}); return; }
    const total = parseInt(r.headers.get('content-length') || '0') || null;
    const reader = r.body.getReader();
    let parts = [], size = 0;
    const flush = () => {
      if (size === 0) return;
      const buf = new Uint8Array(size);
      let o = 0;
      for (const p of parts) { buf.set(p, o); o += p.length; }
      post({t: 'chunk', d: b64(buf), total: total});
      parts = []; size = 0;
    };
    for (;;) {
      const {done, value} = await reader.read();
      if (done) break;
      parts.push(value); size += value.length;
      if (size >= 262144) flush();
    }
    flush();
    post({t: 'done'});
  } catch (e) {
    post({t: 'err', m: String(e)});
  }
})();
''';

  @override
  void close() {}
}

class _Download {
  _Download(this.onProgress);
  final void Function(int, int?)? onProgress;
  final BytesBuilder builder = BytesBuilder(copy: false);
  final Completer<Uint8List> completer = Completer<Uint8List>();
  Timer? _idle;

  void touch(Duration timeout, void Function() onIdle) {
    _idle?.cancel();
    _idle = Timer(timeout, onIdle);
  }

  void finish() {
    _idle?.cancel();
    if (!completer.isCompleted) completer.complete(builder.takeBytes());
  }

  void fail(Object e) {
    _idle?.cancel();
    if (!completer.isCompleted) completer.completeError(e);
  }

  void cancel() => _idle?.cancel();
}

/// 숨은 WebView 를 위젯 트리에 붙여 둔다 (1×1, 거의 투명, 터치 불가).
/// Android 는 화면에 붙지 않은 WebView 의 페이지 처리를 늦출 수 있어서 항상 붙여 둔다.
class HiddenWebViewHost extends StatelessWidget {
  const HiddenWebViewHost({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      textDirection: TextDirection.ltr,
      children: [
        Positioned(
          left: 0,
          top: 0,
          width: 1,
          height: 1,
          child: IgnorePointer(
            child: Opacity(
              opacity: 0.01,
              child: WebViewWidget(controller: WebViewTransport.instance.controller),
            ),
          ),
        ),
        Positioned.fill(child: child),
      ],
    );
  }
}
