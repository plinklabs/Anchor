import 'package:flutter/material.dart';
import 'package:plink_design_system/plink_design_system.dart';

import '../l10n/app_localizations.dart';
import 'link_opener_stub.dart'
    if (dart.library.js_interop) 'link_opener_web.dart'
    as platform;

/// Where the source code of the running version is published.
///
/// Anchor is AGPL-3.0: whoever runs a modified version has to offer its source
/// to the people using it over the network (section 13). The deploy workflow
/// points this at the repository it builds from, so a fork links to its own
/// code; the `SOURCE_CODE_URL` Actions variable overrides that. A local build
/// links upstream.
const String sourceCodeUrl = String.fromEnvironment(
  'SOURCE_CODE_URL',
  defaultValue: 'https://github.com/plinklabs/Anchor',
);

/// The quiet "Source code · AGPL-3.0" link on the sign-in page and in the
/// shared chrome, so it is one click away on every page.
class SourceCodeLink extends StatelessWidget {
  const SourceCodeLink({
    super.key,
    this.url = sourceCodeUrl,
    this.onOpen = platform.openInNewTab,
  });

  final String url;

  /// Opens [url]. The browser's new tab in production; tests inject their own.
  final void Function(String url) onOpen;

  @override
  Widget build(BuildContext context) {
    // No `linkUrl`: with a screen reader on, the web engine turns that into a
    // real href, and a click would then also navigate this tab away.
    return Semantics(
      link: true,
      child: InkWell(
        key: const Key('source-code'),
        onTap: () => onOpen(url),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: PlinkSpacing.s1),
          child: Text(
            AppLocalizations.of(context).sourceCodeLink,
            style: const TextStyle(
              fontFamily: PlinkType.bodyFamily,
              package: PlinkType.fontPackage,
              fontFamilyFallback: PlinkType.bodyFallback,
              fontSize: PlinkType.textSm,
              color: PlinkColors.ink60,
              decoration: TextDecoration.underline,
              decorationColor: PlinkColors.ink60,
            ),
          ),
        ),
      ),
    );
  }
}
