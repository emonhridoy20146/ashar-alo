# CLAUDE.md — ashar-alo

Rules for AI coding agents. Read fully before changing anything.

## 1. What this repo is
The field app of **Ashar Alo** (আশার আলো সার্বিক গ্রাম উন্নয়ন সমবায় সমিতি লিঃ), a microfinance cooperative that is a **separate business** from Howlader Electronics. Flutter (Dart 3), Android APK first, **offline-first**, Bangla default. Its code began as a copy of the Howlader `staff-app` (pinned commit, `docs/04-architecture.md §9`); it is not a fork that tracks it and it has its own look (rule 11).

It talks **only** to field-api under **`/api/v1/mf/...`** (+ FCM, map tiles, presigned storage URLs). It never calls a Howlader route (`/api/v1/customers`, `/api/v1/sync/...` etc.) and never uses a Howlader token. There is **no ERP**: field-api's `microfinance` module is the money truth for Ashar Alo.

Read first: `docs/01-system-analysis.md`, `docs/02-requirements.md`, `docs/03-design-guide.md`, `docs/04-architecture.md` (§6 sync engine, §3 isolation), `docs/05-data-model.md`, `docs/06-api-contract-outline.md`, `docs/08-decisions.md`, `docs/10-open-questions.md`; then field-api `docs/openapi.yaml` (tags `mf-*`).

## 2. Hard boundaries
1. **Business isolation:** only `/api/v1/mf/*` routes and MF tokens (`aud: "mf"`). Never read, show or send Howlader data. Never add a Howlader feature (ERP sync, invoices, returned invoices, ERP HR/payroll, ERP customer refresh) to this app.
2. **Offline-first:** UI reads from the local DB and writes through use cases into the local DB + outbox. Widgets and controllers never call dio/the API directly (lint-enforced). Only documented online-only actions are exceptions (ADR-MF-011).
3. **Idempotency:** a mutation's UUIDv7 is generated once at save time and never regenerated on retry, edit or app restart. `mutationId` = entity `clientId` = server idempotency key.
4. **Never delete unsynced data** (outbox `pending/failed`, collections, media queue) — not on logout, error, migration or "cleanup". Failed money items stay visible in Problems.
5. **Money:** poisha integers; format only via `core/format`. A collection is official only once field-api answered `applied`/`replayed`; until then show "ফোনে আছে · সিঙ্ক হয়নি". A balance computed on the phone (server outstanding − unsynced collections) is always labelled "আনুমানিক" (estimate); the official outstanding comes from the server.
6. **Camera only** for photos — never add a gallery/file picker.
7. **Location:** only while on duty (duty_guard); always visible to the user (notification + chip); never collect location in background when off duty, for any feature.
8. **Features:** `lib/features/<name>/`; import another feature only through its public barrel; prefer extension points (customer actions, Today cards, quick actions). `lib/app/features.dart` is the only feature list.
9. **Permissions & flags:** check `mf.*` keys and `mf.module.*` flags from the server snapshot via `Can`/`PermissionService`; keys must exist in the MF permission catalog (`docs/02-requirements.md §4`, `tool/check_permissions.dart`). Hidden ≠ secure; handle 403 and 404.
10. **Contract:** generated client from the pinned field-api `openapi.yaml`, MF tags only; never hand-edit `packages/mf_api_client`. Missing endpoint → it must be added to field-api first (contract first).
11. **Design system:** `docs/03-design-guide.md` v2 "খাতা ও আলো" is the only design source for the app (ADR-MF-020). Use `core/theme` tokens, `StatusColors` and `AloIcons` (never Material `Icons`, never raw colours or ad-hoc sizes); targets ≥ 48 dp; body ≥ 16 sp. The app must never look like the Howlader staff-app: no bordered card grids, no coloured top bar, no Material navigation bar; sheets, ledger rows, the dock. The tokens are this app's own (`docs/design-tokens.json` 2.x) and are **not** kept equal to admin-web or staff-app.
12. **Strings:** all user-visible text in `app_bn.arb` + `app_en.arb` (`tool/check_l10n.dart`); Bangla default. Terms from the glossary in `docs/03-design-guide.md §7`.
13. **Time:** use `core/time/clock.dart` (server-offset aware, Dhaka); no `DateTime.now()` in domain/application code.
14. **Secrets:** none in the repo; `--dart-define-from-file` with git-ignored `.env` files; `.env.example` names only; signing keys and `google-services.json` only in CI secrets. The one committed config, `config/live.env`, holds public values only (URL, env, business).
15. **Personal data:** NID, phone numbers, guarantor data are personal data. Never log them (mask phone `017****5678`, NID last 4 only), never put them in crash reports, analytics, notification bodies or file names. Full NID is shown only to holders of `mf.customer.nid.view`.
16. **Scope:** a user works only with customers of their assigned MF branches; the server enforces it (404 out of scope); the app never caches out-of-scope rows and deletes them on tombstones (after their unsynced mutations are sent).

## 3. Workflow for every change
1. Find/add the FR-ID (`FR-MF-NNN` in `docs/02-requirements.md`; shared behaviour must also be in field-api's master catalog §4.17).
2. Domain rule → unit tests first; then data (DAO, repository, sync handler) → application (use case) → presentation.
3. DB change: bump drift `schemaVersion`, add migration step, dump schema, add migration test from every released version.
4. Tests: unit, widget/golden (bn/en, light/dark, font scale 1.3), integration journey if a flow changed.
5. **Update docs with every change:** `docs/CHANGELOG.md` always; `docs/09-roadmap.md` status; `docs/08-decisions.md` if a decision was made; design guide if a component/pattern changed; data model if tables changed; `docs/10-open-questions.md` when an answer arrives.
6. Run `make check` (`flutter analyze`, custom lints, `flutter test`, l10n and permission checks) before finishing; `make e2e` for flow changes.

## 4. Feature-add checklist
- [ ] `make new-feature name=<name>` (template), folder = manifest `name`.
- [ ] Manifest: flag key (`mf.module.<x>`), permissions (`mf.*`), routes, nav entries, sync handlers (pull entity + push mutation types), migrations, extension points.
- [ ] Register in `lib/app/features.dart`.
- [ ] Local tables in `docs/05-data-model.md §3`; drift migration + schema test.
- [ ] Mutation types exist in field-api's MF sync contract (`MfSyncMutation.entity`), contract first.
- [ ] Offline behaviour defined: what works offline, what needs network and how it is shown.
- [ ] l10n bn/en; tokens only; 48 dp targets; TalkBack labels.
- [ ] Tests: unit, widget/golden, Patrol journey.
- [ ] Docs updated; no other feature's `src/` edited.

## 5. Testing rules
- No real network in unit/widget tests; integration tests against staging only (MF demo data, never real member data).
- Freeze clock for date logic; test the Dhaka midnight boundary (18:00 UTC).
- Fixtures use fake names, fake phones (`01700000000`-style) and fake NIDs.
- Never skip or weaken a test to pass CI.

## 6. Ordering
Ashar Alo is built **after** the current Howlader staff-app work (owner decision 2026-12-03, `docs/09-roadmap.md §0`). Until the gate in that section is passed, only documentation changes land here.

## 7. Microfinance scope limits
Not in v1 unless the owner answers otherwise in `docs/10-open-questions.md`: savings deposits/withdrawals, interest calculation, loan disbursement workflow, share capital, SMS, Bluetooth printing. Do not build them speculatively.
