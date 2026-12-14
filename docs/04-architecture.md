# 04 — Architecture (Ashar Alo)

Three parts: the **field-api module `microfinance`** (backend, money truth, contract), the **Microfinance menu in admin-web**, and the **ashar-alo Flutter app** (this repo). Howlader architecture docs (`field-api/docs/04-architecture.md`, `staff-app/docs/04-architecture.md`, `admin-web/docs/04-architecture.md`) apply unless this file says otherwise.

## 1. Context

```
                 ┌─────────────────────────── field-api (one deployment) ───────────────────────────┐
 staff-app ────► │ /api/v1/*      Howlader modules (aud=fos)  ── erp-gateway ──► Laravel ERP          │
 admin-web ────► │                                                                                  │
   │             │ /api/v1/mf/*   module `microfinance` (aud=mf) — no ERP                           │
   │ (MF menu) ─►│                 ├─ uses core/* only (jwt, crypto, jobs, outbox, storage, push,   │
 ashar-alo ────► │                 │   idempotency, change feed, time, money, geo)                  │
                 │                 └─ Mongo connection useDb('ashar_alo') → mf_* collections        │
                 └──────────────────────────────────────────────────────────────────────────────────┘
                        MongoDB Atlas cluster: db `field` (Howlader) · db `ashar_alo` (MF)
                        Object storage / Cloudinary: prefix `mf/` · FCM: Android app bd.asharalo.field
```

## 2. field-api module design

### 2.1 Why one module (not a second service)
The owner wants the data in field-api's existing MongoDB and one admin panel. One module keeps deployment, auth primitives, jobs and push in one place, while isolation is enforced by token audience, a separate database, separate collections and lint rules (ADR-MF-002). If MF ever needs its own service, the module boundary (routes under `/mf`, `dependsOn: []`, own DB) makes extraction a move, not a rewrite.

### 2.2 Internal layout (sub-folders of one module, same layering as every module)

```
src/modules/microfinance/
├── manifest.ts            # tenant 'mf', flag module.microfinance (existing lock), permissions mf.*, settings mf.*, jobs, syncEntities
├── index.ts               # exports nothing to Howlader modules (only types for the app bootstrap)
├── README.md
├── routes.ts              # mounts sub-plugins under /mf; audience guard + gate on every route
├── shared/                # mf connection (useDb), mfScope (branch filter), mfCan (MF RBAC), mfAudit, mfChangefeed, mfSettings, mfFlags
├── identity/              # mf_users, mf_sessions, mf_login_attempts, mf_devices, mf_tracking_tokens; login, refresh, exchange, me
├── rbac/                  # catalog (from manifest), mf_permission_overrides, effective()
├── branches/              # mf_branches CRUD
├── settings/              # mf_settings, mf_holidays, mf_shifts, mf_feature_flags
├── customers/             # mf_customers, mf_customer_history, mf_pin_proposals; domain/payState.ts, domain/duplicates.ts
├── loans/                 # mf_loans, mf_loan_adjustments; domain/outstanding.ts, domain/schedule.ts
├── collections/           # mf_collections, mf_receipt_blocks; domain/flags.ts, domain/lifecycle.ts
├── visits/                # mf_visits, mf_notes, mf_contact_attempts
├── promises/              # mf_promises; domain/evaluate.ts, domain/cycle.ts (ported from promises module, MF data)
├── attendance/            # mf_attendance_events, mf_attendance_days, mf_leave_requests
├── location/              # mf_location_points (time-series), mf_location_latest, mf_location_states, mf_tracking_incidents
├── media/                 # mf_media (presign, confirm, signed GET; storage prefix mf/)
├── notifications/         # mf_notifications, mf_push_tokens, mf_notices
├── inbox/                 # mf_inbox_items
├── reports/               # dashboard, portfolio, collections, staff; mf_portfolio_snapshots, mf_exports
├── audit/                 # mf_audit_logs (hash chain)
├── sync/                  # mf_sync_changes, mf_device_sync_state; bootstrap, pull, push dispatcher
└── __tests__/             # domain unit, route integration, isolation suite
```
Each sub-folder has `routes.ts · schemas.ts (zod) · service.ts · repository.ts · models/ · domain/`. Sub-folders talk to each other through their `service.ts` exports inside the module (one module, one team); the dependency-cruiser rule forbids any import from or to Howlader modules (FR-MF-015).

