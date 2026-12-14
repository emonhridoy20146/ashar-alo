# Ashar Alo — field app

**আশার আলো সার্বিক গ্রাম উন্নয়ন সমবায় সমিতি লিঃ**
**Ashar Alo Sarbik Gram Unnayan Samabay Samity Ltd.** *(English spelling to be confirmed by the owner — OQ-01)*

Ashar Alo is a microfinance cooperative (সমবায় সমিতি). It is a **separate business** from Howlader Electronics, with its own branches, field staff, members and loans. It shares the owner and the technical platform of the Howlader Field Operations System (FOS), but **no data**.

This repository is the **Flutter field app** for Ashar Alo staff (Android first, offline-first, Bangla by default, English as the second language), together with the product documents in `docs/`. CI builds a downloadable APK on every merge to `main` (GitHub Releases, `v<version>-build.<n>`).

## The product in one picture

```
 Ashar Alo field staff / managers       Ashar Alo admins / owner
 ┌─────────────────────┐                ┌───────────────────────────────────────┐
 │ ashar-alo app       │                │ admin-web                             │
 │ (this repo, Flutter)│                │  sidebar → "মাইক্রোফাইন্যান্স" menu      │
 └─────────┬───────────┘                └──────────────┬────────────────────────┘
           │ /api/v1/mf/* (MF token, aud=mf)            │ /api/v1/mf/*
           ▼                                            ▼
 ┌─────────────────────────────────────────────────────────────────────────┐
 │ field-api — module `microfinance` (own mf_* collections, users, roles,  │
 │ permissions, flags, settings, audit, change feed); no ERP for Ashar Alo │
 └─────────────────────────────────────────────────────────────────────────┘
```

- **No ERP.** Members and loans are entered in admin-web; field-api is the money truth. A collection is official only once field-api accepted it; until then the app shows "ফোনে আছে · সিঙ্ক হয়নি".
- **Isolation.** The app calls only `/api/v1/mf/*` with an MF token; it never reads or shows Howlader data.
- **Scope.** A user works only with members of their assigned branches; the server enforces it.
- **Contract.** The app is generated against field-api's `openapi.yaml` **1.104.0** (`contract/openapi.yaml`, MF tags only → `packages/mf_api_client`).

## What the app does (v0.13)

Design: v2 "খাতা ও আলো" (`docs/03-design-guide.md`) — warm paper, pine and marigold, ledger rows and sheets, a floating dock (আজ · গ্রাহক · **আদায়** · খাতা · আরও). Everything works offline from the phone's database and syncs through an outbox; nothing unsynced is ever deleted.

| Area | What a field officer gets |
|---|---|
| **আজ (Today)** | Sunrise dial of today's collection vs the day's লক্ষ্য, due / promised / arrears counts, কথা রাখেননি follow-ups, duty card, notices, problems, shortcuts |
| **গ্রাহক (Members)** | Search and filters, member page (loans, instalments, history, guarantor, contact, risk grade), location pin with GPS fix grade, address history |
| **আদায় (Collect)** | Offline collection with receipt, method, photo, GPS; official only after the server answers |
| **খাতা (Ledgers)** | Collection sheet by samity, arrears list, instalment planner (no interest), member statement (shareable image), today's receipts |
| **আজকের রুট** | Today's due members nearest first (on duty only), with navigation and collect |
| **Promises, visits, notes** | প্রতিশ্রুতি with follow-up cycles, visits with outcome, notes |
| **Duty / attendance** | Work-in / work-out with selfie and GPS, breaks (location pauses), leave, calendar, my month, performance |
| **Location** | Only on duty, always visible (chip + notification), precise-location gate, battery guide per phone brand; nothing read off duty |
| **Map** | Members map with the office's map provider (`GET /mf/maps/config`, OSM fallback), cached tiles, offline area download when the office allows it |
| **Notices / notifications, settings, sync centre** | Acknowledged notices, problems list, language (bn / en), light / dark theme |

**Office section** (under "আরও", only for holders of an office key; online only): today's numbers, inbox, staff on duty (list and map, with fix time and grade), কথা রাখেননি without follow-up, pin approvals, collection conflicts, today's collections in labelled groups (posted / waiting / problem / voided — never one total). Each list is gated by its own `mf.*` key and module flag.

## Build and run

Flutter (Dart 3) with Riverpod, go_router, drift (encrypted SQLite) and flutter_map.

```bash
make check        # l10n, permission and boundary checks + flutter analyze
flutter test --exclude-tags screenshots
make screenshots  # regenerate the golden screenshots (test/screenshots/goldens)
make apk-demo     # demo build: no server, demo data on the phone
make apk-live     # live build against the owner's test server (config/live.env, public values only)
```

**Demo logins** (demo build): `01712345678` field officer, `01712345679` branch manager (office keys); password `demo1234`.

Secrets never go in the repo: `.env.*` files are git-ignored (`.env.example` names only); signing keys and `google-services.json` live in CI secrets.

## Documents

| File | Content |
|---|---|
| `CLAUDE.md` | Rules for AI agents working in this repo |
| `docs/01-system-analysis.md` | Business, actors, scope in/out, risks |
| `docs/02-requirements.md` | FR-MF-xxx functional requirements, NFRs, roles, permission catalog, flags, settings |
| `docs/03-design-guide.md` | Design system v2 "খাতা ও আলো", components, patterns, glossary |
| `docs/04-architecture.md` | App architecture, features, sync engine, isolation, maps |
| `docs/05-data-model.md` | Mongo `mf_*` collections and app local tables |
| `docs/06-api-contract-outline.md` | `/api/v1/mf/...` endpoints |
| `docs/07-admin-web-scope.md` | Microfinance pages in admin-web, and what the app does instead |
| `docs/08-decisions.md` | ADR-MF-xxx decisions |
| `docs/09-roadmap.md` | Phases, status and device checks |
| `docs/10-open-questions.md` | Questions for the owner, each with a proposed default |
| `docs/CHANGELOG.md` | Every change, newest first |

## Related repositories
- `field-api` — backend and API contract owner (`docs/openapi.yaml`), module `microfinance`.
- `admin-web` — admin panel with the Microfinance menu.
- `staff-app` — Howlader field app; this app's code started as a copy of it and has its own design and features since.
