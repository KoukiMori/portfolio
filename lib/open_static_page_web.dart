import 'dart:html' as html;

// 今開いているホストの静的HTMLへ、ページごと移動する
void openStaticPage(String path) {
  final origin = html.window.location.origin;
  final normalized = path.startsWith('/') ? path : '/$path';
  html.window.location.assign('$origin$normalized');
}
