import 'package:web/web.dart' as web;

/// Opens [url] in a new tab, so a running session stays open in this one.
void openInNewTab(String url) => web.window.open(url, '_blank', 'noopener');
