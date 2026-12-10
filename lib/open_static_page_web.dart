import 'dart:html' as html;

// base が /portfolio/ のときは、その配下の静的HTMLを開く
void openStaticPage(String path) {
  final base = html.document.baseUri ?? html.window.location.href;
  final uri = Uri.parse(base).resolve(path);
  html.window.location.assign(uri.toString());
}
