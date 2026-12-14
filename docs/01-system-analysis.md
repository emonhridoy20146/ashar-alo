# 01 — System Analysis (Ashar Alo microfinance)

> Whole-system context of the shared platform: `field-api/docs/01-system-analysis.md`. This file covers the Ashar Alo business and what the platform must do for it.

## 1. The business

| Item | Value |
|---|---|
| Name (Bangla, legal) | আশার আলো সার্বিক গ্রাম উন্নয়ন সমবায় সমিতি লিঃ |
| Name (English) | Ashar Alo Sarbik Gram Unnayan Samabay Samity Ltd. — **to be confirmed by the owner (OQ-01)** |
| Short name in UI | আশার আলো / Ashar Alo |
| Kind | Microfinance cooperative society (সমবায় সমিতি): gives loans to members/customers in villages and collects them back in the field |
| Relation to Howlader Electronics | Same owner, **separate business**: own branches, staff, customers, money. Shares only the technical platform (field-api, MongoDB cluster, admin-web codebase). |
| ERP | **None.** There is no Laravel/ERP for Ashar Alo. Customers and loans are entered manually. |
| Money truth | field-api module `microfinance` (ADR-MF-004). |

## 2. Actors

| Actor | Role key | Tool | Needs |
|---|---|---|---|
| Owner / head office | `mf_super_admin` | admin-web (Microfinance menu), app office section | Everything: branches, users, settings, all reports, audit. Usually also the Howlader super admin (linked account, ADR-MF-003). |
| Area manager / secretary | `mf_area_manager` | admin-web, app | All MF branches; resolves pins, voids, sees reports; cannot manage users, roles, flags, settings, branches. |
| Branch manager | `mf_branch_manager` | admin-web, app | Assigned branches only: customers, loans, collections, pins, attendance, reports. |
| Field staff (field officer, মাঠকর্মী) | `mf_field_staff` | ashar-alo app | Assigned branches' customers: duty, visits, collections, promises, pins, search. |
| Viewer (accountant, auditor) | `mf_viewer` | admin-web | Read-only in scope. |
| Customer (ঋণগ্রহীতা) | — | none | Not a user. Receives a receipt (share/PDF). |
| Guarantor (জামিনদার) | — | none | Contact data only. |

A user may be assigned **several MF branches** (`branchIds[]`); they work only with customers of those branches (FR-MF-022).

## 3. What the system does (scope)

### 3.1 In scope (v1)
| Area | Summary | Comes from staff-app feature |
|---|---|---|
| MF branches | Created and edited in admin (no ERP mirror) | new (Howlader branches are ERP-mirrored) |
| MF users & roles | Own user list, roles, permissions, per-branch/per-user overrides, devices | users, rbac, devices |
| Customers (manual) | Name, father's name, mother's name, mobile, address, NID, guarantor name/mobile/address, photo (camera, optional), pin | customers (minus ERP) |
| Loans | Amount receivable (outstanding at entry), loan taken date, maturity date, optional instalment plan; status; adjustments | new (replaces ERP invoices) |
| Collections | Field collection in poisha, offline, UUIDv7 idempotency, receipt numbers, receipt share/PDF, void by manager | collections (minus ERP posting) |
| Visits | Check-in with GPS + camera photos, outcomes, notes | visits, notes, media |
| Promises | Promise-to-pay, reminders, nightly evaluation, broken-promise list, follow-up | promises |
| Customer pin | Propose / approve / set on map / delete, history | customers location |
| Duty & attendance | Work-in/out, breaks, selfie, shifts, late, auto-close, corrections, leave | attendance |
| Location | On-duty tracking only, live map, route history, tracking health | location, stops, tracking |
| Today / Home | Priority list (promised today → due today → overdue → matured unpaid), quick actions, progress | today |
| Ledgers (খাতা) | Phone-only: today's receipts, collection sheet by samity, arrears list, instalment planner (no interest), member statement as a shareable image (FR-MF-320..326) | new |
| Route and maps | আজকের রুট (due members nearest first, on duty only), members map with the office's map provider and offline areas (FR-MF-325, 327, 328) | map (extended) |
| Search | Offline search by name, father's name, mobile, NID (last digits), member/loan no. | customers search |
| Notifications | FCM + in-app centre, promise reminders, notices from office | notifications, notices |
| Sync | Offline-first outbox, pull/push, sync centre, problems | sync |
| Office section in app | Office users, online only: today's numbers, inbox, staff on duty (list and map with fix time and grade), broken promises, pin approvals, collection conflicts, today's collections in labelled groups (FR-MF-307, 329, 330) | admin (FR-M-098..100) |
| Admin web | One "Microfinance" sidebar menu with all MF pages (`07-admin-web-scope.md`) | — |
| Reports & dashboard | Collections, outstanding, overdue/matured, promise fulfilment, staff performance, attendance | reports, dashboard |
| Audit | Append-only MF audit log | audit |
| Settings | Nearly every rule is an admin-editable MF setting (FR-MF-012) | settings |

