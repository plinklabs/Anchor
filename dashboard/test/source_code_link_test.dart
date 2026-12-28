import 'package:anchor_dashboard/api/auth_token_store.dart';
import 'package:anchor_dashboard/auth/msal_auth_service.dart';
import 'package:anchor_dashboard/l10n/app_localizations.dart';
import 'package:anchor_dashboard/pages/login_page.dart';
import 'package:anchor_dashboard/source_code/source_code_link.dart';
import 'package:anchor_dashboard/widgets/app_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plink_design_system/plink_design_system.dart';

// The AGPL-3.0 source offer: a link to the running version's code, reachable
// before sign-in and on every page behind it.

class _SignedOut implements MsalAuthService {
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

Widget _host(Widget home, {Locale? locale}) => MaterialApp(
  theme: PlinkTheme.paper,
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

void main() {
  test('an unconfigured build links to the upstream repository', () {
    expect(sourceCodeUrl, 'https://github.com/plinklabs/Anchor');
  });

  testWidgets('opens the configured address and is announced as a link', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final opened = <String>[];
    await tester.pumpWidget(
      _host(
        Scaffold(
          body: SourceCodeLink(
            url: 'https://git.school.example/anchor',
            onOpen: opened.add,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      tester.getSemantics(find.byKey(const Key('source-code'))),
      isSemantics(
        label: 'Source code · AGPL-3.0',
        isLink: true,
        hasTapAction: true,
      ),
    );
    await tester.tap(find.byKey(const Key('source-code')));
    expect(opened, <String>['https://git.school.example/anchor']);
    semantics.dispose();
  });

  testWidgets('is translated', (tester) async {
    await tester.pumpWidget(
      _host(const Scaffold(body: SourceCodeLink()), locale: const Locale('nl')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Broncode · AGPL-3.0'), findsOneWidget);
  });

  testWidgets('is on the sign-in page', (tester) async {
    await tester.pumpWidget(
      _host(LoginPage(tokens: AuthTokenStore(), auth: _SignedOut())),
    );
    await tester.pumpAndSettle();
    expect(find.byType(SourceCodeLink), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('is in the chrome of every section', (tester) async {
    for (final AppSection section in AppSection.values) {
      await tester.pumpWidget(
        _host(
          AppShell(
            section: section,
            onNavigate: (_) {},
            child: const SizedBox(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(SourceCodeLink), findsOneWidget, reason: '$section');
    }
  });
}
