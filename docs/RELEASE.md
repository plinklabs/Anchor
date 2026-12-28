# Release & deployment

This is the operator reference for **how Anchor ships** (workstream B/C/D of the
[v1 roadmap](../ROADMAP.md)): the two release tiers, how each is triggered, the
versioning/tagging convention, every secret and variable the workflows consume,
and the step-by-step procedure to cut a release. It is the single source of truth
for the required-secrets surface — when any deploy or release workflow gains or
drops a `secrets.*` / `vars.*` reference, update the inventory here in the same PR.

## The hybrid release model

Anchor has **two release tiers**, deliberately decoupled because they ship to
different places at different cadences:

| Tier | What ships | Trigger | Mechanism |
| --- | --- | --- | --- |
| **Cloud** (continuous) | Backend API → Azure App Service; teacher dashboard → Azure Static Web Apps; public website → GitHub Pages | **push to `main`** (path-filtered) | [`backend-deploy.yml`](../.github/workflows/backend-deploy.yml), [`dashboard-deploy.yml`](../.github/workflows/dashboard-deploy.yml), [`website-deploy.yml`](../.github/workflows/website-deploy.yml) |
| **Client** (tag-based) | Desktop agent → GitHub Releases via Velopack; Edge extension → Edge Add-ons store, and a self-hosted build for the Intune test ring | **a version tag** (`agent-v*` / `extension-v*`); the test ring also by hand | [`agent-release.yml`](../.github/workflows/agent-release.yml) (#209), [`extension-release.yml`](../.github/workflows/extension-release.yml) (#210), [`extension-test-ring.yml`](../.github/workflows/extension-test-ring.yml) (#497) |

The split is intentional:

- **Cloud is continuous.** Every commit that lands on `main` and touches the
  backend or dashboard ships immediately — there is no cloud "version", the
  deployed tip *is* the release. Server-side fixes reach all schools without anyone
  cutting anything.
- **Clients are tag-gated.** The agent and the extension are installed on user
  machines / in browsers, so a release is a deliberate, versioned event: bump the
  single version source, commit, push a matching tag. Pushing to `main` never
  ships a client; only a tag does. This keeps the auto-update feed (agent) and the
  store listing (extension) under explicit control.

The rest of this doc covers both tiers: the [cloud pipeline](#cloud-pipeline-overview)
and how it's gated, the [client release tiers](#client-release-tiers), the
[versioning/tagging convention](#versioning-and-tagging), the complete
[secrets/variables inventory](#required-secrets-and-variables) across both tiers,
and [how to cut a release](#cutting-a-release) for each.

## Cloud pipeline overview

The cloud tier deploys **continuously on push to `main`**. Two independent legs,
each path-filtered so an unrelated push never triggers it:

| Leg | Workflow | Trigger | Auth |
| --- | --- | --- | --- |
| Backend API → Azure App Service | [`backend-deploy.yml`](../.github/workflows/backend-deploy.yml) | `workflow_run` after **Backend CI** succeeds on `main` | OIDC federated credential (`azure/login`) |
| Dashboard → Azure Static Web Apps | [`dashboard-deploy.yml`](../.github/workflows/dashboard-deploy.yml) | `push` to `main` under `dashboard/**`, or by hand (`workflow_dispatch`, `main` only) | SWA deployment token |
| Public website → GitHub Pages | [`website-deploy.yml`](../.github/workflows/website-deploy.yml) | `push` to `main` under `website/**`, or by hand (`workflow_dispatch`, `main` only) | cross-repo deploy PAT |

The website leg is a **cross-repo mirror**: the site source lives here under
`website/`, but the live site is the separate `plinklabs.github.io` repo (which
hosts several projects). On a `website/**` push to `main`, the workflow syncs
`website/` into that repo's `anchor/` subfolder and pushes. It writes **only**
`anchor/` (the `rsync --delete` target is the `anchor/` subdir, so the Pages
repo's root files and other projects are never touched) and is **idempotent**
(the commit is guarded by `git diff --cached --quiet`, so a re-run with no source
change is a clean no-op). The cross-repo push needs a scoped credential —
`GITHUB_TOKEN` only reaches this repo — see the secrets inventory below. The
deploy itself checks nothing; [Website CI](../.github/workflows/website-ci.yml)
checks every pull request that touches `website/**` (local links and images,
`#fragment` targets across pages, duplicate ids, unclosed tags, image sizes, and
the header, sub-navigation and footer every page carries a copy of), and the CI
Gate waits for it (#583).

> **One-time manual front-page link (NOT automated).** The Anchor card in
> `plinklabs.github.io/index.html` is currently unlinked; it should be turned
> into a link to `/anchor/`. That `index.html` is the Pages repo's own root
> content, not part of the co-located `website/` source, so the sync neither can
> nor should write it. Land it as a one-line manual PR in `plinklabs.github.io`
> (tracked on the website epic). One-time only — once linked it stays linked.

Both target their resource by a **repo Actions variable** (not a hardcoded name),
so a fork deploys to its own `anchor-api-<suffix>` / Static Web App with no source
edits (the #202 convention: non-secret config in `vars.*`, secrets in `secrets.*`).

### How the backend deploy is gated

`backend-deploy.yml` does **not** trigger on `pull_request` or directly on `push`.
It chains off the existing **Backend CI** workflow via `workflow_run`:

```
push to main (backend/**) ─▶ Backend CI (build + test) ─▶ [success?] ─▶ Backend Deploy
```

- `Backend CI` is path-filtered to `backend/**`, so a push that doesn't touch the
  backend never starts the chain.
- `workflow_run` fires for **every** conclusion (success, failure, cancelled) and
  for **any** head branch, so the deploy job re-asserts both conditions in its
  `if`: `conclusion == 'success' && head_branch == 'main'`. A red or cancelled CI
  run, or a successful CI run on another branch, does not deploy.
- The deploy checks out `workflow_run.head_sha`, so the artifact it publishes is
  the exact commit CI validated — not a later tip of `main`.
- EF Core migrations are applied **by the deploy, before the new build goes
  live** (#344): the job builds a migrations bundle (`dotnet ef migrations
  bundle`, with `dotnet-ef` pinned in `backend/dotnet-tools.json`) and runs it
  against the production database, then deploys. A failed migration fails the
  job before the deploy step, so the running build keeps serving. The app itself
  doesn't touch the database at startup. The bundle connects with the App
  Service's own `DefaultConnection` string, which the deploy identity reads
  through its Website Contributor role, so there is no extra secret. Backend CI
  builds the same bundle on every PR so a broken one is caught before merge.
- The runner reaches Azure SQL through a **temporary firewall rule for its own
  public IP** (#504). GitHub's hosted runners aren't always inside Azure, so the
  SQL server's "Allow Azure services" rule doesn't always admit them. The step
  *Open SQL firewall for this runner* adds a rule named
  `gh-backend-deploy-<run id>` just before the migrations, and the last step,
  *Close SQL firewall*, removes it, also when an earlier step failed or the run
  was cancelled. For this the deploy identity holds **SQL Server Contributor**
  on the SQL server (`Microsoft.Sql/servers/firewallRules/write`);
  `scripts/setup.ps1` assigns it. If the role is missing, the open step fails
  with an error that names that permission and nothing is migrated or
  deployed. Grant it once, from PowerShell (`AZURE_CLIENT_ID` is the deploy
  app's client id, from the repo variables):

  ```powershell
  $sqlServerId = az sql server show -g anchor-rg -n anchor-sql-<suffix> --query id -o tsv
  az role assignment create --assignee (gh variable get AZURE_CLIENT_ID) `
    --role 'SQL Server Contributor' --scope $sqlServerId
  ```

  If `az role assignment create` fails with `MissingSubscription` (the az CLI
  quirk in [`docs/SETUP.md`](SETUP.md#create-the-backend-deploy-identity-oidc)),
  re-run `scripts/setup.ps1`, which makes the same assignment through
  `az rest`. Then rerun the failed deploy (`gh run rerun <run id>`).
- Deploys are serialized (`concurrency: backend-deploy`), so two runs never
  migrate the database at the same time.

## Interaction with the PR gate (`ci-gate.yml`)

[`ci-gate.yml`](../.github/workflows/ci-gate.yml) is the single always-present
status check required on `main` and `develop`. It runs on every PR, detects which
areas changed (mirroring each CI workflow's `pull_request` path filters), and
waits only for the suites those changes trigger.

**Adding `backend-deploy.yml` does not change the gate, and that is correct:**

- The gate exists to make path-filtered **PR** checks reliable. `backend-deploy.yml`
  has **no `pull_request` trigger** — it only runs via `workflow_run` on `main`
  after merge. It therefore never produces a check on a PR, so the gate must
  **not** have a `backend_deploy` filter or a wait step for it. A wait on a check
  that never runs would hang the gate forever (the exact failure mode the gate's
  header comment warns about).
- A PR that edits only `.github/workflows/backend-deploy.yml` doesn't run
  Backend CI (the gate's `backend` filter watches `backend/**` and
  `backend-ci.yml`, not the deploy workflow). It matches the gate's `workflows`
  filter, which covers every file under `.github/workflows/`, so the gate waits
  for [Workflows CI](../.github/workflows/workflows-ci.yml) (#418): a pinned
  `actionlint` over every workflow, with shellcheck over their `run:` scripts.
  This is the intended behavior: the deploy workflow's correctness is validated
  by `actionlint`, not by running a live Azure deploy from a fork PR. The same
  goes for the other workflows that never run on a PR (`agent-release.yml`,
  `extension-release.yml`, `website-deploy.yml`, `edge-key-expiry.yml`).
- The gate's `backend` filter (`backend/**`, `backend-ci.yml`) and the deploy's
  trigger (`workflow_run: ["Backend CI"]`) reference the **same** Backend CI
  workflow, so a backend change is still fully gated on `main` before it can
  deploy — via Backend CI, which the gate already waits on for PRs and which
  `workflow_run` chains the deploy onto for `main`.

### Branch protection / required-check implications

- **No new required check.** `CI Gate / gate` remains the only required status
  check on `main` and `develop`. Do **not** add `Backend Deploy` (or `Backend CI`)
  as a required check: deploy runs post-merge on `main`, and a required check that
  doesn't run on a PR blocks it permanently.
- **The deploy is a post-merge consequence, not a merge gate.** Protection on
  `main` gates what gets *into* `main`; the deploy then ships whatever landed.
  Branch protection needs no change for this issue.
- The `production` environment on `backend-deploy.yml` (and any reviewers /
  secrets scoped to it) is the place to add a manual approval step later if a
  human gate before backend deploy is ever wanted — that is an environment
  protection rule, not a branch protection rule.

## Client release tiers

The agent and the extension each ship on their **own version tag**, not on a push
to `main`. The deep operator detail for each lives with the client; this section
is the cross-tier summary so a maintainer can cut either from here.

### Desktop agent — Velopack → GitHub Releases (`agent-v*`)

[`agent-release.yml`](../.github/workflows/agent-release.yml) (#209) triggers on a
push of an `agent-v*` tag. It builds the WinUI 3 agent self-contained
(`win-x64`), packages it with **Velopack** (`vpk`), and uploads the
`Setup.exe` + full/delta `.nupkg` + `RELEASES` feed to the **GitHub Release** for
that tag. Installed agents read that feed and auto-update (delta) on the next tag:
a running agent downloads the release and, as soon as no session is going on,
restarts itself into it, silently, back in the tray (#456); otherwise the next agent
start applies it. An agent is never stopped mid-session for an update (#449). Besides
the check every `Update:CheckInterval` (6 h of awake time), the agent checks on wake
from sleep and on unlock once the last check is that old by the clock. An agent
before 0.4.0 still applies with Velopack's `--norestart`, which kills it and leaves
it closed; the new version's update hook hands its start to a waiter outside the
install folder, which starts it once the updater has exited (#487). So such an
agent is back within seconds, but only on a release that has the hook.
The portable `.zip` is suppressed (`--noPortable`) — the agent is installed, not
run portably — but the `.nupkg` + `RELEASES` feed is kept; it **is** the
auto-update channel. Setup carries the Anchor icon and a success page, and, run
by hand, launches the agent automatically once installed. A silent install
(`--silent`, as Intune runs it) shows no success page and doesn't start the
agent itself; the agent's install hook starts it once Setup has exited (#487),
and the Intune app's install command starts it as well (`Update.exe start`,
[`INTUNE.md`](INTUNE.md#program)).

- The packaged `appsettings.Production.json` ships as a template with `#{...}#`
  placeholders (#203); pack time substitutes them from per-deployment repo
  variables — `API_BASE_URL` / `ENTRA_TENANT_ID` / `API_SCOPE` (shared with the
  dashboard) plus `AGENT_CLIENT_ID` — so a fork ships an agent pointed at its own
  backend with no source edit, the agent-side mirror of the dashboard's
  `--dart-define` substitution. The agent's **client id is its own**
  (`AGENT_CLIENT_ID`), distinct from the dashboard SPA's `ENTRA_CLIENT_ID`:
  the agent signs in through WAM (a public client), which the SPA registration
  can't serve — reusing it made release sign-in fail with `WAM_provider_error_…`
  (`0xCAA2000x`) (#271). `substitute-config.ps1` fails the build if any required
  value is blank, so a missing variable can't silently ship a dead config — #247.
- The update feed is baked in the same way, with **nothing to set**: the agent's
  `Update:GithubRepoUrl` is substituted from `UPDATE_REPO_URL`, which the workflow
  derives from the repository running the release (`github.repository`) — the
  same repo it uploads the feed to. A fork's installed agents therefore update
  from the fork's own Releases, never from upstream's (#360). Agents installed
  from a fork release built before #360 still check `plinklabs/Anchor`; only a
  reinstall (uninstall, then run a newer fork `Setup.exe`) moves them onto the
  fork's feed.
- Installed agents read the feed of the release GitHub marks **Latest**, at
  `<repo>/releases/latest/download/releases.win.json`, and download the package
  from the same address — never through the GitHub API, whose 60 anonymous
  requests an hour per IP address every laptop behind a school's address would
  share (#465). So the newest published, non-pre-release release must always be
  an agent release. It is today: agent releases are the only full GitHub Releases
  the repository publishes. The one other release, `extension-test-ring`, which
  hosts the [extension test ring](#extension-test-ring) (#497), is a pre-release, and GitHub never marks a pre-release Latest. Don't
  publish another kind of full GitHub Release (or mark one Latest by hand) without
  moving the agent onto a feed of its own first.
  Agents released before #465 still list the releases through the API until they
  update to a release that has it.
- Every release also carries `Install-AnchorAgent.ps1` (#457), an alternative
  install command for the agent's Intune Win32 app. The live app doesn't use it:
  its install command runs `Setup.exe --silent` and then `Update.exe start`, so
  that raising the detection rule's minimum version brings installed agents up
  to date (the script still rides along in the `.intunewin`). The script runs
  `Setup.exe --silent` only when the agent isn't installed yet (a silent
  reinstall stops a running agent), and then starts the agent right away, which
  a silent Setup doesn't. `pack-release.ps1` puts it next to `Setup.exe`, and
  the workflow attaches it to the release once `vpk` has created it. Its
  parameters, exit codes and log location are in its help:
  `Get-Help .\Install-AnchorAgent.ps1 -Full`. How to roll the agent out
  (packaging, the install command, detection rule, return codes, the Edge
  extension policy, updates and uninstall) is in [`INTUNE.md`](INTUNE.md).
- `pack-release.ps1` cross-checks the tag version against the committed
  `<VersionPrefix>` and fails on drift.
- `pack-release.ps1` fails the build when the publish folder has no
  `FocusAgent.App.pri` (the agent's compiled XAML and strings): agent-v0.2.0 and
  agent-v0.2.1 shipped without it and crashed on every start (#403).
- The agent ships **unsigned** (one SmartScreen "More info → Run anyway" on first
  install); code-signing is a planned later upgrade.
- Full detail: [`agent/README.md`](../agent/README.md#versioning).

### Edge extension — Edge Add-ons store (`extension-v*`)

[`extension-release.yml`](../.github/workflows/extension-release.yml) (#210)
triggers on a push of an `extension-v*` tag, or by hand on an existing tag
(`workflow_dispatch`, see [*If the publish fails*](#extension-extension-v)).
It builds the MV3 extension, zips
`dist/` into `artifacts/anchor-extension-<version>.zip`, **always** uploads that
ZIP as a workflow artifact, and — only when the Edge Add-ons submission config is
present — publishes/updates the **single canonical** Edge listing via the Partner
Center API.

- The extension is **backend-agnostic** (it gets its backend URL from the on-box
  agent at runtime, #204), so there is **one** canonical listing that every fork
  reuses. **Forks normally do not run this workflow** — it ships the Plink Labs
  listing.
- The Edge store **assigns** the published extension ID and rejects a manifest
  carrying a `key`, so `pack-extension.mjs` strips it from the upload ZIP. The
  committed `key` only pins the ID for unpacked dev / self-hosted installs — once
  the store product exists, re-pin the agent-side references to the store-assigned
  ID (see [`extension/README.md`](../extension/README.md) "Post-publish: re-pin the
  store ID").
- If the `EDGE_ADDONS_*` config (see the inventory) is unset, the job still builds
  + packages + uploads the ZIP and prints manual-submit instructions, so the
  listing can be brought up before the API is wired.
- `pack-extension.mjs` cross-checks the tag version against `package.json` and
  fails on drift; the Edge store re-signs on publish (no code-signing here).
- Full detail incl. one-time developer setup:
  [`extension/README.md`](../extension/README.md#publishing-to-the-edge-add-ons-store).

### Edge extension — self-hosted test ring (`extension-test-ring.yml`)

Every store release waits for the Edge Add-ons review (up to seven business days,
about ten in practice) before it reaches a school laptop. The **test ring** skips
it for a few laptops: a second Intune profile, assigned to a test group,
force-installs a build of the extension that we sign and host ourselves
([`INTUNE.md`](INTUNE.md#test-ring-the-self-hosted-extension)). Students stay on
the store build (#497).

[`extension-test-ring.yml`](../.github/workflows/extension-test-ring.yml) builds
that version on an `extension-v*` tag (next to the store release, so the test ring
has it while the store reviews it) or by hand on any ref, and publishes it on the
GitHub release `extension-test-ring`, next to the agent's update feed:

- `anchor-extension-test-ring-<version>.crx`, a CRX3 signed with the private key in
  the `EXTENSION_TEST_RING_KEY` secret, and
- `updates.xml`, the update manifest Edge polls, at
  `https://github.com/<owner>/<repo>/releases/download/extension-test-ring/updates.xml`.

The build is the store build with three manifest changes
([`pack-test-ring.mjs`](../extension/scripts/pack-test-ring.mjs)): version
`<package.json version>.<run number>`, so every publish is newer than the last
(Edge only updates to a newer version); `update_url` pointing at `updates.xml`
(Edge follows it for every update after the first install); and `key`, the
test-ring public key. Edge derives the extension ID from that key, so the test
ring's ID isn't the store's. It is recorded in one place,
[`extension/test-ring.json`](../extension/test-ring.json):

- the agent build embeds it and takes that ID for Anchor's next to the store's
  (`AnchorExtensionIds`): a forcelist entry for it is a policy in place, an install
  of it in an Edge profile counts as installed, and the witness host lets it
  connect. Manual installs keep writing the store entry. Empty, the agent behaves
  exactly as before.
- the packaging refuses a key whose ID isn't that one, so a mismatched secret
  can't publish a build no agent accepts.

So **the agent ships first**: an agent built after `test-ring.json` got its ID has
to run on the test laptops before the first test-ring build reaches them, or the
agent there opens the guided install and the extension can't check in (the same
order as #495).

- The job **skips** (a skipped job, not a failure) while `EXTENSION_TEST_RING_KEY`
  isn't set. It fails when the key doesn't match `test-ring.json`, when a tag
  doesn't match `package.json`, or when the build would be older than the one
  published (a run from a branch that hasn't got the current version).
- `extension-test-ring` is a **pre-release**, so it never becomes the release
  GitHub marks Latest, which the agents' update feed is (#465). Its tag only
  names the hosting place; the release notes say which commit and version it
  carries. Each publish uploads the CRX, then `updates.xml`, then removes the
  older CRXs.
- How to set it up and push a build: [*Extension test ring*](#extension-test-ring).

## Versioning and tagging

The cloud tier is **unversioned** — the deployed tip of `main` is the release.
Each **client** has a single version source and a tag format; the two clients
version **independently**.

| Client | Single version source | Tag format | Triggers |
| --- | --- | --- | --- |
| Agent | `<VersionPrefix>` in [`agent/Directory.Build.props`](../agent/Directory.Build.props) (#208) | `agent-v<version>`, e.g. `agent-v1.2.3` | [`agent-release.yml`](../.github/workflows/agent-release.yml) |
| Extension | `version` in [`extension/package.json`](../extension/package.json) (#208) | `extension-v<version>`, e.g. `extension-v1.2.3` | [`extension-release.yml`](../.github/workflows/extension-release.yml) |

- **Agent.** MSBuild auto-imports `Directory.Build.props` into every agent
  project, so the one `<VersionPrefix>` drives `AssemblyVersion`/`FileVersion`, the
  `InformationalVersion` reported on the `/status` endpoint, and the Velopack
  package version. The design-system submodule under `external/` versions
  independently by design.
- **Extension.** `package.json` `version` is the single source; the packed
  manifest version is stamped from it and a test locks them together. The
  self-hosted test-ring build adds the workflow's run number as a fourth part
  (`0.4.4` → `0.4.4.37`), so each publish is newer than the last (#497).
- **Tag = release.** Each release workflow derives the package version from the tag
  (`agent-v1.2.3` → `1.2.3`) and the pack script fails the build if that doesn't
  match the committed version source — a tag can never ship a surprising number.

## Required secrets and variables

Everything the release/deploy workflows consume, in one place — **both tiers**.
Set repository **secrets**
under *Settings → Secrets and variables → Actions → Secrets*; set repository
**variables** under the *Variables* tab. A fork must populate the cloud entries to
deploy to its own Azure; with them unset the deploy workflows fail (secrets) or
fall back to dev defaults (the dashboard `vars.*`, see below). The **client-tier**
entries are optional per fork — see [the client section](#client-tier).

### Cloud tier — GitHub Actions secrets

| Name | Used by | What it is / where to get it |
| --- | --- | --- |
| `AZURE_STATIC_WEB_APPS_API_TOKEN` | `dashboard-deploy.yml` | The Static Web App **deployment token**. Azure Portal → the Static Web App → *Manage deployment token* (or `az staticwebapp secrets list`). After setting or replacing it, start a **fresh** run with `gh workflow run dashboard-deploy.yml --ref main`. Re-running an earlier run does not pick the new token up: a re-run keeps the secrets the run was created with ([cli/cli#13522](https://github.com/cli/cli/issues/13522)). |
| `PLINKLABS_PAGES_DEPLOY_TOKEN` | `website-deploy.yml` | A **scoped deploy credential** with write access to the `plinklabs.github.io` Pages repo, used to push the synced `anchor/` folder cross-repo (`GITHUB_TOKEN` only reaches this repo). Create a fine-grained PAT scoped to **only** `plinklabs/plinklabs.github.io` with **Contents: Read and write**, on a bot/service account, and paste the token as the secret value. (A deploy key is an alternative; the workflow uses a token via `actions/checkout`.) Rotate by regenerating the PAT and replacing the secret, then start a **fresh** run with `gh workflow run website-deploy.yml --ref main`. Re-running an earlier run does not pick the new token up: a re-run keeps the secrets the run was created with ([cli/cli#13522](https://github.com/cli/cli/issues/13522)). A fork publishing its own site points this at its own Pages repo and updates the `repository:` in `website-deploy.yml`. |
| `GITHUB_TOKEN` | `dashboard-deploy.yml`, `ci-gate.yml` | Auto-provided by GitHub Actions; **no setup needed**. Listed only so the inventory is complete. |

> **Backend auth — OIDC, no secret.** `backend-deploy.yml` authenticates to Azure
> with **OIDC federated credentials** (`azure/login`), so there is no long-lived
> backend deploy secret (#274). A dedicated `anchor-deploy` app registration holds
> **Website Contributor** on the App Service and **SQL Server Contributor** on the
> SQL server (for the deploy's temporary firewall rule, #504), each scoped to
> that one resource, and a federated credential with subject
> `repo:<owner>/<repo>:environment:production` (matching
> the deploy job's `environment: production`) lets the Actions run exchange its
> id-token for an Azure token. The deploy job declares `permissions: id-token:
> write`. Config lives in the `AZURE_CLIENT_ID` / `AZURE_TENANT_ID` /
> `AZURE_SUBSCRIPTION_ID` repo variables below (identifiers, not secrets).
> `scripts/setup.ps1` provisions the app, SP, role assignment and federated
> credential, and sets those variables, so a fork is wired with no manual steps.
> (This replaced the old `AZURE_WEBAPP_PUBLISH_PROFILE` secret, which stopped
> working once SCM basic-auth publishing was disabled on the App Service.)

### Cloud tier — GitHub Actions variables

| Name | Used by | What it is | If unset |
| --- | --- | --- | --- |
| `AZURE_WEBAPP_NAME` | `backend-deploy.yml` | App Service name, e.g. `anchor-api-arcadia`. | Deploy fails — `azure/webapps-deploy` has no target. **Required to deploy.** |
| `AZURE_CLIENT_ID` | `backend-deploy.yml` | Client (app) ID of the `anchor-deploy` app registration the deploy logs in as via OIDC. | `azure/login` fails — no credentials. **Required to deploy.** |
| `AZURE_TENANT_ID` | `backend-deploy.yml` | Entra tenant ID for `azure/login`. | `azure/login` fails. **Required to deploy.** |
| `AZURE_SUBSCRIPTION_ID` | `backend-deploy.yml` | Subscription the App Service lives in, for `azure/login`. | `azure/login` fails. **Required to deploy.** |
| `API_BASE_URL` | `dashboard-deploy.yml` | Backend API base URL baked into the dashboard build (`--dart-define`). | Falls back to the dev default in `lib/main.dart`. |
| `ENTRA_TENANT_ID` | `dashboard-deploy.yml` | Entra tenant ID for dashboard MSAL.js. | Falls back to the dev default in `lib/auth/msal_config.dart`. |
| `ENTRA_CLIENT_ID` | `dashboard-deploy.yml` | Entra **dashboard SPA** app client ID. | Falls back to the dev default. |
| `API_SCOPE` | `dashboard-deploy.yml` | API scope the dashboard requests (e.g. `api://<api-client-id>/.default`). | Falls back to the dev default. |
| `SOURCE_CODE_URL` | `dashboard-deploy.yml` | Where the dashboard's *Source code* link goes ([why](SETUP.md#source-code-link)). | The `main` branch of the repository running the workflow. |

The dashboard `vars.*` are **public SPA configuration, not secrets** — they
ship inside the built web bundle and are safe to expose — hence `vars.*` rather
than `secrets.*`. Each independently falls back to the default in the table, so a
contributor building locally is unaffected.

### Client tier

These drive the **tag-based** agent and extension releases. They are optional per
fork: a fork that only runs its own cloud can ignore them; a fork that ships its
own agent build sets the agent `vars.*` below; the `EDGE_ADDONS_*` config belongs
to whoever owns the canonical Edge listing (normally Plink Labs only).

#### Agent — variables (`agent-release.yml`)

Non-secret per-deployment config, substituted into the packaged
`appsettings.Production.json` at pack time (#203). Backend URL, tenant and API
scope are **shared with the dashboard** (`API_BASE_URL` / `ENTRA_TENANT_ID` /
`API_SCOPE`, see the cloud-tier table above) — one backend + tenant per
deployment. The **client id, however, is the agent's own** (`AGENT_CLIENT_ID`),
*not* the dashboard SPA's `ENTRA_CLIENT_ID`:

| Name | Used by | What it is | If unset |
| --- | --- | --- | --- |
| `AGENT_CLIENT_ID` | `agent-release.yml` | Entra **agent** (public-client) app client ID, with the WAM broker redirect URI and "allow public client flows". | Pack **fails the build** (`substitute-config.ps1`). |

The agent signs in through WAM (the Windows broker), a public-client flow that
needs the broker redirect URI `ms-appx-web://Microsoft.AAD.BrokerPlugin/<id>` and
"allow public client flows" — neither of which the dashboard's SPA registration
carries. Pointing the agent at `ENTRA_CLIENT_ID` made release sign-in fail with
`WAM_provider_error_…` (`0xCAA2000x`, "IncorrectConfiguration") (#271);
[`scripts/setup.ps1`](../scripts/setup.ps1) provisions a dedicated agent
registration and sets this variable. Unlike the dashboard's silent fall-back, the
agent pack **fails the build** if any required value is unset or blank
(`substitute-config.ps1`), so a missing variable can't ship a dead config (#247).

The agent's update feed needs **no variable**: `agent-release.yml` sets
`UPDATE_REPO_URL` to `https://github.com/<github.repository>` itself, so each
fork's agents update from that fork's Releases (#360).

#### Extension — Edge Add-ons submission (`extension-release.yml`)

The release workflow submits to the store **only when all three are set**;
otherwise it builds + uploads the ZIP artifact and prints manual-submit
instructions. One-time setup: [`extension/README.md`](../extension/README.md#publishing-to-the-edge-add-ons-store).

| Name | Kind | What it is | If unset |
| --- | --- | --- | --- |
| `EDGE_ADDONS_PRODUCT_ID` | variable | Edge Add-ons **product ID** of the canonical listing. | API submit skipped; ZIP uploaded as artifact for manual submit. |
| `EDGE_ADDONS_CLIENT_ID` | secret | Edge Add-ons **API client ID**. Regenerated *together with* the API key on every rotation — see below. | As above. |
| `EDGE_ADDONS_API_KEY` | secret | Edge Add-ons **API key**. Expires 72 days after creation. | As above. |
| `EDGE_ADDONS_KEY_ROTATED` | variable | Date (`YYYY-MM-DD`) the API credentials were last created, so expiry can be warned about before it bites (#336). | Expiry can't be tracked; the weekly check files an issue saying so. |

#### Extension — test ring (`extension-test-ring.yml`)

| Name | Kind | What it is | If unset |
| --- | --- | --- | --- |
| `EXTENSION_TEST_RING_KEY` | secret | The PEM **private key** that signs the self-hosted test-ring build (#497). Its public half and ID are in [`extension/test-ring.json`](../extension/test-ring.json); the packaging refuses a key that doesn't match. Made by `extension/scripts/test-ring-key.mjs`, see [*Extension test ring*](#extension-test-ring). | The publish job is skipped; nothing is built or published. |

> The client release workflows use the auto-provided `GITHUB_TOKEN`
> (`agent-release.yml` to upload the Velopack release assets and the Intune
> install script, `extension-test-ring.yml` to create and update the
> `extension-test-ring` release) — no setup needed.

#### Rotating the Edge Add-ons API key (every 72 days)

Microsoft cut Edge Add-ons API key lifetime from two years to **72 days**. The
key does **not** renew on use, the lifetime **cannot be changed**, and there is
**no API to rotate it** — the upstream request is still open
([microsoft/MicrosoftEdge-Extensions#272][edge-key-issue]). So this is a manual
chore roughly every ten weeks:

1. Partner Center → **Microsoft Edge** → **Publish API** → **Create API credentials**.
2. Copy **both** the Client ID and the new API key. The same button that renews
   the key regenerates the **Client ID**, so updating only `EDGE_ADDONS_API_KEY`
   leaves a mismatched pair — the publish then fails with a `403` that looks
   nothing like an expiry.
3. Update `EDGE_ADDONS_CLIENT_ID` **and** `EDGE_ADDONS_API_KEY`.
4. Set `EDGE_ADDONS_KEY_ROTATED` to today's date.

[`edge-key-expiry.yml`](../.github/workflows/edge-key-expiry.yml) checks the
recorded date weekly and files (or updates) a rotation issue once the key is
within 14 days of expiry — a key expires on the calendar's schedule, not the
repo's, so this can't wait for the next release to notice.

[edge-key-issue]: https://github.com/microsoft/MicrosoftEdge-Extensions/issues/272

### Azure App Service — application settings

These are **not** GitHub secrets; they are configured **on the App Service itself**
(Portal → *Configuration*, or provisioned by [`infra/main.bicep`](../infra/main.bicep)).
The deployed API reads them at runtime. .NET maps the double-underscore form to its
nested configuration keys (`AzureAd__TenantId` → `AzureAd:TenantId`).

| Setting | Bound to | Notes |
| --- | --- | --- |
| `ConnectionStrings__DefaultConnection` (connection string `DefaultConnection`, type `SQLAzure`) | EF Core / `AnchorDbContext` | Azure SQL connection string. Provisioned by Bicep from the SQL admin login + password. **Required** — the API throws at startup if absent. |
| `AzureAd__TenantId` | `AddMicrosoftIdentityWebApi` | Production Entra tenant. Not committed (blank in `appsettings.json`). **Required.** |
| `AzureAd__ClientId` | `AddMicrosoftIdentityWebApi` | Production **API** app registration client ID. **Required.** |
| `AzureAd__Audience` | JWT bearer validation | Usually `api://<api-client-id>`. **Required.** |
| `AzureAd__ClientCredentials` (e.g. `__0__SourceType`, `__0__ClientSecret`) | OBO token acquisition for Graph directory search | **Required for the user-directory search feature** (the on-behalf-of exchange). Without it the OBO call fails at first use, not at startup. A client secret or certificate on the API app registration. |
| `Cors__AllowedOrigins__0`, `__1`, … | CORS policy | The dashboard origin(s), e.g. the Static Web App URL, or the custom domain teachers use. **Required** for the dashboard to call the API from the browser. Their hosts are also always allowed in every session (#409), so the dashboard stays reachable while a session runs. |

There is no SignalR setting: the API runs SignalR **in-process** (`AddSignalR()`)
and never reads an Azure SignalR connection string, so Bicep provisions none.
`Azure__SignalR__ConnectionString` only comes back if the backend scales out and
switches to `AddAzureSignalR()` — see
[Realtime: in-process SignalR](../infra/README.md#realtime-in-process-signalr).

`Heartbeat`, `EventRetention`, `SessionAutoEnd`, `LogUpload`, `LogAccess`, and `Logging` have
committed defaults in `appsettings.json` and only need App Service overrides to
tune them — not for a baseline deploy. For example, `EventRetention__RawEventDays`
(default 14) sets how many days raw session events are kept, and
`SessionAutoEnd__MaxDuration` (default `04:00:00`) how long a session may run
before it is treated as forgotten and ended.

`LogUpload__Enabled` (default `false`) switches on the test phase's agent log
uploads (#446): each agent then uploads its log lines from a window around each
session its student was on the roster of — from `LogUpload__WindowBefore`
(default `00:30:00`) before the session started to `LogUpload__WindowAfter`
(default `00:10:00`) after it ended — and nothing else. Uploads are kept
`LogUpload__RetentionDays` (default 14) and only admins can download them,
from the dashboard's Admin → Logs page (#566): `GET /admin/log-uploads` lists
them, and `POST /admin/log-uploads/download` returns one student's log as a
gzipped text file (`.txt.gz`) or several students of one session as one
`.zip`. Setting it back to `false` stops the uploads without an agent release.
Students (and parents) should be told that technical logs are collected while
it is on.

In production (`anchor-api-arcadia`) it is **on for the pilot**: `true` since
2026-11-20, with the other `LogUpload` settings at their defaults (#555). Set
it back to `false` once the pilot ends, unless the uploads have by then been
made a deliberate part of real use.

Every download is recorded (#566). The download states its purpose, one of
the two the privacy policy allows (`TechnicalDiagnosis`, or `FraudSuspicion`:
a concrete suspicion of fraud during a test or exam, at the request of the
school's leadership), a reason of at least 10 characters and, for a fraud
suspicion, who in the leadership asked; without them the backend answers 400.
Before it returns any log content, in the same transaction, it writes one
`LogAccess` record per student: the admin (id and name), the time, the session
(id, class, start), the student (id and name), the purpose, the reason and who
asked. No route returns log content without one, and none changes or deletes
one: `GET /admin/log-access` lists them, and the dashboard's Access history
view exports them as CSV for the leadership or the DPO. The records hold names
rather than foreign keys, so they outlive the logs, and are kept
`LogAccess__RetentionDays` (default 365) after the download, pruned in the same
nightly sweep as the uploads. A record gives accountability, not a hard
barrier: anyone with direct database or App Service access can still read
`SessionLogUploads` without one, so the history is worth a review by someone
other than the admins who download. The reason text and the CSV export are
personal data themselves; handle them like the logs.

## Cutting a release

Once the inventory above is configured, releasing is routine. Three procedures,
one per shipping unit.

### Cloud (backend / dashboard)

There is no version to bump and no tag to push — **merging to `main` is the
release**.

1. Merge the change to `main` (through the normal PR + `CI Gate / gate` flow).
2. The matching leg deploys automatically:
   - **backend** — Backend CI runs on `backend/**`; on success
     `backend-deploy.yml` applies any new EF Core migrations to the production
     database, then publishes the CI-validated commit to the App Service. If
     the migration fails, nothing is deployed.
   - **dashboard** — a push under `dashboard/**` builds with the `vars.*`
     dart-defines and uploads to the Static Web App. To deploy without a
     dashboard change (after setting or rotating
     `AZURE_STATIC_WEB_APPS_API_TOKEN`), run
     `gh workflow run dashboard-deploy.yml --ref main`.
   - **website** — a push under `website/**` mirrors `website/` into the
     `plinklabs.github.io` repo's `anchor/` folder and pushes (idempotent; only
     `anchor/` is written). Needs `PLINKLABS_PAGES_DEPLOY_TOKEN`. To publish
     without a website change (after setting or rotating the token), run
     `gh workflow run website-deploy.yml --ref main`.
3. Confirm the deploy succeeded in the Actions tab; the deployed tip is live.

### Agent (`agent-v*`)

1. Bump `<VersionPrefix>` in [`agent/Directory.Build.props`](../agent/Directory.Build.props)
   (the single version source). Commit it on `main`.
2. Push a matching tag:
   ```bash
   git tag agent-v<version>      # e.g. agent-v1.2.3 — must equal <VersionPrefix>
   git push origin agent-v<version>
   ```
3. `agent-release.yml` builds, packs with Velopack (cross-checking the tag against
   the committed version), and publishes `Setup.exe` + the delta-update feed to the
   GitHub Release for the tag, then attaches the Intune install script
   `Install-AnchorAgent.ps1` (#457). Installed agents auto-update from that feed.

If only the last step fails, the release is already out without the script.
Attach it by hand (`gh release upload agent-v<version>
agent/scripts/release-assets/Install-AnchorAgent.ps1`): a re-run of the job fails
at the `vpk` upload, which refuses a tag that already has a release.

A version/tag mismatch fails the pack step — fix `<VersionPrefix>` or the tag and
re-push.

### Extension (`extension-v*`)

> Normally only the canonical Plink Labs listing is published; forks rely on it
> (the extension is backend-agnostic, #204) and don't run this.

1. Bump `version` in [`extension/package.json`](../extension/package.json) (the
   single version source). Commit it on `main`.
2. Push a matching tag:
   ```bash
   git tag extension-v<version>      # e.g. extension-v1.2.3 — must equal package.json
   git push origin extension-v<version>
   ```
3. `extension-release.yml` builds + packages the ZIP (cross-checking the tag) and,
   when the `EDGE_ADDONS_*` config is set, publishes/updates the canonical Edge
   listing. If it isn't set, download the `anchor-extension-<version>` artifact and
   upload it by hand at the Edge Add-ons dashboard.

**If the publish fails**, the run diagnoses which of the two causes it was and
files an issue naming the stranded tag (#336) — a tag-triggered workflow produces
no PR check, so nothing else would tell you. Recovery never needs a re-tag:

| Cause | Signal | Recovery |
| --- | --- | --- |
| A prior submission is still **in review** | Probe authenticates fine; the store refuses the submission | Wait for review to clear, then re-run the failed job, which reuses the ZIP it already built: `gh run rerun <run-id> --failed` |
| **Credentials rejected** | Probe returns 401/403 | Rotate both credentials (above), then start a **fresh** run on the tag: `gh workflow run extension-release.yml --ref extension-v<version>`. Not `gh run rerun`: a re-run keeps the secrets the run was created with ([cli/cli#13522](https://github.com/cli/cli/issues/13522)), so it retries the rejected credentials. |

A manual run uses the workflow file as it is at the tag, so it works only for a
tag cut after the `workflow_dispatch` trigger landed (#401). For an older tag,
bump the version and cut a fresh tag.

Reviews have taken **over two weeks**. If a stranded release waits long enough
that newer work has landed, **bump the version and cut a fresh tag** rather than
re-running the old job — republishing a build you would immediately supersede
helps nobody. (This is what 0.4.1 did after 0.4.0 was stranded behind the 0.3.0
review.)

### Extension test ring

The self-hosted build for the Intune test ring (#497, [overview above](#edge-extension--self-hosted-test-ring-extension-test-ringyml)).

**One-time setup.** Until these steps are done, `extension/test-ring.json` is
empty, the agent takes only the store ID, and `extension-test-ring.yml` skips.

1. **Make the signing key**, on a machine you trust, from `extension/`:
   ```bash
   node scripts/test-ring-key.mjs                    # key → ~/.anchor/extension-test-ring.pem
   node scripts/test-ring-key.mjs --out <path>       # or anywhere outside the repo
   ```
   It writes the **private key** outside the repository (it refuses a path inside
   it, and never overwrites a key file), writes only the **ID and public key** into
   `extension/test-ring.json`, and prints the ID and the Intune forcelist entry.
   It prints and sets nothing secret.
2. **Store the private key** as the repository secret, then keep a copy in your
   offline secret store and delete the local file:
   ```bash
   gh secret set EXTENSION_TEST_RING_KEY < ~/.anchor/extension-test-ring.pem     # bash
   ```
   ```powershell
   gh secret set EXTENSION_TEST_RING_KEY --body (Get-Content ~/.anchor/extension-test-ring.pem -Raw)
   ```
3. **Ship the agent first.** Commit `extension/test-ring.json`, merge it, and cut
   an agent release ([*Agent*](#agent-agent-v)). Wait until the test laptops run
   that version (the agent's `/status` and log show it). An older agent there
   doesn't know the test-ring ID: it would open the guided install, and Edge would
   refuse the extension's connection to the witness host.
4. **Publish the first build** by hand, from the branch that has the current
   extension version:
   ```bash
   gh workflow run extension-test-ring.yml --ref develop
   gh release view extension-test-ring           # updates.xml + the .crx
   ```
5. **Create the Intune test-ring profile** with the forcelist entry the script
   printed (`<test-ring-id>;https://github.com/<owner>/<repo>/releases/download/extension-test-ring/updates.xml`),
   and check on one laptop that Edge accepts it: [`INTUNE.md`](INTUNE.md#test-ring-the-self-hosted-extension).

**Pushing a build to the test ring.**

- Every `extension-v*` tag publishes the tagged version to the test ring as well,
  as soon as the tag is pushed: there is no review between the tag and the test
  laptops, so mind the agent-first order of a change that spans both (#495).
- To try a branch before it's merged:
  `gh workflow run extension-test-ring.yml --ref <branch>`. The branch needs the
  current `package.json` version (or a newer one): a build older than the
  published one is refused, since Edge would never install it.
- Edge looks for updates every few hours. On a test laptop,
  `edge://extensions` → **Developer mode** → **Update** looks right away; the
  version shows as `<version> test ring <run number>`.

**Replacing the key** changes the test-ring ID, which the Intune profile and every
agent build name, so do it only if the key has leaked:
`node scripts/test-ring-key.mjs --force`, then steps 2–5 again (new agent release
first, then the secret, a publish, and the profile's new entry).

## Operator checklist (fork bringing up its own cloud)

**Fastest path — one command.** [`scripts/setup.ps1`](../scripts/setup.ps1)
automates steps 1–4 below end to end (resource group, Entra app registrations,
Bicep deploy, and writing the GitHub secrets/variables). It is idempotent and
resumable — safe to re-run after a partial/timed-out run, and safe to point at
an environment that already exists (it adopts existing resource regions and the
live Entra client id rather than recreating or moving them). Run it from
**PowerShell 7+** (`pwsh`) — the guided UX uses PwshSpectreConsole, which the
script bootstrap-installs on first run. A bare run prompts for everything; pass
the parameters and `-NonInteractive` for CI. Pick a fork suffix and your
region(s):

```powershell
./scripts/setup.ps1                                     # guided: prompts for everything
./scripts/setup.ps1 -UniqueSuffix lincolnhigh -WhatIf   # dry-run plan, no changes
./scripts/setup.ps1 -UniqueSuffix lincolnhigh           # provision + wire GitHub
```

Useful flags: `-Location` (primary region) plus per-resource overrides
(`-SqlLocation` / `-AppServiceLocation` / `-StaticWebAppLocation`);
`-SkipInfra` to only (re-)wire GitHub against an existing deployment;
`-EntraClientId` / `-SpaClientId` to adopt hand-built app
registrations. See [infra/README.md](../infra/README.md) for the full flow,
region constraints, and admin-consent (which the script attempts automatically,
falling back to a printed command if the runner isn't a tenant admin). The steps
below remain the fallback when you provision by hand.

1. Provision Azure resources — [`infra/main.bicep`](../infra/main.bicep) (App
   Service, Azure SQL, Static Web App). See [infra/README.md](../infra/README.md).
2. Configure the **App Service application settings** above (Entra IDs, CORS
   origins, client credentials). Bicep wires the SQL connection string for you.
   - **Entra app roles (authorization).** The backend authorizes entirely on the
     access token's `roles` claim (`RequireRole("Teacher")` / `"Student"`), so the
     API app registration must **define** the `Teacher` and `Student` app roles
     **and** at least one user must be **assigned** the `Teacher` role on the API
     enterprise app — otherwise every teacher gets a 403 on a fresh environment
     (#280). `Admin` is *not* an Entra role: it is a DB-only designation resolved
     by `AdminRoleAuthorizationHandler` (#75). `scripts/setup.ps1` defines the
     roles and bootstraps the operator (or `-TeacherUpn`) as the first teacher;
     the by-hand steps and the full role model are in
     [`docs/SETUP.md`](SETUP.md#how-authorization-works-the-role-model).
3. Create the **backend deploy identity**: an `anchor-deploy` app registration +
   service principal with **Website Contributor** on the App Service and **SQL
   Server Contributor** on the SQL server (#504), and a federated credential
   (issuer `https://token.actions.githubusercontent.com`,
   subject `repo:<owner>/<repo>:environment:production`, audience
   `api://AzureADTokenExchange`). No secret to store.
4. Add the GitHub **secret**: `AZURE_STATIC_WEB_APPS_API_TOKEN`.
5. Add the GitHub **variables**: `AZURE_WEBAPP_NAME`, the backend OIDC trio
   `AZURE_CLIENT_ID` / `AZURE_TENANT_ID` / `AZURE_SUBSCRIPTION_ID`, the four
   dashboard `API_BASE_URL` / `ENTRA_TENANT_ID` / `ENTRA_CLIENT_ID` / `API_SCOPE`,
   and `AGENT_CLIENT_ID` (the agent's public-client id) if you ship agent releases.
6. Confirm `CI Gate / gate` is the required status check on `main` (and `develop`).
   No other check should be required.
7. Push a backend or dashboard change to `main` → the matching deploy leg runs
   automatically.