Why copy Howlader logic instead of calling Howlader modules (e.g. promises evaluation, attendance rules): those modules read Howlader collections and ERP payments; calling them would couple MF to Howlader data. Pure domain functions that are business-agnostic (stop detection, geo filters, late classification, promise cycle state machine) are **moved to `src/shared/domain/`** in roadmap PR A1 and imported by both, so rules stay identical without data coupling.

### 2.3 Request pipeline for `/api/v1/mf/*`
```
version gate (X-Client ashar-alo/x.y.z vs mf.app.minVersion; admin-web exempt)
 → mfAuth: verify JWT, require aud=mf (else 401 TOKEN_AUDIENCE_MISMATCH), load mf_users (active), session live
 → gate: module.microfinance ON (Howlader flags) and the route's mf.module.* sub-flag ON (mf_feature_flags, branch-aware)
 → requireMfPermission('mf.x')  (mf RBAC, 60 s cache)
 → zod validation
 → service (mfScope.branchFilter(user) on every customer-linked query → 404 out of scope)
 → transaction on the MF connection: business write + mf_audit_logs + mf_sync_changes (+ outbox row for side effects)
```
Howlader routes get the mirror check in `core/http` auth: `aud` must be `fos` (or absent on legacy tokens).

### 2.4 Jobs (worker / cron ticks, Asia/Dhaka)
| Job | Schedule | Does |
|---|---|---|
| `mf.promises.evaluate` | 00:30 daily | FR-MF-122/123 |
| `mf.promises.reminders` | `mf.promises.reminderTime` daily | FCM backup reminders |
| `mf.attendance.auto-close` | every 10 min | FR-MF-163 |
| `mf.attendance.finalize-day` | 00:15 daily | absences, month summary |
| `mf.loans.integrity` | 02:30 daily | FR-MF-078 |
| `mf.reports.snapshot` | 23:50 daily | FR-MF-201 portfolio snapshot |
| `mf.tracking.watchdog` | every 3 min | FR-MF-173 |
| `mf.media.cleanup` / `mf.exports.expire` | daily | retention |
All are registered by the MF manifest, run only when `module.microfinance` is on, and respect the cron time budget of ADR-058.

### 2.5 Money (ADR-MF-004)
- Loan outstanding is **derived** state stored for speed: `opening + Σadjustments − Σcounted collections`; every write that changes a term updates `mf_loans.outstandingPoisha`, `paidPoisha`, `lastCollectionAt`, `status` (paid_off) in the same transaction (optimistic `version`).
- Collections are accepted even when they make outstanding negative (overpaid flag) or arrive for a closed loan (conflict): never dropped (ADR-018 carried over).
- No floats; `core/money` helpers; amount in words in clients only.

## 3. Tenancy and isolation (ADR-MF-002, ADR-MF-003)

| Layer | Howlader | Ashar Alo | Guard |
|---|---|---|---|
| Identity | `users`, `sessions`, `devices` | `mf_users`, `mf_sessions`, `mf_devices` | separate collections; a person in both has two accounts |
| Token | `aud: fos` | `aud: mf`, `biz: ashar_alo` | audience check in both pipelines (FR-MF-011) |
| Permissions | Howlader catalog | `mf.*` catalog | CI check: no cross use; Howlader SA never holds `mf.*` |
| Flags | `feature_flags` (`module.microfinance` master) | `mf_feature_flags` | MF sub-flags only evaluated for MF |
| Settings | `settings` (+ `microfinance.legal*`) | `mf_settings` | |
| Data | db `field` | db `ashar_alo`, `mf_*` | separate connection; no cross-db `$lookup` |
| Change feed | `sync_changes` | `mf_sync_changes` | separate counters, separate endpoints |
| Audit | `audit_logs` | `mf_audit_logs` | |
| Media | storage keys `…` | storage keys `mf/…`, Cloudinary folder `ashar-alo/` | presign checks media owner tenant |
| Push | Android app `bd.howlader.staff_app` | `bd.asharalo.field` | MF tokens in `mf_push_tokens` only |
| Search | Howlader search module | MF search inside module | |
| Code | Howlader modules | `src/modules/microfinance/**` | dependency-cruiser both directions |

