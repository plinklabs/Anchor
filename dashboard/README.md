# Anchor Dashboard

Teacher dashboard for the Anchor focus-session system. Flutter Web app, deployed to Azure Static Web Apps.

## Run locally

```bash
flutter pub get
flutter run -d chrome --web-port 5173 \
  --dart-define=API_BASE_URL=http://localhost:5276 \
  --dart-define=ENTRA_TENANT_ID=<tenant-guid> \
  --dart-define=ENTRA_CLIENT_ID=<spa-app-client-id> \
  --dart-define=API_SCOPE=<api-client-id>/.default
```

`--web-port 5173` is **required**: the backend's dev CORS policy (`Cors:AllowedOrigins`) only allows `http://localhost:5173`. Serving on any other port (which is what `flutter run` does by default) makes every API call fail in the browser with "Failed to fetch", even though sign-in still works (MSAL talks to Microsoft directly, not the backend). VS Code users can press **F5** instead — `../.vscode/launch.json` pins the port.

All `--dart-define` values are optional and default to the development values baked into the app (`lib/main.dart`, `lib/auth/msal_config.dart`, `lib/source_code/source_code_link.dart`) — the same tenant + app registration used as both SPA and API audience.

| Key | Default | Purpose |
| --- | --- | --- |
| `API_BASE_URL` | `http://localhost:5276` | ASP.NET Core backend base URL. |
| `ENTRA_TENANT_ID` | dev tenant | Entra tenant the dashboard signs into. |
| `ENTRA_CLIENT_ID` | dev SPA client | Entra app registration client id used by MSAL.js. |
| `SOURCE_CODE_URL` | `https://github.com/plinklabs/Anchor` | Where the *Source code* link on the sign-in page and in the page header goes. |
| `API_SCOPE` | `<dev-client-id>/.default` | Scope requested when obtaining an access token for the backend. Use the bare GUID (no `api://` prefix) when the SPA and API share the same app registration — Entra rejects `api://`-form requests with `AADSTS90009`. The backend accepts both audience forms. |

The Entra app registration must include `http://localhost:5173` as an SPA redirect URI (matching `--web-port 5173` above). Entra treats `http://localhost` loopback as valid on any port for SPA/public clients, so sign-in works even before you pin the port — but the backend CORS policy does not, which is why the port still has to match.

## Integration tests

