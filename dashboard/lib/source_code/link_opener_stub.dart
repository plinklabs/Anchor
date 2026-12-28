/// Non-web fallback. The dashboard only ships to the browser; this exists so
/// the conditional import in `source_code_link.dart` resolves on the Dart VM
/// (unit and widget tests) without `package:web`.
void openInNewTab(String url) => throw UnsupportedError(
  'Opening a link is only available on the web build.',
);