**Linked admin (token exchange):** admin-web holds a Howlader session; when the user opens the Microfinance menu it calls `POST /mf/auth/exchange` with the Howlader access token. field-api verifies it (aud fos), finds `mf_users.linkedFosUserId = sub` (active, linkable role) and returns an MF token pair (refresh cookie `mf_rt`). The Howlader token never works on `/mf/*` by itself, and the MF token never works on Howlader routes. Linking is set only by an `mf_super_admin` with the Howlader user's id, audited in both audit logs.

**Shared infrastructure rows:** `jobs`, `outbox` and `migrations_changelog` are core technical collections; MF rows in them hold only ids and job names, never personal data (reviewed in the isolation suite). `idempotency_records` for MF live in `mf_idempotency_records` (core helper takes a model parameter).

## 4. App architecture (ashar-alo)

### 4.1 Stack (same as staff-app; versions pinned at copy time)
Flutter stable / Dart 3 · Riverpod 3 · go_router · drift + SQLite3MultipleCiphers · dio · freezed/json · workmanager · native foreground location service (Kotlin, ported) · flutter_map + marker cluster + tile cache · camera + image (isolate compress/watermark) · firebase_messaging + flutter_local_notifications · flutter_secure_storage · local_auth · uuid v7 · intl ARB (bn, en) · Patrol + flutter_test + mocktail · custom_lint package `mf_lints`.

### 4.2 Layering (unchanged)
presentation → application (use cases) → domain (pure rules: payState, outstandingEstimate, receiptNo, promiseCycle, dutyGuard) → data (drift DAOs, repositories, sync handlers). UI never calls the network; online-only exceptions listed in ADR-MF-011.

### 4.3 Features (`lib/features/<name>/`, list in `lib/app/features.dart`)
| Feature | Flag | Permissions | Local tables | Push mutation types |
|---|---|---|---|---|
| `auth` | — | — | secure storage | — |
| `onboarding` | — | — | `consents` | — |
| `home` (Today) | — | — | — | — |
| `customers` | `mf.module.customers` | `mf.customer.view`, `mf.customer.create`, `mf.customer.phone.manage` | `customers`, `customer_phones` | `customer_phone` |
| `loans` | `mf.module.customers` | `mf.loan.view` | `loans`, `instalment_lines` | — |
| `pins` | `mf.module.customers` | `mf.pin.propose`, `mf.pin.approve` | `pin_proposals` | `pin_proposal` |
| `collections` | `mf.module.collections` | `mf.collection.record`, `mf.collection.view` | `collections`, `receipt_blocks` | `collection` |
| `visits` | `mf.module.visits` | `mf.visit.record`, `mf.visit.view`, `mf.note.create` | `visits`, `notes`, `contact_attempts` | `visit`, `visit_checkout`, `note`, `contact_attempt` |
| `promises` | `mf.module.promises` | `mf.promise.create`, `mf.promise.view` | `promises` | `promise`, `promise_cancel` |
| `attendance` | `mf.module.attendance` | `mf.attendance.record`, `mf.leave.request` | `attendance_events`, `attendance_days` | `attendance_event` |
| `location` | `mf.module.location` | — (on duty) | `location_queue`, `location_state_queue` | (batch HTTP) |
| `map` | `mf.module.customers` | `mf.customer.view` | tile cache | — |
| `notifications` | `mf.module.notifications` | — | `notifications`, `notices` | `notice_ack` |
| `media` | — | — | `media_queue` | (HTTP upload) |
| `reports` | `mf.module.reports` | — | `kv` cache | — |
| `admin` | — (each list its own: `mf.module.reports`, `.inbox`, `.location`, `.promises`, `.customers`, `.collections`; ADR-MF-023) | office keys (FR-MF-307) | none (online) | — |
| `sync` | — | — | `outbox`, `sync_state`, `id_map` | — |
| `settings` | — | — | `kv_settings` | — |