The Dashboard E2E workflow (`.github/workflows/dashboard-e2e.yml`) drives every `integration_test/**/*_test.dart` file in headless Chrome, so a new file runs in CI without being listed anywhere (#376). Helpers under `integration_test/support/` aren't tests. Every file starts with `ensureE2eBinding()`, which pins the language (see [Localization](#localization-i18n)) and starts each test at 1400×1000; a test that needs another window size sets `tester.view.physicalSize` itself. To run one file locally, start a chromedriver that matches your Chrome, then:

```bash
chromedriver --port=4444 &
flutter drive --driver=test_driver/integration_test.dart \
  --target=integration_test/home_test.dart \
  -d web-server --browser-name=chrome --headless
```

## Routes

- `/login` — Microsoft sign-in via MSAL.js (popup flow). A signed-out visit to another page goes to `/login?from=<page>`, and signing in returns to that page instead of `/`. Only a known in-app path is honored; anything else (another site, another scheme, an unknown page) signs in to `/`.
- `/` — class picker + "Start session" button. Defaults to the class matching the teacher's `department` claim if present, otherwise the first class returned by the API. Sessions start with no bundles (baseline-only enforcement).
- `/session/:id` — live session view. Opens a SignalR connection to `/hubs/session` and shows what happens in the session in its activity feed, newest first, each event as one plain sentence about the student it concerns, in the teacher's language (#491). By default the feed shows only what needs the teacher: the events that alert (below), plus a student whose agent never connected; a "Show all activity" switch on its header shows joins and the rest too, kept per browser with the alert settings. The mapping from hub events to sentences lives in `lib/feed/live_feed.dart`. On a window at least 900 px wide the page has two columns under its header (#494): the students on the left, the whole class at once on a 1080p screen, and on the right the pending requests, the allowed bundles and then the feed, each column scrolling on its own; a narrower window, and the page once the session has ended, stack the panels over the feed. Bundles are added/removed here at any time via `PUT /sessions/{id}/bundles`, which pushes the recomputed allowlist to agents/extensions. "End session" button calls `POST /sessions/{id}/end`. While it's open, also as a background tab, an access request, a student leaving or declining, an agent that stops reporting and a tamper attempt play a short sound (Web Audio) and count in the tab title, "(3) Anchor", until the teacher comes back (#454). The bell in the app bar and in the live header opens the Notifications dialog: sound and each kind of alert can be switched off there, kept per browser in `localStorage`. It also turns on system pop-ups (#455), off by default: turning them on is the only moment the dashboard asks for the browser's notification permission. While the live page is hidden, the first alert of each kind in a burst pops up (silent, since the page plays its own sound), tagged by kind so a newer one replaces it; it names no student or site unless the teacher turns names on, since the screen may be projected. Clicking one brings the live page to the front (at the pending requests, for an access request). The dialog shows the permission (allowed, blocked with the steps to allow it, or not asked yet) and reads it again whenever the teacher comes back to the tab. The logic lives in `lib/alerts/`: `LiveAlerts` decides what is a new alert, and the cues act on it.

## Auth flow

1. `web/anchor_auth.js` is a thin wrapper around `@azure/msal-browser` (loaded via CDN in `web/index.html`).
2. `lib/auth/msal_auth_service.dart` is a Dart-side facade with conditional imports — the real JS-interop implementation only loads on Web; non-web builds (e.g. `flutter test`) get a stub.
3. After sign-in the access token is held in `AuthTokenStore` and attached as `Authorization: Bearer …` by `ApiClient`. The SignalR client passes it via the `access_token` query parameter (the backend `JwtBearerEvents` honors that for the hub path).

## Localization (i18n)

The dashboard is localized with Flutter's standard `gen-l10n` stack (#321). User-facing copy lives in ARB catalogues under [`lib/l10n/`](lib/l10n/), and widgets resolve strings through the generated `AppLocalizations` lookup:

```dart
import '../l10n/app_localizations.dart';
// ...
Text(AppLocalizations.of(context).homeHeadline)
```

- **Source + fallback locale:** English (`app_en.arb`) is the template. Any missing key falls back to English, and any unsupported browser/OS language falls back to English too (`localeResolutionCallback` in [`lib/main.dart`](lib/main.dart) matches on language code, e.g. `nl-BE` → `nl`, else `en`).
- **Active language = the browser/OS language**, chosen at startup. There is no in-app language picker (out of scope for now).
- **Locales shipped:** English (`en`) and Dutch (`nl`, proof of concept).
- **Integration tests run in English.** `flutter drive` gives Chrome the host's display language, so every test under `integration_test/` starts with `ensureE2eBinding()` ([`integration_test/support/e2e_binding.dart`](integration_test/support/e2e_binding.dart)), which pins the language the app sees to en-US on any host (#371). `test/e2e_binding_usage_test.dart` fails if a test skips it. `integration_test/dutch_locale_test.dart` asks for nl-BE instead and checks the Dutch copy.

### Add a locale

1. Copy `lib/l10n/app_en.arb` to `lib/l10n/app_<code>.arb` (e.g. `app_fr.arb`), set `"@@locale": "<code>"`, and translate every value. Only the template (`app_en.arb`) carries the `@key` metadata (placeholders/plurals); translation files hold just `"key": "value"` pairs.
2. Regenerate the typed lookup:

   ```bash
   flutter gen-l10n
   ```

   It also runs automatically on `flutter pub get` and on build (`generate: true` in [`pubspec.yaml`](pubspec.yaml); config in [`l10n.yaml`](../dashboard/l10n.yaml)). The new locale is picked up by `AppLocalizations.supportedLocales` with no further wiring.

The generated files (`lib/l10n/app_localizations*.dart`) are committed so a fresh checkout analyzes/tests without a build step; they are deterministic, so regenerating produces no diff unless an ARB changed.

## Deployment

`.github/workflows/dashboard-deploy.yml` builds the web bundle on every PR and pushes to Azure Static Web Apps on merges to `main`. The workflow needs the repo secret `AZURE_STATIC_WEB_APPS_API_TOKEN` — grab it from the Azure portal under the `anchor-dashboard` SWA → *Manage deployment token*.

### Release-build configuration (Actions variables)

The release build sources the Entra app + backend target from **GitHub Actions repository variables**, passed to `flutter build web` as `--dart-define`. Each variable is optional: when unset, the build falls back to the dev default baked into `lib/main.dart` / `lib/auth/msal_config.dart`, so contributors building locally and PR builds are unaffected. A fork sets these under *Settings → Secrets and variables → Actions → Variables* to retarget its dashboard with no source edits.

| Variable | Maps to dart-define | Purpose |
| --- | --- | --- |
| `API_BASE_URL` | `API_BASE_URL` | Backend base URL the released dashboard calls. |
| `ENTRA_TENANT_ID` | `ENTRA_TENANT_ID` | Entra tenant the dashboard signs into. |
| `ENTRA_CLIENT_ID` | `ENTRA_CLIENT_ID` | Entra SPA app-registration client id used by MSAL.js. |
| `API_SCOPE` | `API_SCOPE` | Scope requested for the backend access token (bare GUID `/.default` when SPA and API share one registration). |
| `SOURCE_CODE_URL` | `SOURCE_CODE_URL` | Where the *Source code* link goes. Unset, the workflow uses the `main` branch of the repository it runs in, not the dev default. |

These are **public SPA client config, not secrets** — hence Actions *variables* (`vars.*`) rather than secrets. The backend must also allow the deployed dashboard origin in its CORS policy (release-automation workstream A).
