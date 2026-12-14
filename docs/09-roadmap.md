# 09 — Roadmap (phased PR plan)

Status legend: ☐ not started · ◐ in progress · ☑ done. Update in every PR that changes status.
Repos: **A** field-api · **W** admin-web · **M** ashar-alo (this repo). Order inside every phase: **A contract → A implementation → W and M in parallel** (clients may start against a Prism mock of the contract).
Estimates assume one AI-assisted developer per repo; planning aids, not commitments.

## Where the app stands (2026-12-14)
- **Release:** v0.13 — an APK is built on every merge to `main` (GitHub Releases `v0.13.0-build.<n>`); contract **1.104.0**.
- **Built:** everything a field officer needs offline (Today, members, collect, khata books, statement, route, promises, visits, notes, duty and location, map with offline areas, notices, settings, sync centre) and the office section online (numbers, inbox, staff on duty with map, broken promises, pins, conflicts, today's collections).
- **Tested:** unit, flow and golden tests; every officer page (#52) and every manager page (#55) opened at 360 dp in bn / en at font scale 1.0 and 1.3.
- **Open:** device passes (lists below), FLAG_SECURE audit, MF-8 hardening and pilot; owner decisions in `10-open-questions.md` (savings, interest method, server cash handover, disbursement, returned-invoices feature, "অ্যাডমিন" / "অফিস").

## 0. Gate — start only after the current Howlader staff-app work (owner decision 2026-12-03, ADR-MF-015)

MF-1 starts when **all** of these are true:
1. The owner says the current Howlader staff-app work is finished (written in this file with the date).
2. No open staff-app PR that the owner has asked for is unmerged, and no owner-reported staff-app bug is open with "P1" priority.
3. The owner has answered the **blocking** open questions (marked ★ in `10-open-questions.md`) or accepted their defaults.
4. A staff-app commit is chosen as the copy point for the ashar-alo app (recorded here and in `docs/CHANGELOG.md`).

| Gate item | Status |
|---|---|
| Howlader staff-app work finished (owner) | ☑ 2026-12-03 (merged, APK built) |
| Blocking open questions answered / defaults accepted | ☑ 2026-12-03 (all ★ defaults accepted) |
| staff-app copy commit chosen | ☑ `fce4dfd8cd960f1b40b908ba9455e1f5fe559f3f` (staff-app main) |

## Phase MF-0 — Requirements
| PR | Repo | Content | Status |
|---|---|---|---|
| P0 | M | README, CLAUDE.md, docs 01–10 | ☑ (merged; docs kept current with every PR) |

**Acceptance:** owner reviews the docs; answers or accepts defaults in `10-open-questions.md`; PR merged.

## Phase MF-1 — Foundation: module, identity, isolation, admin shell (≈ 2–3 weeks)
| PR | Repo | Content | FRs | Status |
|---|---|---|---|---|
| A1 | A | **Core refactor, no behaviour change:** `aud: "fos"` on Howlader tokens + audience check (legacy tokens without `aud` = fos); core helpers (idempotency, change feed, outbox/jobs, storage, push transport) accept a connection/model parameter; FCM transport moved to `core/push` (notifications re-exports); business-agnostic rules moved to `src/shared/domain` (promise cycle, late classification, geo filters, stop detection) with existing tests passing unchanged; dependency-cruiser rules for `microfinance` both ways. Patch contract version. | 011, 015 | ☑ (field-api #69) |
| A2 | A | **Contract first:** all `/mf/*` paths and `Mf*` schemas of `06-api-contract-outline.md` in `docs/openapi.yaml` (tags `mf-*`), examples in `05-api-contract.md §3.x`, master catalog §4.17 rows FR-MF-*, permission rows `mf.*`, ADRs mirrored. Minor contract version. | all A | ☑ (field-api #70) |
| A3 | A | Module `microfinance` skeleton: manifest (`tenant: 'mf'`), MF connection (`MF_DB_NAME`), identity (login, refresh, logout, exchange, me, password, sessions, throttling), MF RBAC (catalog, overrides, effective), branches, users (multi-branch, link), settings registry (§5 keys with defaults), MF flags, holidays/shifts, devices, `mf_audit_logs` hash chain, migrations; isolation test suite; seed for staging (2 branches, 4 users, fake data). | 001, 002, 010–031 | ☑ (field-api #71) |
| W1 | W | `mf-session` (exchange, MF login choice, MF client, me/flags), Microfinance `SectionDef` (`business` group), business badge token `biz.mf.*` (both design guides), Administration pages: branches, users (multi-branch chips, link to Howlader user), permissions, devices, settings, calendar, flags, audit, system. | 400–403, 405, 012, 013, 016, 021–029 | ☑ (admin-web #59) |
| Ops | A | Staging: set `microfinance.legalApproved` + reference, turn on `module.microfinance` on staging only; Atlas backup covers `ashar_alo`; MF DB user if separate (NFR-MF-SEC-004). | 001 | ☐ |

**Acceptance (MF-1):**
1. On staging, the owner logs into admin-web with the Howlader account, opens **Microfinance**, and lands on MF pages without a second login (exchange); an MF-only admin logs in with "আশার আলো" and sees only the Microfinance section.
2. The owner creates two MF branches and an MF field staff assigned to **both**; a branch manager assigned to one branch sees only that branch's users.
3. Calling any Howlader route with an MF token returns 401 `TOKEN_AUDIENCE_MISMATCH`, and any `/mf` route with a Howlader token too (automated suite green in CI).
4. Turning `module.microfinance` off hides the section and every `/mf` route answers 403 `FEATURE_DISABLED`; turning it on restores everything; Howlader pages are unchanged (all existing field-api, admin-web tests pass).
5. Settings page edits a value with reason; the audit log shows before/after; the last `mf_super_admin` cannot be deactivated.

## Phase MF-2 — Customers and loans (≈ 2 weeks)
| PR | Repo | Content | FRs | Status |
|---|---|---|---|---|
| A4 | A | Customers (create with first loan, duplicates check, edit with history, close/reopen, transfer, phones API, assignee, list/filters/sort/offset/total, map, timeline), loans (create, plan, derived schedule, adjustments, status changes, loan numbers), pay state domain (≥ 90 % coverage), NID hash/mask + audit of full views, admin pin set/delete. | 040–053 (not 050), 060–067, 143, 144 | ☑ (field-api #72) |
| W2 | W | Customers list (+ map), customer drawer/detail tabs, New customer form with review + duplicate warnings, Loans list/detail, adjustment/close/write-off dialogs, assignee bulk assign. | 404, 405 + above | ☑ (admin-web #60) |
| A4b/W2b | A W | Bulk import (proposed, only if OQ-25 = yes). | 050 | ☐ |

**Acceptance (MF-2):**
1. Admin enters a customer with all owner fields (name, father's, mother's, mobile, address, NID, guarantor name/mobile/address, amount receivable, loan taken date, maturity date); the loan gets number `GLC-26-00001`; a second customer with the same NID is refused (409) and a same-mobile customer shows a warning.
2. A field staff of branch A gets 404 on a branch-B customer id; a viewer sees NID as last 4 only; the super admin sees the full NID and that view is in the audit log.
3. A loan with a weekly plan shows lines, arrears and due-today correctly across the Dhaka midnight boundary (frozen-clock tests); a loan past maturity with balance shows "মেয়াদোত্তীর্ণ বকেয়া" in list, map pin and detail.
4. An adjustment of −৳500 with reason changes the outstanding immediately and appears on the loan and in audit.

## Phase MF-3 — App foundation (≈ 2–3 weeks)
| PR | Repo | Content | FRs | Status |
|---|---|---|---|---|
| M1 | M | Bootstrap: copy staff-app at the gate commit; rename package/app id (`ashar_alo`, `bd.asharalo.field`); remove excluded features; brand theme (§2.2), launcher icon/splash, l10n bn/en with glossary; `config/live.env`; Makefile; `mf_lints`; CI (check + APK + GitHub Release), release keystore secrets; demo flavor with fake Ashar Alo data; `docs/upstream-ports.md`; `docs/CHANGELOG.md`. | 312, NFR-MF-MNT | ☑ (copy, rename, brand, demo and live builds, CI) |
| A5 | A | MF sync: change feed writes from every MF write path, `/mf/sync/bootstrap`, `/mf/sync/pull` (settings/permissions/flags/me), `/mf/sync/push` dispatcher (entity registry), device sync state, version gate, `/mf/meta/app-config`. | 017, 180–184 | ☑ (field-api #73) |
| M2 | M | Generated `mf_api_client`; auth (MF login, refresh, device approval states, forced password change), PIN/biometric, onboarding with MF privacy text, sync engine against `/mf/sync`, sync centre, logout safety, settings screen, version gate. | 020, 025, 032, 300, 301, 308, 309, 311 | ☑ (generated client on contract 1.104.0, auth, sync engine, release APK on every merge to main) |
| M3 | M | Local tables customers/loans/lines/branches/staff; Home work list with chips; Customers tab with offline search and branch switch; customer page (profile, guarantor, loans, timeline); call customer/guarantor; navigate; read-only map with pay-state pins. | 044, 045, 047, 302–304 | ☑ (data layer, work list, members, member page, map pins, ERP words removed) |
| M3a | M | Samity (cluster): `samities` table, `samity` pull entity (after `branch`), member samity on list/Home/page, samity filter and search, `mf.samity.*` keys. Needs field-api contract 1.77.0 (#116). | 230 | ☑ (ashar-alo, draft PR; server PR #116 open) |

**Acceptance (MF-3):**
1. Pushing to `main` produces a GitHub Release with a signed `ashar-alo-<version>-<run>.apk`; installing it over the previous build works.
2. A field staff with two branches logs in on a fresh phone, the first download of 1,000 test customers completes in ≤ 2 min on a throttled 3G profile, and Home/Customers work in airplane mode afterwards.
3. Search finds a customer by father's name, by mobile written with Bangla digits and spaces, by loan no., and by NID last 4.
4. The app never calls a Howlader path (proxy log check on staging) and shows "আশার আলো" branding in bn and en, light and dark, at font scale 1.3 (goldens).

## Phase MF-4 — Collections (≈ 2 weeks)
| PR | Repo | Content | FRs | Status |
|---|---|---|---|---|
| A6 | A | Collections (record via POST and sync, idempotency, receipt blocks, lifecycle, conflicts + resolve, void, overpay, anomaly flags, transactional outstanding), nightly integrity job, minimal inbox items for conflicts/overpaid/mismatch. | 070–080 | ☑ (field-api #74) |
| W3 | W | Collections list with totals, drawer, void dialog (names amount + customer), conflicts page with resolve, receipt print. | 073–080 | ◐ list, void, conflicts done (admin-web #61); drawer/print open |
| M4 | M | Collect flow (loan choice, keypad chips, methods, txn ref, review with amount in words, hold-to-confirm), receipt numbers from blocks, receipt image/PDF share, estimated outstanding label, Problems list, money kick-sync, FLAG_SECURE. | 070–072, 079, 305, NFR-MF-SEC-006 | ◐ (collect flow with hold-to-confirm, receipt numbers, receipt share done; FLAG_SECURE audit open) |

**Acceptance (MF-4):**
1. Offline, staff records ৳500; the receipt shows a unique number and "ফোনে সংরক্ষিত"; back online it syncs once; replaying the same mutation (forced retry) returns `replayed` and the outstanding drops exactly once.
2. A collection for a loan the admin closed meanwhile arrives as a conflict `LOAN_CLOSED`, is visible to the staff (Problems) and the manager (Conflicts), and resolves to "apply to another loan" with audit.
3. Voiding a collection with reason restores the outstanding in the same response; the collector gets it on next pull.
4. The integrity job on seeded data reports zero mismatches; a manually corrupted test loan is reported.

## Phase MF-5 — Visits, notes, promises, pins (≈ 2 weeks)
| PR | Repo | Content | FRs | Status |
|---|---|---|---|---|
| A7 | A | Visits (+ checkout), notes, contact attempts, MF media (presign/confirm/signed GET, `mf/` prefix), promises (create, cancel, follow-up, nightly evaluation, cycle, broken list), pin proposals (when_missing rule, approver direct, decisions), customer phones mutation. | 043, 100–106, 120–124, 140–142 | ☐ |
| W4 | W | Visits list + map + photos; Promises (due, broken, without follow-up); Pin approvals queue with map compare. | 106, 120–124, 142 | ☐ |
| M5 | M | Visit with camera photos and outcomes, far-from-customer confirm, notes, call logging, promise + reminder + broken list + follow-up, pin propose (GPS/map), extra phones, Today's Work. | 043, 100–105, 120–124, 140, 141, 306 | ☑ built (visits, notes, contact attempts, promises with follow-up, pins); device pass in MF-8 |

**Acceptance (MF-5):** a promise not paid by its date is "কথা রাখেননি" after the 00:30 run (frozen clock), shows on the app's Broken chip and admin's Broken list; a follow-up promise links with attempt 2; a staff pin for a customer without a pin applies at once, a move waits for approval and the approver's decision reaches the phone; visit photos upload after reconnect with no gallery option anywhere.

## Phase MF-6 — Duty, attendance, location (≈ 2–3 weeks)
| PR | Repo | Content | FRs | Status |
|---|---|---|---|---|
| A8 | A | Attendance events/days/summary, shifts/holidays use, auto-close, corrections/override, leave, exempt; location points (time-series, TTL), tracking token, state events, heartbeat, watchdog incidents, latest/route/tracking status/gaps. | 160–174 | ☐ |
| W5 | W | Attendance grid/month, events with selfies, correct/override, leave queue, live map, tracking health, routes. | 162–165, 173, 174 | ☐ |
| M6 | M | Work-in/out/breaks with selfie, duty chip + persistent notification, native tracking service (ported Kotlin) with MF tracking token, location gate, OEM battery guide, attendance history and month. | 160–173, 310 | ☑ built (duty, breaks pause location, native tracking service, gate with precise step, battery guide); device checks below |

**Device checks (MF-6, breaks / precise / fix grade — ADR-MF-021; cannot be run in tests):**
- [ ] Break on a real phone (Xiaomi / Oppo / Samsung): break start removes the tracking notification and no point is taken for the whole break (server route shows none); break end brings the notification and a point back within a minute, also with the app in the background or the screen off.
- [ ] App killed by the OEM during a break: nothing restarts tracking (boot, wake push); after break end from a fresh app start sampling resumes.
- [ ] Points taken before the break but not yet sent (flight mode) go out during the break once online.
- [ ] Android 12+: grant "Approximate" in the permission dialog → the gate shows step 3 on duty only; turning on "Use precise location" in Settings and coming back opens the gate; off duty the app is never blocked.
- [ ] Android 11 and older (no approximate option): step 3 never shows.
- [ ] Off duty (FR-MF-177): open the customer list, Today and a member page — the location icon in the status bar never lights up and no distance shows; after work-in the distances come back.
- [ ] Real GPS accuracy: indoors (> 100 m) the set-pin screen shows "দুর্বল ±N মি" with the warning, "আবার চেষ্টা" asks again, "ম্যাপে বসান" lets the pin be dragged and sent; outdoors (≤ 30 m) "ভালো"; a collection and a work-in with a poor fix still save.

**Acceptance (MF-6):** no location point is stored before work-in or after work-out (server refuses `OFF_DUTY`; device test with app killed); closing the app on duty keeps points flowing (live map fresh < 5 min); GPS off on duty raises a tracking incident and an alert; late and absent are correct for a Friday weekly off and a holiday.

## Phase MF-7 — Notifications, dashboard, reports, inbox, admin tab (≈ 2 weeks)
| PR | Repo | Content | FRs | Status |
|---|---|---|---|---|
| A9 | A | MF push tokens + FCM sends + notification centre + notices; dashboard overview; reports (portfolio + ageing + snapshots, collections, collection sheet, staff performance, promises, me); exports (CSV/XLSX/PDF Bangla); full inbox; MF search; health. | 018, 051, 125, 185, 186, 200–208 | ☐ |
| W6 | W | Dashboard with KPI links, inbox, reports + exports, notices, ⌘K MF search, audit viewer polish. | 200–208 | ☐ |
| M7 | M | FCM transport and router (MF app id), notification centre, notices with ack, my month, leaderboard (setting), **Admin tab** (dashboard, inbox, pin approvals, staff on duty + live map, broken promises, collections with void). Manager audit 2026-12-14 ☑: hub, inbox, on duty, broken promises and pin approvals load demo data, decisions are single-send and told, 403/404 in Bangla, counts gated by key, unknown links open a Bangla page. 2026-12-14 ☑: each office list gated by its own key and module flag (reports off hides only the numbers, ADR-MF-022); collection conflicts list (read only, decided in admin-web). 2026-12-14 ☑: staff on duty on a map with fix time and grade (FR-MF-330); today's collections in labelled groups, never one total (FR-MF-329). Still open: voiding a collection from the app (admin-web does it), leaderboard. | 185, 186, 205, 307 | ◐ |

**Acceptance (MF-7):** every dashboard number opens the list that adds up to it; the portfolio report's outstanding equals the sum of loans' outstanding for the same filter; a promise reminder arrives at 09:00 offline (local) and online (FCM); the Admin tab is visible only to holders of an office key and answers "ইন্টারনেট প্রয়োজন" offline; push bodies contain no NID or phone.

## Phase MF-8 — Hardening, pilot and go-live (≈ 2 weeks)
| Item | Repo | Status |
|---|---|---|
| MF delta of the OWASP ASVS L2 checklist; isolation suite review; PII log scan | A W M | ☐ |
| k6 load test at 50 staff / 10,000 customers alongside Howlader traffic (NFR-MF-PERF-001) | A | ☐ |
| Restore drill including the `ashar_alo` database | ops | ☐ |
| Device checklist on 3 low-end phones (Xiaomi, Oppo/Realme, Samsung) | M | ☐ |
| Pilot: one branch, 2–3 staff, 2 weeks, daily owner feedback | all | ☐ |
| Real data entry (or import) of pilot customers; reconciliation against paper ledger | W | ☐ |
| Production: legal setting + `module.microfinance` on; sub-flags on per branch; `mf.app.minVersion` set | A | ☐ |
| Photo retention job enabled (FR-MF-209) | A W | ☐ |

**Acceptance (go-live):** pilot branch's ledger and the system agree for every pilot loan after 2 weeks; zero cross-business data seen in a structured review by the owner (Howlader staff phone and MF staff phone side by side); owner signs off in this file.

## Redesign — "খাতা ও আলো" (owner 2026-12-12, ADR-MF-020)
The app must not resemble the Howlader staff-app. Shipped in steps; every step keeps data flow, sync and API calls as they are.
| PR | Content | Status |
|---|---|---|
| R1 | Design guide v2, tokens v2.0, fonts, Phosphor icons, theme, floating dock + status pill, sunrise Home, Ledger tab (FR-MF-320/321), login/splash | ☑ (#37) |
| R2 | Customers list (list ⇄ map), member page as a passbook, loan sheet, collect flow, receipt | ☑ |
| R3 | More tab, settings, sync centre, attendance, leave, notices, notifications, promises, visits, notes, map, places, office screens, onboarding/PIN/consent | ☑ |
| R4 | Phone-only features: collection sheet by samity ☑, arrears list ☑, instalment planner (no interest) ☑, day summary (Ledger tab) ☑; passbook statement on the member page ☐ | ◐ |
| R5 | Launcher icon ☑; one shared page kit (`core/ui/paper.dart`) ☑; ERP / invoice words removed ☑; goldens for every screen; device pass | ◐ |
| R6 | Day's route sheet (FR-MF-327) ☑; offline area map download, hidden until field-api allows it (FR-MF-328) ☑ — device checks below | ◐ |

**Device checks (R6, route sheet / offline area — cannot be run in tests):**
- [ ] Route on a real phone on duty: the first stop is the nearest due member, the fix grade matches the GPS (indoors "দুর্বল"), "পথ দেখুন" opens Google Maps / the maps app at the pin; off duty the GPS icon never lights up while the page is open.
- [ ] Office map choice (FR-MF-325, needs the deployed field-api ≥ 1.104.0): change the provider in admin-web settings → after the next sync (or app restart past 6 h) the app draws it; an older field-api keeps OSM with no message.
- [ ] Offline area (needs field-api `GET /mf/maps/config` with `offline.allowed: true` and a `downloadUrl`): download ~2,000 tiles on Wi-Fi at the server's rate (default 2 tiles/s, about 17 minutes), then flight mode → the map shows the area's roads at zooms 10…`maxZoom`; Stop halts within a second; a second download says "আগেই ছিল" for every tile; the 300 MB cap still evicts the oldest tiles.

Waiting for the owner (asked through the coordinator 2026-12-12): savings, server-side cash handover, disbursement tracking, an interest method for the calculator; field-api / admin-web changes need push access in the app session.

## Later (proposed, each needs an owner "yes" in `10-open-questions.md`)
Savings (সঞ্চয়) · cash in hand and deposits (FR-MF-081/082) · interest/service charge engine · disbursement workflow · SMS receipts · Bluetooth printer · defaulter tag · tasks · requests · prospects (new member applicants) · targets and leaderboard v2 · shared Dart `field_core` package.
