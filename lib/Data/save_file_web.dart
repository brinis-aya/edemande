import 'dart:async';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

String _url(String type, String text) => web.URL.createObjectURL(
  web.Blob([text.toJS].toJS, web.BlobPropertyBag(type: type)),
);

void _forget(String url) =>
    Timer(const Duration(minutes: 1), () => web.URL.revokeObjectURL(url));

/// Downloads the text as a file.
void saveText(String name, String mime, String text) {
  final url = _url(mime, text);
  final a = web.HTMLAnchorElement()
    ..href = url
    ..download = name;
  web.document.body!.append(a);
  a.click();
  a.remove();
  _forget(url);
}

/// Opens the page in a new tab; false when the browser blocked it.
bool openHtml(String html) {
  final url = _url('text/html;charset=utf-8', html);
  _forget(url);
  return web.window.open(url, '_blank') != null;
}
