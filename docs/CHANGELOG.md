# Changelog — ashar-alo

All notable changes. Format: Keep a Changelog. Contract version = field-api `docs/openapi.yaml` `info.version` used by the app (none yet).

## [Unreleased]
### Added — M1 bootstrap from staff-app (roadmap M1; partly done)
- Copy point: staff-app main `fce4dfd8cd960f1b40b908ba9455e1f5fe559f3f`. Package `staff_app` → `ashar_alo`, Android id `bd.asharalo.field` (Kotlin sources moved), launcher label "আশার আলো", method channel `bd.asharalo.field/permissions`, `config/live.env` gets `BUSINESS=ashar_alo`.
- Removed: features `cash`, `tags`, `handovers`, `cowork`, `hr`, `places`, `prospects`, `requests`, `tasks`, the Howlader `admin` tab (the MF office tab is MF-7, FR-MF-307), the cash meter and warning on Today, co-work from visits, the sync centre's place and deposit cards, and the tests that covered them (named cases only; no test was weakened).
- State: `flutter analyze` clean, `flutter test --exclude-tags screenshots` 565 passed, `tool/check_l10n.dart` ok (Flutter 3.50.1 / Dart 3.14). Generated drift code is committed as in staff-app.
- **Not yet true to the rules, on purpose, until M2:** the app still calls the Howlader routes (`/api/v1/...`) through the copied API layer, still has ERP concepts inside `customers` (plans, invoices, returned invoices, ERP payments, fresh ERP pull) and the Howlader brand colours; there is **no release job** so no APK is published. Do not install it for field use.
- **Still to do in M1:** brand theme and launcher icon (§2.2 of the design guide), glossary strings, `packages/mf_lints`, Makefile/CI check job, demo flavor with fake Ashar Alo data, `docs/upstream-ports.md`; the MF-only cleanup of `customers` belongs with M2/M3 (API layer replaced by `mf_api_client`).
- Not run: any emulator, device or APK build.

### Changed — MF-2 built, MF-3 server part built (2026-12-04)
- field-api: **A4** customers and loans (#72), **A5** sync: change feed, bootstrap, pull, push dispatcher, version gate (#73, contract **1.67.0**). admin-web: **W2** customers and loans pages (#60).
- Pinned contract for the app: field-api **1.67.0** (first pull starts at `feedSeq` of the first bootstrap page).
- Open for MF-2: map page and bulk import (A4b/W2b, OQ-25). Open for MF-3: the Flutter app (M1–M3), which needs a machine with the Flutter toolchain; nothing of it is started.

### Changed — MF-1 built (2026-12-04)
- field-api: **A1** core refactor (#69, contract 1.65.1: token audience, store parameters, `core/push`, `shared/domain`, dependency rules), **A2** `/mf/*` contract (#70, **1.66.0**: 139 operations, 118 `Mf*` schemas, FR-MF catalog, ADRs mirrored), **A3** `microfinance` module skeleton (#71: own database, MF identity, RBAC, branches, users, settings, flags, audit chain, isolation suite, `pnpm seed:mf`). admin-web: **W1** (#59: MF session, section, badge `biz.mf.*`, nine administration pages).
- Pinned contract for the app: field-api **1.66.0**.
- Not done by the agent (owner's, row Ops): deploy field-api and admin-web, set `microfinance.legalApproved` + reference and turn `module.microfinance` on in staging, back up the `ashar_alo` database, run `pnpm seed:mf` with a password of your choice (not committed).

### Changed — gate met (owner decision 2026-12-03)
- Roadmap §0 gate passed: staff-app work finished, all ★ open-question defaults accepted, copy point = staff-app main commit `fce4dfd8cd960f1b40b908ba9455e1f5fe559f3f`. MF-1 (A1 → A2 → A3 → W1) may start.

### Added — requirements set (owner request 2026-12-03)
- README, CLAUDE.md and docs 01–10: system analysis, FR-MF requirements with MF roles, permission catalog, flags and admin-editable settings, design guide (Ashar Alo brand, glossary), architecture (field-api module `microfinance`, isolation by token audience and separate database, sync), data model (`mf_*` collections, app tables), API contract outline (`/api/v1/mf/...`), admin-web Microfinance menu, ADR-MF-001..016 (reservation FR-MF-001 lifted by owner decision 2026-12-03, no ERP link, multi-branch users, manual customer entry, field-api money truth for MF), phased roadmap with acceptance criteria, open questions with defaults.
- No code. Implementation starts after the current Howlader staff-app work (roadmap §0).