Removed from the staff-app copy: `cash` (until OQ-10), `tags`, `handovers`, `cowork`, `hr`, `places`, `prospects`, `requests`, `tasks`, ERP-specific parts of `customers` (plans/invoices/returned plans/ERP payments/fresh ERP pull), `performance` ERP figures.

### 4.4 Folder tree
```
ashar-alo/
├── CLAUDE.md · README.md · pubspec.yaml · analysis_options.yaml · l10n.yaml · Makefile
├── .env.example · config/live.env (public: MF_API_BASE_URL, APP_ENV=live, BUSINESS=ashar_alo)
├── .github/workflows/ci.yml          # check + APK + GitHub Release on main (§8)
├── android/                          # app id bd.asharalo.field, native tracking service (Kotlin), network security config
├── assets/ fonts/ (Inter, NotoSansBengali) · images/ (logo, splash)
├── docs/ 01…10 · CHANGELOG.md · design-tokens.json (shared v1.4 + aa brand)
├── packages/ mf_api_client/ (generated, MF tags only) · mf_lints/
├── tool/ gen_api.sh · check_permissions.dart · check_l10n.dart · make_release_keystore.sh
├── integration_test/journeys/ (Patrol: login→sync, collect offline→sync, visit+promise, pin, duty day)
├── test/
└── lib/ main.dart · app/ (features.dart, router.dart, bootstrap.dart) · core/ (config, db, network, sync, auth, permissions, flags,
        location, media, notifications, time, format, device, theme, ui) · features/ · l10n/ (app_bn.arb, app_en.arb)
```

### 4.5 Write path (Record Collection, unchanged design)
```
RecordCollection(input):
  validate (amount > 0, method, txn regex, loan active on phone or warn)
  key = uuidv7()                         // ONCE
  receiptNo = receiptBlocks.next()
  geo = location.currentFix(20 s)        // required when mf.tracking.requireLocationForActions
  DB tx: insert collections(clientId=key, status='queued', …)
         insert outbox(mutationId=key, entity='collection', op='create', payload, dependsOn=[visitClientId?])
         update loans.local_unsynced_paid_poisha += amount
  syncEngine.kick(reason: 'money')
```

## 5. Sync protocol (MF)

### 5.1 Endpoints
`GET /mf/sync/bootstrap?cursor` (paged snapshot by entity stage) · `GET /mf/sync/pull?cursor&limit` · `POST /mf/sync/push` (≤ 50 mutations). Response envelope identical to Howlader (`changes[]`, `nextCursor`, `hasMore`, `serverTime`, `permissions`, `flags`, `settings`, `me`).

### 5.2 Pull entities (MF change feed)
| Entity | Scope / fan-out | Notes |
|---|---|---|
| `customer` | branch fan-out (or assignee under `assigned`) | NID masked per user; includes phones, pin, payState, promiseCycle, activity this month |
| `loan` | branch fan-out | includes outstanding, status, plan, instalment lines (derived), adjustments summary |
| `collection` | own + branch 60 days | status changes (voided, conflict, resolved) |
| `visit` | own + last 5 per customer | |
| `note` | last 20 per customer | |
| `promise` | branch fan-out | status, follow-ups |
| `pin_proposal` | own + approvers' branch | decisions |
| `attendance_day` | own | from 1st of previous month on bootstrap |
| `notice` | targeted users | |
| `notification` | own | |
| `branch` | user's branches | name, code, map point |
| `staff` | colleagues of user's branches | names/codes only (for "who did it") |
| `shift`, `holiday` | user's branches | |
| tombstones | scope removals | applied after own pending mutations for that customer are done |