### 3.2 Out of scope (explicitly excluded)
| Excluded | Why |
|---|---|
| ERP sync, ERP refresh, "Sync from ERP", ERP webhook | No ERP for Ashar Alo |
| Invoices, products, returned invoices, cash sales | Howlader retail concepts; the copied returned-products feature was removed from the app on 2026-12-14 (ADR-MF-024) |
| ERP HR (payslips, advances, ERP attendance v2) | Howlader ERP only |
| Collection posting outbox to Laravel, reconciliation with ERP | field-api is the money truth |
| Bad-customer suggestion from ERP plan end | Replaced by MF "matured unpaid" status (FR-MF-047) |

### 3.3 Not in v1, decided by owner later (`10-open-questions.md`)
Savings (সঞ্চয়) deposits/withdrawals, interest/service-charge calculation, disbursement workflow, share capital/admission fee, cash deposit to branch with verification, SMS receipts, Bluetooth printer, bulk import, defaulter tag, tasks, requests, places, co-work, prospects (new member applicants), targets/leaderboard.

## 4. Field reality (same as Howlader, plus MF specifics)
| Reality | Consequence |
|---|---|
| Rural villages, weak network | Offline-first, local DB is the UI source, small payloads |
| Low-end Android phones | APK < 30 MB, compressed photos, low memory |
| Weekly/daily small instalments, many customers per staff per day | Fast collect flow (≤ 15 s), Today list ordered by urgency |
| Staff collect cash | Receipt for every collection, idempotent sync, manager void only with reason |
| Women members are common in MF; privacy sensitivity | Camera-only photos, customer photo optional (OQ-15), NID masked for staff (OQ-14) |
| Guarantors are often contacted | One-tap call guarantor, logged as a contact attempt |
| Same owner as Howlader | Linked admin account; strict data separation |

## 5. Contradictions / tensions resolved
| Tension | Resolution |
|---|---|
| FR-MF-001 reserved microfinance ("no routes, no collections, no UI", MRA review first) vs. owner now wants it built | Owner decision 2026-12-03 lifts the reservation (ADR-MF-001). The existing lock is opened the designed way: `microfinance.legalApproved = true` with `microfinance.legalReference` = "Owner decision 2026-12-03, ADR-MF-001" + registration number (OQ-02). FR-MF-002 (separate `mf_` collections, separate permission set) is **kept** and strengthened. |
| "Data lives in field-api's existing MongoDB" vs. FR-MF-002 "preferably a separate database" | Same Atlas cluster, separate logical database `ashar_alo` (default; OQ-16). |
| Howlader rule "money truth is Laravel" vs. no ERP here | That rule applies to Howlader modules only. For MF, field-api is the money truth (ADR-MF-004); balances are computed server-side from loans, adjustments and collections. |
| Owner wants one admin panel vs. strict isolation | One admin-web codebase and login screen, two token audiences; the Microfinance menu uses only MF tokens (ADR-MF-003). |
| staff-app is still changing fast vs. "clone it" | Copy at a pinned commit, port fixes deliberately (ADR-MF-010). |

## 6. Risks
| Risk | Mitigation |
|---|---|
| A Howlader user sees MF data (or reverse) through a shared helper | Separate token audience; MF routes reject FOS tokens and FOS routes reject MF tokens; separate collections/database; dependency-cruiser rule "no Howlader module imports `microfinance` and vice versa"; isolation integration tests (NFR-MF-SEC-002) |
| Manual entry errors in amount receivable | Review step with amount in words; adjustments only with reason and audit; NID/mobile duplicate warnings |
| Money computed wrongly (no ERP to compare) | Outstanding = opening + adjustments − counted collections, recomputed in the same transaction; nightly integrity job compares cached vs recomputed (FR-MF-078) |
| Duplicate collection on flaky network | UUIDv7 idempotency (FR-MF-072) |
| Legal/regulatory status unclear (cooperative vs. MRA-licensed NGO-MFI) | Owner/counsel confirm (OQ-02); default: registered cooperative under the Cooperative Societies Act; registration number recorded in settings |
| Staff-app fixes not reaching this app | Upstream port log (`04-architecture.md §9`) reviewed each phase |
| Personal data (NID) leak | Masking, permission `mf.customer.nid.view`, no PII in logs/notifications, encrypted local DB |

## 7. Scale assumptions (to confirm, OQ-30)
Branches 1–10 at start, field staff ≤ 50, customers ≤ 10,000, active loans ≤ 10,000, collections ≤ 3,000/day. Well inside the existing cluster's capacity.
