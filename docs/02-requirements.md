# 02 — Requirements (Ashar Alo microfinance)

> This file is the catalog for the Ashar Alo microfinance product across **three repos**. When implementation starts, every `FR-MF-*` row with repo `A` is copied into field-api's master catalog `docs/02-requirements.md §4.17` (same IDs), and admin-web/staff-app conventions apply. Until then this file is the single definition.

## 1. Conventions

- **ID format:** `FR-MF-NNN` functional, `NFR-MF-<AREA>-NNN` non-functional. IDs are never reused; dropped items stay with status `dropped`. Ranges: 001–019 platform · 020–039 identity/branches · 040–059 customers · 060–069 loans · 070–099 collections · 100–119 visits/notes · 120–139 promises · 140–159 pins · 160–169 attendance · 170–179 location · 180–199 sync/notifications · 200–229 dashboard/reports/inbox/search/audit · 300–349 app-only · 400–449 admin-web-only.
- `FR-MF-001` and `FR-MF-002` already exist in field-api's master catalog (reserved module); they are amended here, not renumbered.
- **Status:** `active` (from the owner's brief 2026-12-03, to be built) · `proposed` (added by this spec or "later" — the owner approves or drops) · `done` · `dropped`.
- **Phase:** see `09-roadmap.md` (MF-1 … MF-8).
- **Repos:** `A` field-api (module `microfinance`) · `W` admin-web (Microfinance menu) · `M` ashar-alo app (this repo).
- **Test:** U unit · I integration (API + Mongo) · E e2e (Playwright / Patrol) · D manual device checklist.
- **Time:** every date rule in **Asia/Dhaka**; "today" = Dhaka calendar date.
- **Money:** integer **poisha** in storage and API (`…Poisha`); display `৳` with Bangla or Latin digits and Indian grouping.
- **"In scope"** for a user = the customer's `branchId` is one of the user's MF `branchIds` (all MF branches for `mf_super_admin` / `mf_area_manager`). Out of scope → **404**.

## 2. Roles (MF catalog, separate from Howlader roles)

| Role key | Description | Scope |
|---|---|---|
| `mf_super_admin` | Owner / head office of Ashar Alo | Every MF branch, present and future. Holds every `mf.*` key. At least one active must exist (FR-MF-031). |
| `mf_area_manager` | Second-highest admin ("secretary") | Every MF branch. Never `mf.user.manage`, `mf.rbac.manage`, `mf.flag.manage`, `mf.settings.manage`, `mf.branch.manage` (`neverFor`). |
| `mf_branch_manager` | Manages one or more MF branches | `branchIds[]` |
| `mf_field_staff` | Field officer: duty, visits, collections, promises, pins | `branchIds[]` (one or more) |
| `mf_viewer` | Read-only (accountant, auditor) | `branchIds[]` or all |

A user has exactly one MF role and one or more MF `branchIds`. `branchIds[0]` is the home branch (where the user's own records such as attendance belong). Howlader roles (`super_admin` etc.) grant **nothing** in MF and MF roles grant nothing in Howlader (FR-MF-011).

## 3. Feature flags

Master switch (existing, Howlader flag registry): `module.microfinance` — locked until `microfinance.legalApproved = true` (FR-MF-001). When OFF every `/api/v1/mf/*` route answers `403 FEATURE_DISABLED` and admin-web hides the menu.

MF sub-flags live in the MF flag registry (`mf_feature_flags`), default OFF in the manifest, per-branch override, toggled with `mf.flag.manage`:

| Flag | Covers | Released in |
|---|---|---|
| `mf.module.customers` | customers, loans, pins | MF-2 |
| `mf.module.collections` | collections, receipts | MF-4 |
| `mf.module.visits` | visits, notes, contact attempts | MF-5 |
| `mf.module.promises` | promises, reminders, broken list | MF-5 |
| `mf.module.attendance` | duty, attendance, leave | MF-6 |
| `mf.module.location` | on-duty tracking, live map, routes, tracking health | MF-6 |
| `mf.module.notifications` | push, notification centre, notices | MF-7 |
| `mf.module.reports` | dashboard, reports, exports | MF-7 |
| `mf.module.inbox` | needs-attention inbox | MF-7 |
| `mf.module.cash` | cash in hand, deposits (proposed, OQ-10) | later |

## 4. MF permission catalog (single source of truth for `mf.*`)

Defaults: SA = mf_super_admin, AM = mf_area_manager, BM = mf_branch_manager, FS = mf_field_staff, VW = mf_viewer. ● granted by default · ○ not granted (toggleable by override) · — never (`neverFor`).

| Key | Meaning | SA | AM | BM | FS | VW |
|---|---|---|---|---|---|---|
| `mf.user.view` | List/view MF users in scope | ● | ● | ● | ○ | ● |
| `mf.user.manage` | Create/edit/deactivate MF users, assign branches, reset password (only SA manages SA/AM/BM) | ● | — | ○ | ○ | ○ |
| `mf.rbac.view` | View MF roles, overrides, effective permissions | ● | ● | ● | ○ | ○ |
| `mf.rbac.manage` | Change MF branch/user permission overrides | ● | — | ○ | ○ | ○ |
| `mf.branch.view` | View MF branches | ● | ● | ● | ● | ● |
| `mf.branch.manage` | Create/edit/deactivate MF branches, set branch map point | ● | — | ○ | ○ | ○ |
| `mf.settings.manage` | MF settings, shifts, holidays | ● | — | ○ | ○ | ○ |
| `mf.flag.manage` | Toggle MF sub-flags (global / per branch) | ● | — | ○ | ○ | ○ |
| `mf.device.manage` | View MF devices, approve/unbind, revoke sessions | ● | ● | ● | ○ | ○ |
| `mf.customer.view` | View customers in scope (list, detail, timeline) | ● | ● | ● | ● | ● |
| `mf.customer.create` | Create a customer (with first loan) | ● | ● | ● | ○ | ○ |
| `mf.customer.edit` | Edit customer fields, transfer branch (transfer: SA/AM only by scope) | ● | ● | ● | ○ | ○ |
| `mf.customer.nid.view` | See the full NID number (others see last 4 digits) | ● | ● | ● | ○ | ○ |
| `mf.customer.phone.manage` | Add/remove extra phone numbers of a customer | ● | ● | ● | ● | ○ |
| `mf.customer.export` | Export customer/loan lists | ● | ● | ○ | ○ | ○ |
| `mf.customer.import` | Bulk import customers + loans (proposed, OQ-25) | ● | ○ | ○ | ○ | ○ |
| `mf.loan.view` | View loans and their history | ● | ● | ● | ● | ● |
| `mf.loan.manage` | Create a loan for an existing customer; edit loan dates, instalment plan, note | ● | ● | ● | ○ | ○ |
| `mf.loan.adjust` | Adjust the receivable (+/−) with reason; close, write off, reopen a loan | ● | ○ | ○ | ○ | ○ |
| `mf.pin.propose` | Propose a customer pin from the app | ● | ● | ● | ● | ○ |
| `mf.pin.approve` | Approve/reject pin proposals; set or delete a pin on the map | ● | ● | ● | ○ | ○ |
| `mf.collection.record` | Record a field collection | ● | ● | ● | ● | ○ |
| `mf.collection.view` | View collections in scope | ● | ● | ● | ● | ● |
| `mf.collection.void` | Void a collection with reason (restores outstanding) | ● | ● | ● | ○ | ○ |
| `mf.collection.resolve` | Resolve collection conflicts | ● | ● | ● | ○ | ○ |
| `mf.visit.record` | Check in / out at a customer | ● | ● | ● | ● | ○ |
| `mf.visit.view` | View visits in scope | ● | ● | ● | ● | ● |
| `mf.note.create` | Add notes on a customer | ● | ● | ● | ● | ○ |
| `mf.note.view` | View notes in scope | ● | ● | ● | ● | ● |
| `mf.promise.create` | Record / cancel / follow up a promise-to-pay | ● | ● | ● | ● | ○ |
| `mf.promise.view` | View promises in scope | ● | ● | ● | ● | ● |
| `mf.place.view` | See places (shop, mosque, market) on the map | ● | ● | ● | ● | ● |
| `mf.place.create` | Add a place and edit your own | ● | ● | ● | ● | ○ |
| `mf.place.manage` | Edit, move or remove any place | ● | ● | ● | ○ | ○ |
| `mf.samity.view` | See samities and each member's samity; filter members by samity | ● | ● | ● | ● | ● |
| `mf.samity.manage` | Create, edit, close samities of the branches in scope (admin-web) | ● | ● | ● | — | ○ |
| `mf.attendance.record` | Own work-in/out and breaks | ○ | ○ | ○ | ● | ○ |
| `mf.attendance.view` | View attendance of others in scope | ● | ● | ● | ○ | ● |
| `mf.attendance.manage` | Corrections, leave decisions, shift assignment, day override | ● | ● | ● | ○ | ○ |
| `mf.attendance.exempt` | Does not do attendance (hidden in app, never counted) | ● | ● | ○ | ○ | ○ |
| `mf.leave.request` | Request leave | ○ | ○ | ○ | ● | ○ |
| `mf.location.view` | Latest location map and tracking health | ● | ● | ● | ○ | ○ |
| `mf.location.history.view` | Route history and stops | ● | ● | ● | ○ | ○ |
| `mf.report.view` | Dashboard and reports in scope | ● | ● | ● | ○ | ● |
| `mf.report.export` | Export reports (CSV/XLSX/PDF) | ● | ● | ● | ○ | ○ |
| `mf.inbox.view` | Needs-attention inbox | ● | ● | ● | ○ | ○ |
| `mf.notice.broadcast` | Send notices to MF staff in scope | ● | ● | ● | ○ | ○ |
| `mf.audit.view` | MF audit log in scope | ● | ● | ○ | ○ | ● |
| `mf.media.delete` | Delete old photos (typed confirmation; row kept as log) | ● | ○ | ○ | ○ | ○ |
| `mf.cash.view` | Cash in hand (own for FS) — proposed (OQ-10) | ● | ● | ● | ● | ● |
| `mf.cash.deposit.record` | Record a deposit to the branch — proposed | ● | ● | ● | ● | ○ |
| `mf.cash.deposit.verify` | Verify/reject deposits — proposed | ● | ● | ● | ○ | ○ |

Rules:
- Every `mf.*` key is declared once, in field-api's `microfinance` manifest, with `tenant: 'mf'`. CI (`pnpm check:permissions`) fails if an `mf.*` key is used by a Howlader module or a Howlader key by `microfinance`.
- Evaluation is the Howlader algorithm (user override → branch override for the user's role, deny wins → role default; `neverFor` first) run on MF data (`mf_permission_overrides`), cached 60 s, invalidated by `mf.rbac.changed`.
- The reserved Howlader keys `microfinance.view` / `microfinance.manage` stay reserved and never granted; Howlader `super_admin`'s implicit "all keys" never includes `mf.*`.
- Self-service needs no key: own profile, own password, own sessions, own notifications.

## 5. Admin-editable settings (MF settings registry, `mf.settings.manage`)

Every rule below is a typed MF setting (org-wide, optionally per branch where marked **B**), validated on write, audited with before/after, delivered to phones in the sync pull (`settings` subset). Defaults are proposals; open ones are in `10-open-questions.md`.

| Key | Type | Default | B | Used by |
|---|---|---|---|---|
| `mf.org.nameBn` / `mf.org.nameEn` | string | "আশার আলো সার্বিক গ্রাম উন্নয়ন সমবায় সমিতি লিঃ" / "Ashar Alo Sarbik Gram Unnayan Samabay Samity Ltd." | | receipts, reports, app header |
| `mf.org.registrationNo` | string | "" (OQ-02) | | receipts, reports |
| `mf.org.hotline` | string | "" | | receipts |
| `mf.customers.staffVisibility` | `branch` \| `assigned` | `branch` | ● | FR-MF-052 |
| `mf.customers.samityRequired` | bool | false | ● | FR-MF-230 (a member needs a samity; app: only with a member-create form) |
| `mf.customers.nidMask` | bool | true | | FR-MF-048 |
| `mf.customers.nidRequired` | bool | true | | FR-MF-040 |
| `mf.auth.linkableRoles` | list | `mf_super_admin, mf_area_manager, mf_viewer` | | FR-MF-021 |
| `mf.loans.maxActivePerCustomer` | int | 1 (OQ-08) | | FR-MF-065 |
| `mf.loans.skipHolidays` | bool | false | | FR-MF-062 |
| `mf.collections.verification` | bool | false (OQ-11) | | FR-MF-073 |
| `mf.customers.photoEnabled` | bool | false (OQ-15) | | FR-MF-049 |
| `mf.customers.staffPinApproval` | `when_missing` \| `always` | `when_missing` | ● | FR-MF-141 |
| `mf.customers.pinMaxAccuracyM` | int | 30 | | FR-MF-140 |
| `mf.loans.numberFormat` | string | `{BRANCH}-{YY}-{SEQ5}` | | FR-MF-066 |
| `mf.loans.instalmentPlanEnabled` | bool | true (OQ-03) | | FR-MF-062 |
| `mf.loans.maturedGraceDays` | int | 0 | | FR-MF-047 |
| `mf.collections.methods` | list | `cash, bkash, nagad, rocket, bank_transfer` | | FR-MF-070 |
| `mf.collections.photoRequiredAbovePoisha` | int | 0 (off) | ● | FR-MF-070 |
| `mf.collections.receiptPrefix` | string | `AA` | | FR-MF-071 |
| `mf.collections.overpayMode` | `accept_flag` \| `warn_block` | `accept_flag` | | FR-MF-076 |
| `mf.collections.largeAmountWarnPoisha` | int | 5,000,000 (৳50,000) | ● | FR-MF-077 |
| `mf.collections.staffVoidMinutes` | int | 0 (off: staff cannot withdraw) | | FR-MF-075 |
| `mf.geofenceRadiusM` | int | 300 | | FR-MF-077, FR-MF-101 |
| `mf.visits.outcomes` | list | see FR-MF-102 | | FR-MF-102 |
| `mf.promises.maxDaysAhead` | int | 60 | | FR-MF-120 |
| `mf.promises.graceDays` | int | 0 | | FR-MF-122 |
| `mf.promises.reminderTime` | `HH:mm` | `09:00` | | FR-MF-121 |
| `mf.attendance.defaultShift` | object | 09:00–17:00, weekly off Friday, late grace 15, break limit 60 (OQ-21) | ● | FR-MF-160..162 |
| `mf.attendance.selfieEvents` | list | `work_in, work_out` | | FR-MF-160 |
| `mf.attendance.autoCloseAfterMin` | int | 180 | | FR-MF-163 |
| `mf.attendance.workInGeofenceM` | int | 0 (off) | ● | FR-MF-160 |
| `mf.location.sampling` | object | as Howlader FR-LOC-002 | | FR-MF-170 |
| `mf.location.trackDuringBreak` | bool | false | | FR-MF-170 |
| `mf.location.retentionDays` | int | 90 | | FR-MF-174 |
| `mf.tracking.requireLocationForActions` | bool | true | | FR-MF-172 |
| `mf.tracking.gpsOffAlertMin` / `silentAlertMin` | int | 5 / 15 | | FR-MF-173 |
| `mf.notifications.quietHours` | `HH:mm-HH:mm` | `21:00-08:00` | | FR-MF-185 |
| `mf.app.minVersion` | semver | `0.1.0` | | FR-MF-017 |
| `mf.app.flagSecureMoneyScreens` | bool | true | | NFR-MF-SEC-006 |
| `mf.devices.multiDeviceRoles` | list | `mf_super_admin` | | FR-MF-025 |
| `mf.reports.leaderboardVisibleToStaff` | bool | false | ● | FR-MF-205 |
| `mf.media.retentionMonths` | int | 12 | | FR-MF-209 |
| `microfinance.legalApproved` / `microfinance.legalReference` | bool / string | existing Howlader settings (FR-MF-001) | | gate |

Holidays (national + per MF branch) and shifts are MF settings objects too (`mf_holidays`, `mf_shifts`).

## 6. Functional requirements

### 6.1 Platform, isolation, flags, settings

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-001 **[amended 2026-12-03]** | ~~Reserve the boundary, no routes/collections/UI.~~ The reservation is **lifted by owner decision 2026-12-03 (ADR-MF-001)**. The lock mechanism stays: a super admin of Howlader sets `microfinance.legalApproved = true` and `microfinance.legalReference` ("Owner decision 2026-12-03, ADR-MF-001; reg. no. …"), audited; only then can `module.microfinance` be turned on. Turning it off hides MF everywhere without touching data. | active | MF-1 | A W M | U I |
| FR-MF-002 **[kept, strengthened]** | All MF data in `mf_*` collections in a separate logical database (`MF_DB_NAME`, default `ashar_alo`) on the existing Atlas cluster (FR-MF-014); separate permission set (§4), separate users, roles, flags, settings, audit, change feed. | active | MF-1 | A | I |
| FR-MF-010 | Module `microfinance` in field-api mounts every MF route under `/api/v1/mf/...` behind the gate `module.microfinance` and the matching MF sub-flag (`403 FEATURE_DISABLED`). Manifest: `tenant: 'mf'`, `dependsOn: []` (no Howlader module), permissions §4, settings §5, jobs, MF sync entities. | active | MF-1 | A | U I |
| FR-MF-011 | **Isolation by token audience.** MF access tokens carry `aud: "mf"` and `biz: "ashar_alo"`; Howlader tokens carry `aud: "fos"`. Every `/api/v1/mf/*` route accepts only `aud: "mf"`; every Howlader route accepts only `aud: "fos"` (missing `aud` = `fos` for tokens issued before the change). A wrong audience → `401 TOKEN_AUDIENCE_MISMATCH`. No endpoint returns data of both businesses. | active | MF-1 | A W M | I |
| FR-MF-012 | **Admin-editable settings:** every MF rule in §5 is a typed setting read through `mf.getSetting(key, branchId?)`; `GET /mf/settings` (read subset for any MF user, full for `mf.settings.manage`), `PATCH /mf/settings` (validated, audited, `If-Match`). Phones get the subset in every pull. | active | MF-1 | A W M | U I |
| FR-MF-013 | MF sub-flags (§3) with global default and per-branch override; `GET/PUT /mf/feature-flags`; disabled → routes 403, app hides entry points, admin hides tabs. | active | MF-1 | A W M | I E |
| FR-MF-014 | MF collections use a dedicated Mongoose connection `useDb(MF_DB_NAME)` on the same cluster; transactions are MF-only; no aggregation `$lookup` across databases. | active | MF-1 | A | I |
| FR-MF-015 | Boundary lint: dependency-cruiser rules "`src/modules/microfinance/**` imports only `src/core/**`, `src/shared/**`" and "no module imports `src/modules/microfinance/**`". Shared infrastructure the module needs (FCM transport, storage, jobs, outbox, idempotency, change feed) is reached through `core/` with an MF connection/collection parameter (one additive core refactor, roadmap A1). | active | MF-1 | A | CI |
| FR-MF-016 | MF audit log `mf_audit_logs` (same entry shape and hash chain as FR-AUD-002) for: users, roles, overrides, branches, settings, flags, customer create/edit/transfer, NID views of full number, phone add/remove, loan create/edit/adjust/close/write-off, collections (record, void, resolve), pins, attendance corrections/overrides, device approvals, logins/logouts, exports, photo deletions. Append-only; retention 8 years money, 3 years other. | active | MF-1 | A W | U I |
| FR-MF-017 | App version gate: `/mf/*` answers `426 UPGRADE_REQUIRED` when `X-Client: ashar-alo/<v>` is below `mf.app.minVersion`; `GET /mf/meta/app-config` (public) gives min version, download URL, tile provider. | active | MF-3 | A M | I D |
| FR-MF-018 | Health: `GET /mf/system/health` (`mf.settings.manage`) — DB reachable, last nightly jobs, change-feed seq, counts; `GET /system/health` (Howlader) shows only `microfinance: on/off`. | proposed | MF-7 | A W | I |

### 6.2 Identity, users, roles, branches

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-020 | MF login `POST /mf/auth/login` with phone (`01XXXXXXXXX` → `+8801XXXXXXXXX`) or username and password, against `mf_users` only. Access token JWT 15 min (`aud: mf`), refresh opaque 30 days rotating (app in body; web cookie `mf_rt`, path `/api/v1/mf/auth`). Reuse of an old refresh token revokes the family. | active | MF-1 | A W M | U I E |
| FR-MF-021 | **Linked admin account (token exchange).** An `mf_users` row may carry `linkedFosUserId`. `POST /mf/auth/exchange` with a valid Howlader access token returns an MF token pair for the linked, active MF user (audited `mf.auth.exchanged`); no link → 404. Used by admin-web so the owner opens the Microfinance menu without a second login. Only `mf_super_admin`, `mf_area_manager`, `mf_viewer` may be linked (setting `mf.auth.linkableRoles`). | active | MF-1 | A W | I E |
| FR-MF-022 | **Multi-branch scope:** a user holds one or more MF `branchIds`; FS/BM/VW see and act only on customers, loans, collections, visits, promises, pins, staff and attendance of those branches; SA/AM see all MF branches. Every MF repository query applies `mfScope.branchFilter(user)`; out of scope → 404. Removing a branch from a user sends tombstones to their phone (after their unsynced mutations are accepted). | active | MF-1 | A W M | U I E |
| FR-MF-023 | MF user CRUD: name bn/en, phone, username (optional), role, branchIds (ordered, first = home), employee code (unique in MF), photo (camera in app / upload in admin), active, `linkedFosUserId` (SA only). A phone may exist both in Howlader `users` and in `mf_users` (separate accounts, separate passwords). Deactivation revokes MF sessions and tracking tokens. | active | MF-1 | A W | I E |
| FR-MF-024 | MF RBAC: catalog endpoint, per-branch (per role) and per-user overrides with required reason, effective-permission view with source, audit before/after; app receives effective `mf.*` keys at login and in every pull. | active | MF-1 | A W M | U I E |
| FR-MF-025 | Device binding for the MF app: one active device per user except roles in `mf.devices.multiDeviceRoles`; new device → `403 DEVICE_NOT_APPROVED` with `pendingDeviceId`; `mf.device.manage` approves/unbinds; separate from Howlader devices. | active | MF-3 | A W M | I E |
| FR-MF-026 | Password rules as FR-AUTH-003/004: ≥ 8 chars, not common, not the phone; admin reset gives a one-time temporary password, `mustChangePassword`; own change revokes other sessions. | active | MF-1 | A W M | U I |
| FR-MF-027 | Login throttling as FR-AUTH-005 on `mf_login_attempts` (account 5/15 min, IP per setting). | active | MF-1 | A | I |
| FR-MF-028 | **MF branches created in admin** (no ERP): code (unique, 2–6 letters/digits, used in receipt and loan numbers), name bn/en, address, phone, district/upazila, map point (inside Bangladesh), default shift, weekly off days, active. `GET/POST/PATCH /mf/branches`, `PUT /mf/branches/{id}/location`. Code is immutable once a loan or receipt uses it. | active | MF-1 | A W | I E |
| FR-MF-029 | Deactivating an MF branch is refused while it has active loans or users whose only branch it is (`409 BRANCH_IN_USE` with counts); a deactivated branch is hidden from pickers and keeps its history. | active | MF-1 | A W | I |
| FR-MF-030 | Sessions list and remote logout (own; others with `mf.device.manage`). | active | MF-3 | A W M | I |
| FR-MF-031 | The last active `mf_super_admin` cannot be demoted or deactivated. | active | MF-1 | A | U I |
| FR-MF-032 | App quick unlock: PIN (4–6) or biometric after first online login; 5 wrong PINs → full login; queue preserved. | active | MF-3 | M | U D |

### 6.3 Customers (manual entry)

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-040 | **Create a customer** (`mf.customer.create`) in admin-web (and in the app online for holders of the key) with: name (Bangla required, English optional), **father's name**, **mother's name**, **mobile** (`01XXXXXXXXX`, required), **address** (village/para, union, upazila, district; free text line required), **NID** (10, 13 or 17 digits; required unless setting `mf.customers.nidRequired=false`, default true), **guarantor name**, **guarantor mobile**, **guarantor address**, branch (from the user's branches), optional member no., note. In the same form the **first loan** (FR-MF-060): **amount receivable (outstanding)**, **loan taken date**, **loan maturity/expiry date**. Saved atomically (customer + loan + audit). | active | MF-2 | A W M | U I E |
| FR-MF-041 | Duplicates: NID unique among MF customers (`409 NID_DUPLICATE` with the existing customer's code and branch if in scope, else only "exists in another branch"); same mobile on another customer → warning with list (not blocking); guarantor mobile equal to the customer's mobile → validation error. | active | MF-2 | A W | U I |
| FR-MF-042 | Edit customer (`mf.customer.edit`): every field except code; reason required for NID, name, father's name changes; field-level history (`mf_customer_history`) shown on the customer page; audited. `If-Match` concurrency. | active | MF-2 | A W | I E |
| FR-MF-043 | Extra phone numbers: 1–5 extra numbers for the customer (and for the guarantor) with label (self/spouse/son/shop/other), added from app offline (mutation `customer_phone`) or admin; normalized, duplicates skipped; removable. | active | MF-5 | A W M | U I |
| FR-MF-044 | Customer list (`GET /mf/customers`): cursor pagination (admin also offset pages 100/500/1000 with exact total), filters `branchId`, `status`, `payState` (FR-MF-047), `dueToday`, `overdue`, `maturedUnpaid`, `promisedToday`, `brokenPromise`, `noLocation`, `paidThisMonth=yes|no`, `assigneeId`, `q` (name, father's name, mobile incl. extra, member no., loan no., NID last 4+ digits; Bangla/Latin digits), `near=lat,lng,r`; sorts `-daysOverdue`, `name`, `-outstandingPoisha`, `maturityDate`, `distance`. | active | MF-2 | A W M | I E |
| FR-MF-045 | Customer detail: profile, guarantor, phones, pin, loans with outstanding, maturity, instalment status, collections, visits, notes, promises, pin history, this month's activity (visited/paid/promised, by whom). Timeline merges all, newest first. | active | MF-2 | A W M | I E |
| FR-MF-046 | Customer status: `active` (has an active loan), `inactive` (no active loan; kept, still searchable), `closed` (admin closed with reason). A customer is never deleted; a wrong entry is closed with reason `entered_by_mistake` (and its loans cancelled, FR-MF-067). | active | MF-2 | A W M | U I |
| FR-MF-047 | **Pay state** per customer (worst of its active loans), reusing the shared pay-state colours: `bad` = matured unpaid (maturity + `mf.loans.maturedGraceDays` < today and outstanding > 0); `missedMany` = arrears ≥ 2 instalments; `missedOne` = arrears of 1 instalment; `dueToday` = an instalment due today; `onTrack` = nothing due unpaid; `paidOff` = nothing left. Without an instalment plan only `bad`, `onTrack`, `paidOff` apply. Computed server-side (domain function, 100 % unit-tested) and on the phone for display between syncs (same rules, labelled as of last sync). | active | MF-2 | A W M | U |
| FR-MF-048 | NID masking: users without `mf.customer.nid.view` get `nid: null, nidLast4: "1234"`; the full NID is never in the sync feed for them; viewing the full NID in admin is audited (`mf.customer.nid_viewed`) once per user, customer and day. | active | MF-2 | A W M | I |
| FR-MF-049 | Customer photo (optional, setting `mf.customers.photoEnabled`): captured with the **camera only** in the app (compressed, watermarked) or uploaded in admin by an admin; shown on the customer page. No NID card image is stored in v1 (OQ-15). | proposed | MF-5 | A W M | I D |
| FR-MF-050 | Bulk import (CSV/XLSX template with all FR-MF-040 fields) with dry-run, row errors, duplicate report and audited commit; idempotent by an import id. | proposed | MF-2b | A W | I E |
| FR-MF-051 | Export customers + loans (CSV/XLSX, async job, signed link 7 days, audited, NID masked unless exporter holds `mf.customer.nid.view`). | active | MF-7 | A W | I |
| FR-MF-052 | Visibility: field staff see every customer of their branches (`mf.customers.staffVisibility = branch`, default) or only customers assigned to them (`assigned`). Optional **primary staff** per customer (`assigneeId`, set in admin, bulk-assignable) orders Today and marks "my customers"; history kept. | active | MF-2 | A W M | U I |
| FR-MF-053 | Transfer a customer (with loans) to another MF branch (`mf.customer.edit` + scope over both branches): reason, audited; history stays; both branches' phones updated. Collections keep their original branch. | active | MF-2 | A W | I |

### 6.4 Loans

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-060 | Loan fields: `loanNo` (FR-MF-066), customer, branch, **`openingReceivablePoisha`** (amount receivable at entry — what the customer still has to pay, > 0), **`receivableAsOf`** (date the figure is valid, default today), **`takenOn`** (loan taken date, ≤ today), **`maturityDate`** (> takenOn), optional `principalPoisha` (information only), optional instalment plan (FR-MF-062), note, `createdBy`. Created with the customer (FR-MF-040) or later (`mf.loan.manage`). | active | MF-2 | A W M | U I E |
| FR-MF-061 | **Outstanding** = `openingReceivablePoisha` + Σ adjustments (FR-MF-064) − Σ counted collections (status `received`, `verified`, `resolved_applied`). Stored on the loan (`outstandingPoisha`) and recomputed in the **same transaction** as every collection, void, resolution or adjustment. Never negative in display: a negative value is shown as "advance ৳X" (overpaid, FR-MF-076). | active | MF-2 | A | U I |
| FR-MF-062 | Optional instalment plan (setting `mf.loans.instalmentPlanEnabled`): `instalmentAmountPoisha`, `frequency` (`daily` \| `weekly` \| `monthly`), `firstDueDate`, optional `weeklyDay`; schedule lines are generated (dates from firstDueDate by frequency until the receivable is covered or maturity) and skip MF holidays when setting `mf.loans.skipHolidays` (default false). Derived: `expectedByTodayPoisha`, `arrearsPoisha` = max(0, expected − paid since `receivableAsOf`), `missedCount`, `dueToday`, `daysOverdue` (today − oldest unpaid line date). Plan length is never hardcoded; maturity comes from the loan. | active (OQ-03) | MF-2 | A W M | U |
| FR-MF-063 | Loan status: `active`; `paid_off` (automatically when outstanding ≤ 0; reverts to `active` if a void raises it again); `closed` (admin, reason); `written_off` (`mf.loan.adjust`, reason, amount kept for reports); `cancelled` (entered by mistake, no collections or all voided). "Matured" is derived (FR-MF-047), not a status. | active | MF-2 | A W M | U I |
| FR-MF-064 | Adjustments (`mf.loan.adjust`): append-only `mf_loan_adjustments` `{amountPoisha (+/−), kind: correction|charge|waiver|other, reason (≥ 10 chars), by, at}`; shown on the loan; audited; never edits a collection. | active | MF-2 | A W | U I |
| FR-MF-065 | A customer may have several loans over time and (setting `mf.loans.maxActivePerCustomer`, default 1, OQ-08) at most N active at once; the collect flow asks which loan when more than one is active. | active | MF-2 | A W M | U I |
| FR-MF-066 | Loan number unique, generated from `mf.loans.numberFormat` (default `{BRANCH}-{YY}-{SEQ5}`, e.g. `GLC-26-00042`) with a per-branch per-year counter; an optional manual `bookLoanNo` (paper ledger number) is searchable. | active | MF-2 | A | U I |
| FR-MF-067 | Close / write off / cancel / reopen a loan: reason required, audited, phones updated; a closed or written-off loan cannot receive collections (a collection arriving later becomes a conflict `LOAN_CLOSED`, FR-MF-074). | active | MF-2 | A W M | I |

### 6.5 Collections (field-api is the money truth)

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-070 | Record a collection (`mf.collection.record`): customerId, loanId (required when > 1 active loan, else auto), `amountPoisha` > 0, method from `mf.collections.methods`, `transactionRef` (required for non-cash, regex per method), payerName (if not the customer), note, GPS fix (accuracy, mock), optional camera photo (required above `mf.collections.photoRequiredAbovePoisha`), optional visit link, device time. | active | MF-4 | A M | U I E D |
| FR-MF-071 | Receipt number offline-safe and unique: `{PREFIX}-{BRANCHCODE}-{STAFFCODE}-{YYMMDD}-{SEQ4}` from per-device blocks (`POST /mf/receipt-blocks`, ≥ 20 left → request new block; exhausted offline → `…-OFF{seq}` series, flagged); optional physical receipt book number. | active | MF-4 | A M | U I |
| FR-MF-072 | Idempotency: every collection carries a client UUIDv7 `clientId` = `mutationId` = idempotency key, unique index; same key + same payload hash → original result (`replayed`); same key + different hash → `409 IDEMPOTENCY_MISMATCH`. Generated once at save time on the phone. | active | MF-4 | A M | U I |
| FR-MF-073 | Lifecycle: `received` (counted at once) → optional `verified` (office cash check, setting `mf.collections.verification`, default off); `voided` (reason; not counted); `conflict` → `resolved_applied` \| `resolved_refunded` \| `resolved_voided`. Every transition writes an event, an audit entry and a change-feed entry. | active | MF-4 | A W M | U I |
| FR-MF-074 | A well-formed collection is **never dropped**: problems become a conflict with a code — `LOAN_CLOSED`, `LOAN_NOT_FOUND`, `CUSTOMER_CLOSED`, `NOT_IN_SCOPE_AT_RECORD_TIME` — visible to the staff (Problems + push) and to managers (inbox). Resolution (`mf.collection.resolve`): apply to another loan of the customer, apply anyway, refund (proof photo), void (reason). | active | MF-4 | A W M | I E |
| FR-MF-075 | Void (`mf.collection.void`): reason ≥ 5 chars, any time, audited; outstanding restored in the same transaction; collector notified. Optional staff self-withdraw of own cash collection within `mf.collections.staffVoidMinutes` (default off). | active | MF-4 | A W M | I E |
| FR-MF-076 | Overpayment: amount > outstanding → accepted and flagged `overpaid` (`mf.collections.overpayMode = accept_flag`, default) with an inbox item; or the app warns and asks to confirm (`warn_block`: blocks only on the phone, the server still accepts). | active | MF-4 | A M W | U I |
| FR-MF-077 | Anomaly flags (never block): `far_from_pin` (> `mf.geofenceRadiusM`), `mock_location`, `no_location`, `clock_skew` (> 5 min), `late_sync` (> 12 h), `duplicate_txn_ref`, `large_amount` (> `mf.collections.largeAmountWarnPoisha`), `same_day_repeat` (second collection on the same loan today). Shown in admin and inbox. | active | MF-4 | A W | U I |
| FR-MF-078 | Nightly integrity job (02:30 Dhaka): recompute every active loan's outstanding from its parts and compare with the stored value; differences → inbox `mf.loan.balance_mismatch` (critical) and fix only by admin action. | active | MF-4 | A | U I |
| FR-MF-079 | Receipt: success screen and any collection reopen the receipt (Bangla/English) with org name, registration no., branch, customer, loan no., amount + in words, method, receipt no., staff, date-time, outstanding after this collection ("as of sync" label until server confirms); share as image or PDF (80 mm). | active | MF-4 | M | U D |
| FR-MF-080 | Collections list for managers: date range (Dhaka), branch, staff, method, status, flags; totals by method and by staff; drawer with map point, photo, audit trail; void/resolve actions. | active | MF-4 | A W | I E |
| FR-MF-081 | Cash in hand per staff = Σ own cash collections (counted) − Σ deposits; limit with warn at 80 %, block mode optional (as FR-CASH-001/002). | proposed (OQ-10) | later | A W M | U I |
| FR-MF-082 | Deposit cash to the branch/bank with slip photo (camera), office verifies. | proposed (OQ-10) | later | A W M | I E |

### 6.6 Visits and notes

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-100 | Check-in at a customer: GPS fix (accuracy, mock), device and server time, distance to pin, outcome, note, optional checkout; offline (mutation `visit`, `visit_checkout`). Same-day repeat warning, never blocking. | active | MF-5 | A M | U I D |
| FR-MF-101 | Far from customer: outside `mf.geofenceRadiusM` the app shows the distance and asks to confirm; flagged `far_from_pin`. | active | MF-5 | A M | U |
| FR-MF-102 | Outcome codes (setting list): `paid`, `partial_paid`, `promised`, `not_home`, `refused`, `shifted_address`, `customer_sick`, `customer_dead`, `runaway`, `guarantor_contacted`, `other`. | active | MF-5 | A M W | U |
| FR-MF-103 | Visit photos: **camera only**, compressed (long edge 1280, JPEG ≈ 70, ≤ 250 KB), watermark (date-time, staff code, coordinates), EXIF stripped; presigned upload; visit syncs without waiting for photo. | active | MF-5 | A M | U D |
| FR-MF-104 | Notes on a customer (category, text ≤ 1000, offline), last 20 shown; editable 15 min by the author. | active | MF-5 | A W M | I |
| FR-MF-105 | Contact attempts: call customer / guarantor via intent, logged offline (`contact_attempt`, target, outcome; number never stored). | active | MF-5 | A M W | U I |
| FR-MF-106 | Visits list in admin: date range, staff, branch, outcome, flags; map of visits; photo viewer. | active | MF-5 | A W | I E |

### 6.7 Promises

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-120 | Promise-to-pay: customer, loan, promised date (today … +`mf.promises.maxDaysAhead`), promised amount > 0, note, optional GPS; one open promise per loan, a new one supersedes (history kept); offline (`promise`, `promise_cancel`). | active | MF-5 | A W M | U I E |
| FR-MF-121 | Reminder at `mf.promises.reminderTime` Dhaka on the promised date: local notification (offline) + FCM backup + "Promised today" list. | active | MF-5 | A M | I D |
| FR-MF-122 | Nightly evaluation (00:30 Dhaka): `kept` if counted collections on the loan since the promise was made ≥ promised amount by the end of promised date + `mf.promises.graceDays`; `partially_kept`; `broken`. Events `mf.promise.kept/broken`. | active | MF-5 | A | U I |
| FR-MF-123 | **Broken-promise tracking:** customer promise cycle (`open`, `broken`, `partial`, `resolved`) from the latest non-superseded promise as in FR-PRM-007, using MF collections only; "Broken promise" list/filter in app Home and admin; counts on dashboard; broken without follow-up highlighted. | active | MF-5 | A W M | U I E |
| FR-MF-124 | Follow-up: a new promise linked with `followUpOf`, `attempt` = previous + 1; the broken one stays broken; chain shown on the customer page and in admin. | active | MF-5 | A W M | U I |
| FR-MF-125 | Promise fulfilment rate per staff/branch/month in reports. | active | MF-7 | A W | U I |

### 6.8 Customer pin (location) and approvals

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-140 | Staff propose a pin from the app (`mf.pin.propose`): GPS method (accuracy ≤ `mf.customers.pinMaxAccuracyM`, not mock) or map method (fixed centre pin, phone position attached for the reviewer); optional camera photo; offline (`pin_proposal`). | active | MF-5 | A M | U I D |
| FR-MF-141 | A staff pin for a customer **without** a usable pin applies at once when `mf.customers.staffPinApproval = when_missing` (default); moving an existing pin waits for approval; an approver's pin from the app applies at once (key checked, never role). Mock GPS fixes are refused; mock map pins stay pending and flagged. | active | MF-5 | A M | I |
| FR-MF-142 | Pin approvals (`mf.pin.approve`): queue with map (current vs proposed, distance, photo, staff), approve/reject with reason; staff notified; inbox item. | active | MF-5 | A W M | I E |
| FR-MF-143 | Admin sets or drags a pin on the map, or deletes a pin (typed confirm), audited; full pin history per customer (`method`, `direct`, who, when). | active | MF-5 | A W | I E |
| FR-MF-144 | Map of customers with pay-state pins and clusters, filters as FR-MF-044, "no location" list. | active | MF-5 | A W M | I E |

### 6.9 Duty, attendance and location

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-160 | Attendance events `work_in`, `break_start`, `break_end`, `work_out` with GPS, mock flag, device/server time, front-camera selfie at `mf.attendance.selfieEvents`; event sent at once, its photo follows; optional work-in geofence. | active | MF-6 | A M | U I D |
| FR-MF-161 | State machine and offline ordering by device time; anomalies flagged, never rejected. | active | MF-6 | A M | U I |
| FR-MF-162 | Shifts per MF branch/user (`mf_shifts`), weekly offs, holidays (`mf_holidays`); late = work-in after start + grace; absent = no work-in on a working day; month summary (present, late, half day, absent, leave, break and over-break minutes, overtime). | active | MF-6 | A W M | U I E |
| FR-MF-163 | Auto work-out at shift end + `mf.attendance.autoCloseAfterMin`, flagged `auto_closed`; tracking stops. | active | MF-6 | A M | U I |
| FR-MF-164 | Corrections and day override (`mf.attendance.manage`) with reason; original kept; audited; staff sees the override and reason. | active | MF-6 | A W M | I E |
| FR-MF-165 | Leave requests (type, dates, reason) → manager decision → counted; withdraw while pending. | active | MF-6 | A W M | I E |
| FR-MF-166 | Attendance exempt users (`mf.attendance.exempt`): no attendance UI, never counted. | active | MF-6 | A M | U I |
| FR-MF-170 **[amended 2026-12-13]** | **Location only on duty:** tracking runs only between work-in and work-out within shift + auto-close window; server refuses points off duty (`422 OFF_DUTY`). Adaptive sampling from `mf.location.sampling`; persistent "on duty" notification and chip always visible. **Breaks (owner 2026-12-13, ADR-MF-021):** unless `mf.location.trackDuringBreak` (default false), break start stops sampling on the phone (tracking provider and native service stop, no one-off fixes, watchdog wake ignored) while the tracking token is kept; points already on the phone (and those the native service buffered) are still uploaded; break end starts sampling again at once. While paused the duty chip, attendance status and tracking card say "বিরতি — লোকেশন বন্ধ". | active | MF-6 | A M | U I D |
| FR-MF-171 | Points batch upload (≤ 500, gzip), offline queue cap 20,000; native service keeps uploading when the app is closed using an MF tracking token (`Authorization: Tracking`, ~24 h, device-bound, revoked on logout). | active | MF-6 | A M | I D |
| FR-MF-172 | Nothing done without location: with `mf.tracking.requireLocationForActions` the app requires GPS + permission before a visit, collection, promise or pin; the server still never refuses a record without location (flag `no_location`). | active | MF-6 | A M | U I |
| FR-MF-173 **[amended 2026-12-13]** | Tracking health: state events (GPS off/on, permission, service killed, battery saver, mock), watchdog incidents `gps_off` / `tracking_lost`, staff alert push, admin tracking page. A break that pauses tracking (FR-MF-170) is not a problem on the phone: no "tracking stopped" line, no red state (other warnings such as battery optimisation still show). | active | MF-6 | A W M | U I |
| FR-MF-175 | **Precise location on duty:** the duty location gate (on duty / on a break only, never off duty) has a step "সঠিক অবস্থান" between "allow all the time" and GPS: missing when Android reports reduced (approximate) accuracy; unknown never blocks. The step explains the path (Settings → Apps → আশার আলো → Permissions → Location → "Use precise location") and opens the app's settings (`requestTemporaryFullAccuracy` is iOS-only); re-checked on resume. | active | MF-6 | M | U D |
| FR-MF-176 | **GPS fix grade:** every fix shown is graded good ≤ 30 m, fair ≤ 100 m, poor > 100 m and marked with icon + word + "±N মি" (set pin, work-in/out GPS line, tracking card; no extra GPS read). A poor fix never blocks a collection, attendance event or any save. Set pin with a poor fix explains it with "আবার চেষ্টা" and "ম্যাপে বসান"; whether the pin applies is unchanged (FR-MF-140/141). | active | MF-6 | M | U I D |
| FR-MF-177 | **No position off duty, for any feature:** the shared customer providers (list and Today distances, the member page, the map's own position) read the phone's position — the last known one included — only on duty, or on a break while the office keeps tracking during breaks (`location.trackDuringBreak`). Off duty the list and the member page show without a distance; nothing else is hidden or blocked. Actions the user starts on purpose (set pin, record a collection or visit) keep their own fix as before. (Coordinator 2026-12-14, CLAUDE.md §2.7.) | Must | MF-6 |
| FR-MF-174 | Live map (latest point per on-duty staff, freshness, battery, break), route history with stops and visits/collections overlaid; retention `mf.location.retentionDays` (TTL). | active | MF-6 | A W | I E |

### 6.10 Sync, notifications, notices

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-180 | MF change feed `mf_sync_changes` (own counter); `GET /mf/sync/bootstrap` (paged snapshot of the user's scope), `GET /mf/sync/pull?cursor` (≤ 500 changes, tombstones, permissions, flags, settings subset, server time), `410 CURSOR_EXPIRED` → bootstrap. Entities §6.4 of `04-architecture.md`. | active | MF-3 | A M | I |
| FR-MF-181 | `POST /mf/sync/push` with ordered mutations (≤ 50), per item `applied` \| `replayed` \| `conflict` \| `rejected`; partial success; `deviceState` reported. | active | MF-3 | A M | U I |
| FR-MF-182 | Dependency order on the phone: visit → media → note/promise/collection referencing it; id map. | active | MF-3 | M | U |
| FR-MF-183 | Sync centre: queued count per type, oldest age, last success, problems with human messages, retry, export queue (encrypted) for support; managers see per-device sync health in admin. | active | MF-3 | M W A | D E |
| FR-MF-184 | Initial sync ≤ 2 min on 3G for 1,000 customers of the user's branches. | active | MF-3 | A M | D |
| FR-MF-185 | FCM push per MF device token (`POST /mf/devices/push-token`), quiet hours except critical; types: promise reminder, collection voided/conflict/resolved, pin approved/rejected, leave decided, attendance override, notice, tracking alert/wake, sync nudge, password reset, app update. In-app notification centre (90 days). Push bodies never contain NID or full phone. | active | MF-7 | A M W | I D |
| FR-MF-186 | Notices from office (`mf.notice.broadcast`) to MF branches/roles, optional must-acknowledge, offline "পড়েছি" (`notice_ack`), read receipts for the sender. | active | MF-7 | A W M | I E |

### 6.11 Dashboard, reports, inbox, search, audit

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-200 | Dashboard (`GET /mf/dashboard/overview?from&to&branchId`): collected today / month / range (by method, per day), receivable total, outstanding total, arrears total, active loans, matured unpaid (count, amount), due today, promises due today / next 7 days / kept / broken / broken without follow-up, visits today, staff present/late/absent, pins waiting, collection conflicts, top staff. Every number carries its list link. | active | MF-7 | A W M | I E |
| FR-MF-201 | Portfolio report: per branch and staff — loans, receivable, collected, outstanding, arrears, ageing buckets of arrears (1–30, 31–60, 61–90, 90+ days) and matured unpaid; daily snapshot stored (`mf_portfolio_snapshots`) for trends. | active | MF-7 | A W | U I |
| FR-MF-202 | Collection report: day/month per branch/staff/method; collection sheet per staff and day (customers due, expected, collected) printable. | active | MF-7 | A W | U I E |
| FR-MF-203 | Staff performance: visits, unique customers visited, collections, promise fulfilment, attendance, time in field, distance. | active | MF-7 | A W M | U I |
| FR-MF-204 | Exports CSV/XLSX/PDF (Bangla font) as async jobs, signed link 7 days, audited. | active | MF-7 | A W | I E |
| FR-MF-205 | Staff self-view in app: my month (collected, visits, promises kept, attendance); leaderboard only when `mf.reports.leaderboardVisibleToStaff`. | active | MF-7 | A M | I |
| FR-MF-206 | Needs-attention inbox (MF only): collection conflicts, overpaid, large amount, balance mismatch, pin proposals, broken promises without follow-up > 3 days, matured unpaid new today, mock GPS, tracking lost, late sync, devices waiting approval. Severity, resolve/snooze, link. | active | MF-7 | A W M | I E |
| FR-MF-207 | Global search in admin (⌘K) within the MF menu: customers (name, father's name, phone, member/loan no., NID last digits), staff, receipt no. Never mixed with Howlader results. | active | MF-7 | A W | I E |
| FR-MF-208 | MF audit viewer: filters actor, action, entity, Dhaka date range; before/after diff; export. | active | MF-7 | A W | I E |
| FR-MF-209 | Photo retention: delete photos older than `mf.media.retentionMonths` by month with typed confirmation (`mf.media.delete`); media row kept as log. | proposed | MF-8 | A W | I |

### 6.12 App-only (ashar-alo)

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-300 | First run: login → forced password change → PIN → privacy & tracking consent (versioned, MF text) → permissions primer (location "all the time", camera, notifications, battery optimisation) → Home. | active | MF-3 | M | D E |
| FR-MF-301 | Local encrypted DB is the UI source; lists render < 300 ms for 2,000 customers; background sync on connectivity, foreground, every 15 min, and immediately after a money mutation. | active | MF-3 | M | U D |
| FR-MF-302 | Home/Today: duty card, progress (collected today vs expected today), filter chips with counts (All, Promised today, Due today, Overdue, Matured unpaid, Broken promise), one work list ordered promised today → due today → overdue (longest first, then nearest) → matured unpaid, quick-action grid (Attendance, Today's work, Collect, Search, Notices, Performance, Leave, Sync), bell. | active | MF-3/5 | M | U E |
| FR-MF-303 | Customers tab: offline search (name, father's name, mobile incl. extra, member/loan no., NID last 4 — Bangla/Latin digits, spaces ignored), filters as FR-MF-044, branch switch when the user has several branches. | active | MF-3 | M | U E |
| FR-MF-304 | Customer page: header (name, father's name, branch, pay-state badge, outstanding "as of"), call customer / guarantor, navigate (external maps), loans with instalment lines, actions (Collect, Visit, Promise, Pin, Note), timeline with who did what. | active | MF-3/5 | M | E D |
| FR-MF-305 | Collect flow: loan choice, amount keypad with chips (instalment amount, arrears, full outstanding), method tiles, txn ref validation, review with amount in words (Bangla/English), hold-to-confirm, success with receipt no.; median ≤ 15 s. | active | MF-4 | M | U E D |
| FR-MF-306 | Today's Work: everything I did on a Dhaka day (collections, visits, promises, pins, notes, calls) with totals; each row opens its customer or receipt. | active | MF-5 | M | U |
| FR-MF-307 | Admin tab (office section under "আরও") for users who can see at least one office list; each list is gated by its own key and module flag (ADR-MF-023): dashboard (`mf.report.view`, `mf.module.reports`), inbox (`mf.inbox.view`, `mf.module.inbox`), staff on duty + live map (`mf.location.view`, `mf.module.location`), broken promises (`mf.promise.view`, `mf.module.promises`; does not open the office by itself), pin approvals (`mf.pin.approve`, `mf.module.customers`), collection conflicts, read only, decided in admin-web (`GET /mf/collections/conflicts`, `mf.collection.resolve`, `mf.module.collections`), collection list with void (key-gated), customer create (if `mf.customer.create`); online only, nothing stored; "as of" lines; 403/404-safe. | active | MF-7 | M | E |
| FR-MF-308 | Logout safety: blocked while the queue is non-empty unless "upload first" succeeds or a manager-approved forced logout; data wiped only after the queue is empty. | active | MF-3 | M | U D |
| FR-MF-309 | Settings: language (bn default / en), digits (Bangla/Latin), theme (light/dark/system), high contrast, text size; Account, Work, Location & battery, Privacy, Help & about (version, upstream staff-app commit). | active | MF-3 | M | U |
| FR-MF-310 | OEM battery guide and background set-up screen (Xiaomi, Oppo, Vivo, Realme, Samsung, others), re-checked weekly. | active | MF-6 | M | D |
| FR-MF-311 | Pull-to-refresh on every synced screen; honest progress for first download. | active | MF-3 | M | U |
| FR-MF-312 | Branding: app name "আশার আলো" (en "Ashar Alo"), launcher icon and splash from the owner's logo (OQ-18), brand colours per `03-design-guide.md §2`. | active | MF-3 | M | D |
| FR-MF-320 | **খাতা (Ledger) tab:** today's collected total with cash / mobile split and receipt count; every collection of the business day as a row (time, method, member, receipt no., amount, and whether field-api has it: "সার্ভারে জমা হয়েছে" / "ফোনে আছে · সিঙ্ক হয়নি"); tap opens the receipt; links to the other books (promises, today's work, my month). Phone data only, works offline, no new endpoint. | active | Redesign R1 | M | U |
| FR-MF-321 | **Navigation v2:** floating dock (Today · Customers · Collect · Ledger · More); collect button only with `mf.collection.record` and opens the member picker; status pill with status sheet (branch switch, internet, GPS, sync); office section under More for office-key holders; map opened from Customers. | active | Redesign R1 | M | U |
| FR-MF-322 | **Collection sheet (আদায় শিট):** the members of the branch in view (not colleagues' members) grouped by samity; per samity: members, due today / paid today counts, expected today (instalments falling due today), collected today on this phone; inside a samity every member with instalment, "paid today ৳x" / "due today" / arrears stamps and a Collect button (`mf.collection.record`). Read-only arrangement of phone data; "today's collections are this phone's count; final after sync" is shown. | active | Redesign R4 | M | U I |
| FR-MF-323 | **Arrears list (বকেয়া তালিকা):** late members in buckets — matured unpaid (server pay state `bad`), > 90, 31–90, 8–30, 1–7 days — hardest first, most days first inside; amount = arrears (whole balance for a matured loan); count and total on top; a row opens the member. | active | Redesign R4 | M | U I |
| FR-MF-324 | **Instalment planner (কিস্তির হিসাব):** amount ÷ number of instalments in whole taka, remainder on the last; weekly / fortnightly / monthly dates from today (Dhaka). **Advisory only: no interest or service charge, nothing saved, nothing sent** (stated on the screen). Bangla digits accepted. An interest method needs an owner decision (OQ). | active | Redesign R4 | S | U I |
| FR-MF-325 | **Map provider and tile cache:** every map draws through one tile layer. The provider comes from field-api's `MapConfig` (contract 1.95.0: `provider` osm\|barikoi\|google\|maptiler\|custom, `tileUrl`, `styleUrl`, `attribution`, `minZoom`, `maxZoom`, `problem`, `offline` {allowed, maxAreaKm2, maxZoom, downloadUrl, maxTiles, maxRequestsPerSecond, refreshDays, termsNote}, `fallback`) from the MF route `GET /mf/maps/config?client=app` (contract 1.104.0, **[amended 2026-12-14]**): asked after the first sync of a run and again at most every 6 hours, stored for offline starts; a 404 (older field-api), no network or any error keeps what the phone had silently. Before the first answer, app-config `tileProvider`, else OSM; that older path never replaces the server's answer. Raster `tileUrl` only (https, `{z}/{x}/{y}`); no usable tile URL or a `problem` → the fallback is drawn; a failing tile is fetched from the fallback (OSM by default). Drawn tiles stay on the phone 30 days (300 MB cap); area download only when `offline.allowed` (FR-MF-328). The last good provider is stored for offline starts; the attribution (and the fallback's) is on every map. | active | Audit A3 | M | U |
| FR-MF-326 | **Member statement (হিসাব বিবরণী):** from the member page's actions (`mf.customer.view`): society name, member name + code, father's name, samity, "as per server" time; per loan the receivable / paid / outstanding strip and every instalment line (date, instalment, paid); this phone's unsynced collections listed apart with "ফোনে আছে · সিঙ্ক হয়নি" and not counted in the outstanding; shared as a PNG named by member code. No phone number, NID or guarantor on it. Phone data only. | active | Audit A4 | M | U I |
| FR-MF-327 | **Day's route (আজকের রুট):** from a Today shortcut and the Ledger's books (`mf.customer.view`, `module.customers`): today's due members — the same members the collection sheet counts as due today (branch in view, not colleagues', not all-returned) — as a walk. **On duty only** (or on a break the office keeps tracking, FR-MF-170) the page reads one fresh GPS fix and orders the members with a pin nearest-neighbour from it (nearest first, then the nearest not yet visited from the last stop; straight lines), each row showing its stop number and leg ("আপনার থেকে ৩০০ মি" / "আগের জন থেকে ১.২ কিমি") and the strip the total; the fix's grade (FR-MF-176) is shown and a poor or missing fix never blocks (missing: usual order + "আবার অবস্থান নিন"). **Off duty (and on a break that pauses tracking) no location is read at all**: usual order (samity, then name) and the note "ডিউটি শুরু করলে দূরত্ব অনুযায়ী সাজানো হবে". Members without a pin come last under "পিন নেই (N)". Each row opens the member; "পথ দেখুন" opens the phone's maps app; "আদায়" (`mf.collection.record`) opens the collect flow; a collection on this phone today is marked. Phone data only, works offline; the position is never stored or sent. | active | Audit A5 | M | U I |
| FR-MF-328 | **Offline area map (এলাকার ম্যাপ নামিয়ে রাখুন):** only while `MapConfig.offline.allowed` **and** `offline.downloadUrl` is the tile template the maps draw (contract 1.101.0; hidden otherwise, FR-MF-325) **[amended 2026-12-14]**: from the members map (the part in view) and Settings › Work (the branch's member pins with 300 m of room). Zooms from 10 (or the provider's `minZoom`) to `offline.maxZoom`, never above the provider's `maxZoom`; refused in words when the area is larger than `offline.maxAreaKm2`; at most **3,000 tiles** a download or the server's `offline.maxTiles` when lower (the top zoom comes down until it fits; refused when even zoom 10 does not), at the server's `offline.maxRequestsPerSecond` (default **2 a second**; never above 16). The page says how long it takes at that rate and shows the provider's `termsNote` when given. Tiles go into the same on-phone cache every map reads (flutter_map's built-in cache through the app's one tile provider, same URLs; 30-day freshness, 300 MB cap); fresh tiles are not fetched again. The page shows area, zooms, tiles, a Wi-Fi hint with the approximate size, progress, Stop (also on leaving the page; saved tiles stay) and the result (new · already saved · not received). | active | Audit A5 | M | U I D |
| FR-MF-329 | **Office: today's collections** (`/admin/collections`, hub link): every collection of today's business date that reached the office (`GET /mf/collections`, from = to = today, all pages), read only, in labelled groups — **জমা হয়েছে** (verified, resolved_applied), **যাচাইয়ের অপেক্ষায়** (received), **সমস্যা** (conflict, with the reason in words), **বাতিল বা ফেরত** (voided / refunded, struck through, not counted). Each group has its own sum and count; there is **never one total** (collections still on phones are not here, and the page says so). A row opens the member. Gated by `mf.collection.view` + `module.collections`; it alone does not open the office (officers hold the key for their own receipts). Online, nothing stored. | active | M7 | M | U W |
| FR-MF-330 | **Office: staff on duty on a map** (`/admin/on-duty/map`, from the on-duty list's "ম্যাপে দেখুন"): the staff `GET /mf/location/latest` answers (on duty only) as marks at their last point; a tap tells name, the fix's clock time and age, its grade (FR-MF-176 ±m), break / old / lost and a fake-location warning. The on-duty list shows the same grade and state words. Gated by `mf.location.view` + `module.location` (403 "অনুমতি নেই" without asking the server); online, read on open and on refresh, nothing stored. Staff without a point are counted, not drawn. | active | M7 | M | U W |

### 6.12a Samity

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-230 | **Samity (cluster).** A branch has samities (code, name bn/en, note, active); a member belongs to one (`samityId`, optional unless `mf.customers.samityRequired`). The server enforces scope: a user works only with the samities they are given (`me.samityIds`, empty = no limit) and sees only their members; leaving the scope is a `delete` tombstone (`reason: scope`). App: `samity` pull entity (bootstrap stage after `branch`), member's samity "code · name" on list row, Home row, tile and customer page, multi-select samity filter on the customer list (hidden with one samity), search finds code and name; no create/edit screen. Keys `mf.samity.view`, `mf.samity.manage`. | active | MF-3 | A W M | U I |

### 6.13 Admin-web-only

| ID | Requirement | Status | Phase | Repos | Test |
|---|---|---|---|---|---|
| FR-MF-400 | One sidebar section **"মাইক্রোফাইন্যান্স" / "Microfinance"** with submenus per `07-admin-web-scope.md`; shown only when `module.microfinance` is on **and** an MF session exists (exchange succeeded or MF login). Each tab gated by its MF sub-flag and `mf.*` key. | active | MF-1/2 | W | E |
| FR-MF-401 | Business context: inside the Microfinance menu the header shows an "আশার আলো" business badge, the branch switcher lists MF branches, ⌘K searches MF only; leaving the menu restores Howlader context. No page shows numbers of both businesses. | active | MF-1 | W | E |
| FR-MF-402 | MF-only admins (no Howlader account) sign in on the same login page by choosing "আশার আলো" (or `/login?biz=mf`); they see only the Microfinance menu, the profile and logout. | active | MF-1 | W | E |
| FR-MF-403 | MF token handling: MF access token in memory only, refresh in `HttpOnly` cookie `mf_rt`; separate typed API client; a 401 on an MF call re-runs exchange once (linked users) or sends an MF-only user to login. | active | MF-1 | W | U E |
| FR-MF-404 | Customer + first loan form with review step ("amount receivable ৳12,500 — বারো হাজার পাঁচশত টাকা") and duplicate warnings before save. | active | MF-2 | W | E |
| FR-MF-405 | Every MF list follows the admin patterns: DataTable with server pagination, URL state, skeleton, empty state, error banner with requestId, drawer per row, confirm dialogs naming amount and customer for money actions, `ReasonDialog` for reasons, 390 px and 1440 px layouts. | active | MF-2+ | W | E |

## 7. Non-functional requirements (MF additions; Howlader NFRs apply unchanged)

| ID | Requirement | Test |
|---|---|---|
| NFR-MF-SEC-001 | Token audience separation (FR-MF-011) on every route; secrets per audience key id (`kid`) allowed to be the same signing key. | I |
| NFR-MF-SEC-002 | Isolation test suite in field-api CI: for every Howlader route an MF token gets 401; for every MF route a FOS token gets 401; MF user ids never appear in Howlader responses (and vice versa); `GET /search` (Howlader) never returns MF rows. | I |
| NFR-MF-SEC-003 | NID and phones are personal data: never logged (phone masked, NID last 4), never in push bodies, URLs or file names; exports audited. | I review |
| NFR-MF-SEC-004 | MF database user (if separate DB user is used) limited to the MF database; backups include it. | checklist |
| NFR-MF-SEC-005 | App: SQLCipher-class encryption, tokens in Keystore, PIN never sent, app lock after 5 min, root/emulator signal reported. | D |
| NFR-MF-SEC-006 | FLAG_SECURE on collection, receipt and customer-NID screens (setting). | D |
| NFR-MF-PRIV-001 | Staff tracking notice (MF version) accepted before first work-in; location only on duty; retention TTL. | D I |
| NFR-MF-PERF-001 | MF API p95 < 300 ms for list/detail at 50 staff / 10,000 customers; push of 50 mutations < 2 s; MF work never slows Howlader routes (separate indexes, bounded jobs). | k6 |
| NFR-MF-PERF-002 | App cold start < 3 s on 2 GB Android 9; APK < 30 MB. | D |
| NFR-MF-REL-001 | Backups and monthly restore drill include the MF database; RPO ≤ 24 h, RTO ≤ 4 h. | drill |
| NFR-MF-REL-002 | Outstanding recomputed transactionally; integrity job nightly (FR-MF-078). | U I |
| NFR-MF-MNT-001 | Boundaries enforced by lint in all three repos (dependency-cruiser; eslint-plugin-boundaries for `mf-*` features; Dart import lint). | CI |
| NFR-MF-MNT-002 | Docs updated in the same PR as the change; this repo's CI fails when `lib/` changes without `docs/CHANGELOG.md`. | CI |
| NFR-MF-A11Y-001 | Tap targets ≥ 48 dp (app), ≥ 40/44 px (web); WCAG 2.2 AA contrast light/dark; status = colour + icon + label; font scale 130 %. | D E |
| NFR-MF-I18N-001 | Bangla default in the app (English one tap away); admin-web follows its English default with Bangla in full; all MF strings in resource files; dates `১৫ নভেম্বর ২০২৬` / `15 Nov 2026`; `৳১২,৫০০`. | U |
| NFR-MF-OBS-001 | Logs carry `biz: "mf"` so MF traffic can be filtered; error tracking scrubbed of PII. | I |

## 8. Traceability
FR → module/feature → test matrix is produced in field-api `docs/07-test-plan.md §8` and this repo's `docs/07-test-plan.md` (to be written in MF-3) when implementation starts. Each roadmap PR in `09-roadmap.md` lists the FR-IDs it delivers.