### 5.3 Push mutation types
`collection` (create) · `visit` (create) · `visit_checkout` · `note` · `promise` (create, incl. `followUpOf`) · `promise_cancel` · `pin_proposal` · `customer_phone` (add/remove) · `contact_attempt` · `attendance_event` · `attendance_selfie` (link media) · `media_link` (attach photo to visit/collection/pin) · `notice_ack` · `leave_request` (online-preferred, queued allowed). Results `applied | replayed | conflict | rejected` with `entityId`.

### 5.4 Online-only actions (ADR-MF-011)
Login, exchange, password change, device approval wait, customer create/edit (office), loan create/adjust, void/resolve, pin approve, admin tab screens, reports, sessions list, leave decisions. Each shows "ইন্টারনেট প্রয়োজন" when offline.

## 6. Offline engine specifics
Same as staff-app §5 (outbox FIFO with `dependsOn`, backoff with jitter, media queue independent, conflict display, `deviceState` on push/pull). MF-specific: the phone's **estimated outstanding** = server `loan.outstandingPoisha` − Σ local collections not yet `applied`; shown with "আনুমানিক" until the next pull brings the server value (CLAUDE.md §2.5).

## 7. admin-web integration (summary; pages in `07-admin-web-scope.md`)
- Features `mf-*` under `src/features/` (`mf-session`, `mf-dashboard`, `mf-branches`, `mf-users`, `mf-customers`, `mf-loans`, `mf-collections`, `mf-visits`, `mf-promises`, `mf-pins`, `mf-attendance`, `mf-tracking`, `mf-reports`, `mf-inbox`, `mf-notices`, `mf-audit`, `mf-settings`), registered in `src/app/features.ts`; routes under `src/app/(shell)/mf/...`; one `SectionDef` `microfinance` in `src/app/navigation.ts` (new `NavGroup` `'business'`, additive).
- `mf-session` owns the MF token (memory), the exchange call, the MF typed client (`openapi-fetch` with MF paths), MF permission snapshot (`GET /mf/auth/me`) and MF flags; other `mf-*` features read them through its `index.ts`.
- Generated types: same `pnpm gen:api` from the pinned openapi; MF schemas prefixed `Mf…`.
- CSP: no new hosts (same API origin).

## 8. Build, CI and distribution (app)
- CI (`.github/workflows/ci.yml`, copied from staff-app and adapted): job `check` (pub get, build_runner, gen-l10n, check_l10n, check_permissions, analyze, test) on every PR; job `apk` on main, on "Run workflow", and on PRs touching build files: decode `AA_KEYSTORE_B64`, write `GOOGLE_SERVICES_JSON` (must contain package `bd.asharalo.field`), `flutter build apk --release --dart-define-from-file=config/live.env --build-number=$run_number`, Kotlin unit tests of the tracking rules, upload artifact `ashar-alo-live-apk`, and on main publish a GitHub Release `v<version>+<run>` with `ashar-alo-<version>-<run>.apk` so the owner downloads it without logging in to Actions.
- Secrets: `AA_KEYSTORE_B64`, `AA_KEYSTORE_PASSWORD`, `AA_KEY_ALIAS`, `AA_KEY_PASSWORD`, `GOOGLE_SERVICES_JSON`. Main refuses to publish without the release key (lesson ADR-M26).
- Flavors: `live` (default CI), `demo` (in-memory fake API with sample Ashar Alo data for screenshots and offline demos), `dev`.

## 9. Upstream (staff-app) tracking (ADR-MF-010)
- The app is created by copying `staff-app` at a pinned commit (recorded in `docs/CHANGELOG.md` and Settings → About), renaming packages (`staff_app` → `ashar_alo`), deleting excluded features, and replacing the API layer with `mf_api_client`.
- `docs/upstream-ports.md` (created in MF-3) lists staff-app fixes after the pin with decision *ported / not relevant / later*; reviewed at the start of every MF phase.
- Extracting a shared Dart package (`field_core`: sync engine, db base, location engine, media queue, theme base) is a later option (OQ-29), not v1.
