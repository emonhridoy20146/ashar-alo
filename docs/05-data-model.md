# 05 — Data Model (Ashar Alo)

## 1. Conventions (server, MongoDB)
- Database: `MF_DB_NAME` (default `ashar_alo`) on the existing Atlas cluster, own Mongoose connection (`useDb`). Every collection name starts with `mf_` (FR-MF-002) so a mistaken read on the wrong connection finds nothing.
- `_id` ObjectId (24-hex string in the API). Client-created entities carry `clientId` (UUIDv7) with a unique index.
- Every document: `createdAt`, `updatedAt` (UTC), `version` (optimistic concurrency), `schemaVersion`.
- Money `…Poisha` integers. Business dates `YYYY-MM-DD` (Asia/Dhaka) strings. Geo: GeoJSON Point `[lng, lat]` + `2dsphere`.
- `branchId` on every branch-scoped document (index prefix, scope filter).
- Nothing with money or audit meaning is ever deleted; soft states only (`voided`, `closed`, `cancelled`, `deletedAt`).
- Personal data fields: `nid`, `phone`, `phones`, `guarantor.*`, `fatherName`, `motherName`, `address` — never copied into logs, audit `before/after` keeps them (audit is protected), notifications never carry them.
- Migrations: `src/modules/microfinance/migrations/NNNN-*.ts`, forward-only, idempotent, run on the MF connection.

## 2. Collections

### 2.1 Identity and access

**mf_users**
```json
{ "_id": "…", "name": { "bn": "সুমাইয়া আক্তার", "en": "Sumaiya Akter" }, "phone": "+8801700000001", "username": null,
  "passwordHash": "$argon2id$…", "mustChangePassword": true, "role": "mf_field_staff",
  "branchIds": ["<homeBranchId>", "<otherBranchId>"], "employeeCode": "AA-FS-007", "photoMediaId": null,
  "shiftId": null, "linkedFosUserId": null, "active": true, "locale": "bn", "digits": "bn",
  "privacyNoticeAcceptedVersion": null, "lastLoginAt": null, "passwordChangedAt": null }
```
Indexes: `{phone:1}` unique · `{username:1}` unique sparse · `{employeeCode:1}` unique · `{branchIds:1, role:1, active:1}` · `{linkedFosUserId:1}` unique sparse.
`role`: `mf_super_admin | mf_area_manager | mf_branch_manager | mf_field_staff | mf_viewer`.

**mf_sessions** `{ userId, familyId, refreshTokenHash, deviceId, client: app|web, via: password|exchange, userAgent, ip, createdAt, lastUsedAt, expiresAt, revokedAt, revokedReason }` — `{refreshTokenHash:1}` unique, `{userId:1, revokedAt:1}`, TTL `expiresAt`.
**mf_login_attempts** `{ key, at, success }` — TTL 1 day.
**mf_devices** `{ userId, deviceId, model, osVersion, appVersion, status: active|pending|revoked, approvedBy, approvedAt, lastSeenAt, deviceState }` — `{userId:1, status:1}`, `{deviceId:1}`.
**mf_tracking_tokens** `{ userId, deviceId, sessionId, tokenHash, expiresAt, revokedAt, revokedReason }` — `{tokenHash:1}` unique, TTL `expiresAt + 7 d`.
**mf_permission_overrides** `{ level: branch|user, branchId?, role?, userId?, key, effect: allow|deny, reason, setBy, setAt }` — unique partial indexes as Howlader.
**mf_idempotency_records** `{ _id: "<scope>:<key>", scope, payloadHash, state, statusCode, response, createdAt }` — TTL 30 days on `createdAt` (collections keep `clientId` unique forever, so replays after 30 d still dedupe via the collection itself).

### 2.2 Organisation and configuration

**mf_branches**
```json
{ "_id": "…", "code": "GLC", "name": { "bn": "গলাচিপা শাখা", "en": "Galachipa Branch" },
  "address": "…", "phone": "+8801700000099", "district": "Patuakhali", "upazila": "Galachipa",
  "location": { "type": "Point", "coordinates": [90.42, 22.16] }, "defaultShiftId": null,
  "weeklyOffDays": ["fri"], "active": true, "codeLocked": false }
```
Indexes: `{code:1}` unique · `{active:1}` · `{location:"2dsphere"}` sparse. `codeLocked` turns true when the first loan or receipt uses the code.

**mf_settings** `{ _id: key, value, branchOverrides: [{ branchId, value }], updatedBy, updatedAt, version }`.
**mf_feature_flags** `{ _id: "mf.module.collections", enabled, branchOverrides: [{branchId, enabled}], description, owner, reviewBy }`.
**mf_holidays** `{ date, name {bn,en}, branchIds: [] (empty = all MF branches) }` — `{date:1}`.
**mf_shifts** `{ name, start "09:00", end "17:00", weeklyOffDays, lateGraceMin, breakLimitMin, breakWindows[], branchId|null }`.
**mf_counters** `{ _id: "loanNo:GLC:26" | "changefeed" | "notice", value }`.

### 2.3 Customers and loans

**mf_customers**
```json
{ "_id": "…", "branchId": "…", "code": "GLC-000123", "memberNo": "১২৩",
  "name": { "bn": "রহিমা বেগম", "en": "Rahima Begum" },
  "fatherName": "আব্দুল করিম", "motherName": "জোবেদা খাতুন",
  "phone": "+8801700000002",
  "phones": [ { "number": "+8801700000003", "label": "spouse", "of": "customer", "addedBy": "…", "addedAt": "…" } ],
  "address": { "line": "গ্রাম: চরকাজল, ইউনিয়ন: …", "village": "চরকাজল", "union": "…", "upazila": "Galachipa", "district": "Patuakhali" },
  "nid": "1990123456789", "nidLast4": "6789", "nidHash": "sha256:…",
  "guarantor": { "name": "মোঃ সেলিম", "phone": "+8801700000004", "address": "…", "relation": "neighbour" },
  "photoMediaId": null,
  "location": { "type": "Point", "coordinates": [90.41, 22.15] }, "locationStatus": "ok|missing",
  "locationSource": "proposal|direct|import", "locationSetAt": "…",
  "assigneeId": null, "status": "active|inactive|closed", "closedReason": null,
  "payState": "onTrack", "promiseCycle": { "state": "none|open|broken|partial|resolved", "promiseId": null, "since": null },
  "totals": { "activeLoans": 1, "outstandingPoisha": 1250000, "arrearsPoisha": 0, "maturedUnpaid": false, "daysOverdue": 0 },
  "searchText": "rahima begum রহিমা বেগম আব্দুল করিম 01700000002 6789 glc-000123 glc-26-00042",
  "note": "", "createdBy": "…" }
```
Indexes: `{branchId:1, status:1, payState:1}` · `{branchId:1, "totals.daysOverdue":-1}` · `{nidHash:1}` unique partial (`nidHash` exists) · `{phone:1}` · `{"phones.number":1}` · `{code:1}` unique · `{assigneeId:1}` sparse · `{location:"2dsphere"}` · text or Atlas Search on `searchText` · `{branchId:1, "promiseCycle.state":1}`.
`nidHash` = sha256(normalized NID + server pepper) used for uniqueness and search by full NID without scanning; `nid` itself is stored for display to `mf.customer.nid.view` holders (field-level encryption: OQ-31, default Atlas encryption at rest only).
`totals`, `payState`, `promiseCycle` are derived caches updated in the same transaction as their sources.

**mf_customer_history** `{ customerId, field, before, after, reason, by, at }` — `{customerId:1, at:-1}`.

**mf_loans**
```json
{ "_id": "…", "customerId": "…", "branchId": "…", "loanNo": "GLC-26-00042", "bookLoanNo": null,
  "openingReceivablePoisha": 1500000, "receivableAsOf": "2026-12-10",
  "principalPoisha": null, "takenOn": "2026-08-01", "maturityDate": "2027-07-31",
  "plan": { "instalmentAmountPoisha": 50000, "frequency": "weekly", "firstDueDate": "2026-12-17", "weeklyDay": "wed" },
  "adjustmentsPoisha": 0, "paidPoisha": 250000, "outstandingPoisha": 1250000,
  "lastCollectionAt": "…", "status": "active|paid_off|closed|written_off|cancelled",
  "statusReason": null, "statusBy": null, "statusAt": null, "writtenOffPoisha": 0,
  "note": "", "createdBy": "…" }
```
Indexes: `{loanNo:1}` unique · `{customerId:1, status:1}` · `{branchId:1, status:1, maturityDate:1}` · `{branchId:1, status:1, outstandingPoisha:-1}`.
Instalment lines are **derived** from `plan` (not stored) by `loans/domain/schedule.ts`; `paidPoisha` counts only collections after `receivableAsOf`.

**mf_loan_adjustments** `{ loanId, customerId, branchId, amountPoisha (±), kind: correction|charge|waiver|other, reason, by, at }` — `{loanId:1, at:1}`. Append-only.

**mf_pin_proposals** `{ clientId, customerId, branchId, proposerId, method: gps|map, point, accuracyM, mock, deviceGeo, photoMediaId, note, status: pending|approved|rejected|applied, direct: bool, decidedBy, decidedAt, decisionReason, previousPoint }` — `{clientId:1}` unique · `{branchId:1, status:1, createdAt:-1}` · `{customerId:1, createdAt:-1}`. Also the pin history (direct sets and deletes stored with `method: admin_map|admin_delete`).

### 2.4 Money

**mf_collections**
```json
{ "_id": "…", "clientId": "0193…", "customerId": "…", "loanId": "…", "branchId": "…", "collectorId": "…",
  "amountPoisha": 50000, "method": "cash", "transactionRef": null, "payerName": null, "note": "",
  "receiptNo": "AA-GLC-FS007-261210-0012", "physicalReceiptNo": null,
  "recordedAt": "…", "deviceTime": "…", "receivedAt": "…", "businessDate": "2026-12-10",
  "geo": { "point": {…}, "accuracyM": 12, "mock": false }, "geoUnavailableReason": null,
  "visitId": null, "photoMediaId": null,
  "status": "received|verified|voided|conflict|resolved_applied|resolved_refunded|resolved_voided",
  "counted": true, "conflictCode": null, "resolution": null,
  "flags": ["far_from_pin"], "outstandingAfterPoisha": 1250000,
  "voidedBy": null, "voidReason": null, "payloadHash": "sha256:…" }
```
Indexes: `{clientId:1}` unique · `{receiptNo:1}` unique · `{loanId:1, counted:1}` · `{branchId:1, businessDate:-1}` · `{collectorId:1, businessDate:-1}` · `{status:1, branchId:1}` · `{transactionRef:1}` sparse.
`counted` = status ∈ {received, verified, resolved_applied}; it is the only field the outstanding formula reads.

**mf_receipt_blocks** `{ userId, deviceId, branchCode, staffCode, businessDate, fromSeq, toSeq, issuedAt }` — `{userId:1, deviceId:1, businessDate:1}`.
**mf_cash_deposits** (later, OQ-10) `{ clientId, userId, branchId, amountPoisha, destination, slipMediaId, status, verifiedBy }`.

### 2.5 Field work

**mf_visits** `{ clientId, customerId, loanId?, branchId, userId, checkInAt, checkOutAt, outcome, note, geo, distanceToPinM, flags, photoMediaIds[], businessDate }` — `{clientId:1}` unique · `{customerId:1, checkInAt:-1}` · `{branchId:1, businessDate:-1}` · `{userId:1, businessDate:-1}`.
**mf_notes** `{ clientId, customerId, branchId, authorId, category, text, createdAt, editableUntil }`.
**mf_contact_attempts** `{ clientId, customerId, branchId, userId, channel: call, target: customer|guarantor, phoneIndex, at, outcome }`.
**mf_promises** `{ clientId, customerId, loanId, branchId, createdBy, promisedDate, promisedAmountPoisha, note, geo?, status: open|kept|partially_kept|broken|superseded|cancelled, evaluatedAt, paidTowardPoisha, followUpOf, attempt, supersededBy }` — `{clientId:1}` unique · `{loanId:1, status:1}` · `{branchId:1, promisedDate:1, status:1}` · `{customerId:1, createdAt:-1}`.

### 2.6 Attendance and location
**mf_attendance_events** `{ clientId, userId, branchId, type, at, deviceTime, geo, mock, selfieMediaId, selfiePending, source: app|correction|system, flags }` — `{clientId:1}` unique · `{userId:1, at:1}`.
**mf_attendance_days** `{ userId, branchId, businessDate, status, firstIn, lastOut, lateMin, lateKind, halfDay, breakMin, overBreakMin, overtimeMin, override {status, reason, by, at}, overrideHistory[] }` — `{userId:1, businessDate:1}` unique.
**mf_leave_requests** `{ userId, branchId, type, from, to, reason, status, decidedBy, decisionReason }`.
**mf_location_points** time-series (`timeField: t`, `metaField: {userId, deviceId}`), TTL `mf.location.retentionDays` — fields `lat, lng, acc, spd, hdg, bat, mock, lowAccuracy`.
**mf_location_latest** `{ _id: userId, point, at, battery, onBreak, mock }`.
**mf_location_states** `{ userId, deviceId, kind, at, details }` TTL 90 d · **mf_tracking_incidents** `{ userId, kind, openedAt, closedAt }` TTL 365 d.

### 2.7 Media, notifications, inbox, reports, audit, sync
**mf_media** `{ ownerUserId, kind: visit|attendance_selfie|pin|collection|customer_photo|deposit_slip, storageKey: "mf/…", sha256, sizeBytes, contentType, capturedAt, confirmedAt, deletedAt }` — `{sha256:1}`, `{ownerUserId:1, createdAt:-1}`.
**mf_notifications** `{ userId, type, title{bn,en}, body{bn,en}, data, readAt, createdAt }` TTL 90 d · **mf_push_tokens** `{ userId, deviceId, fcmToken, updatedAt }` · **mf_notices** `{ title{bn,en}, body{bn,en}, branchIds, roles, requireAck, senderId, recipients: [{userId, ackAt}] }`.
**mf_inbox_items** `{ type, severity, branchId, entity, entityId, key (dedupe), status: open|resolved|snoozed, snoozeUntil, resolvedBy }` — `{key:1}` unique partial(open) · `{branchId:1, status:1, severity:1}`.
**mf_portfolio_snapshots** `{ businessDate, branchId, userId|null, loans, receivablePoisha, collectedPoisha, outstandingPoisha, arrearsPoisha, buckets {d1_30, d31_60, d61_90, d90p}, maturedUnpaidCount, maturedUnpaidPoisha }` — `{businessDate:1, branchId:1, userId:1}` unique.
**mf_exports** `{ kind, params, status, storageKey, requestedBy, expiresAt }` TTL.
**mf_audit_logs** `{ actorId, actorRole, action, entity, entityId, branchId, before, after, reason, ip, userAgent, deviceId, at, requestId, prevHash, hash }` — `{at:-1}`, `{entity:1, entityId:1, at:-1}`, `{actorId:1, at:-1}`, `{branchId:1, at:-1}`. No update/delete API.
**mf_sync_changes** `{ seq (unique), userIds[], branchId, fanoutBranchId, entity, entityId, op: upsert|delete, reason, at }` — `{seq:1}` unique, `{userIds:1, seq:1}`, `{fanoutBranchId:1, seq:1}`, TTL 30 d on `at` (older cursor → 410 → bootstrap).
**mf_device_sync_state** `{ userId, deviceId, lastPullAt, lastPushAt, cursor, deviceState }`.

### 2.8 Settings rows that exist in Howlader collections
Only `settings`: `microfinance.legalApproved`, `microfinance.legalReference` (existing keys) and `feature_flags`: `module.microfinance` (existing). Nothing else MF is written to the Howlader database.

## 3. App local database (drift, encrypted)

Conventions as staff-app: money INTEGER poisha; times INTEGER epoch ms UTC; business dates TEXT; common columns `client_id`, `server_id`, `sync_state` (`synced|queued|sending|conflict|failed`), `updated_at`, `server_version`. Only the user's MF scope is stored. `schemaVersion` starts at 1.

| Table | Key columns | Indexes | Notes |
|---|---|---|---|
| `customers` | `server_id PK`, `branch_id`, `code`, `member_no`, `name_bn`, `name_en`, `father_name`, `mother_name`, `phone`, `address_json`, `nid_last4`, `nid` (null unless permitted), `guarantor_json`, `lat`, `lng`, `location_status`, `assignee_id`, `status`, `pay_state`, `samity_id`, `samity_code`, `samity_name_bn`, `samity_name_en`, `promise_state`, `promise_cycle_json`, `outstanding_poisha`, `arrears_poisha`, `days_overdue`, `matured_unpaid`, `due_today`, `activity_json`, `search_text`, `server_updated_at` | `(branch_id, pay_state)`, `(days_overdue)`, `(promise_state)`, `(lat,lng)`, FTS5 `search_text` | replaced by pull upserts; deleted on tombstone after own pending mutations are done |
| `customer_phones` | `(customer_id, number) PK`, `label`, `of`, `added_by_name`, `state` (`synced|queued|failed`) | `(customer_id)` | numbers kept for call intents; never logged |
| `loans` | `server_id PK`, `customer_id`, `branch_id`, `loan_no`, `book_loan_no`, `opening_receivable_poisha`, `receivable_as_of`, `taken_on`, `maturity_date`, `plan_json`, `adjustments_poisha`, `paid_poisha`, `outstanding_poisha`, `status`, `server_updated_at` | `(customer_id, status)`, `(maturity_date)` | estimated outstanding computed in query: `outstanding_poisha − Σ local unsynced collections` |
| `instalment_lines` | `(loan_id, seq) PK`, `due_date`, `amount_poisha`, `paid_poisha`, `status` | `(due_date)` | derived from the server's lines in the `loan` item |
| `collections` | `client_id PK`, `server_id`, `customer_id`, `loan_id`, `amount_poisha`, `method`, `transaction_ref`, `receipt_no UNIQUE`, `physical_receipt_no`, `payer_name`, `note`, `recorded_at`, `device_time`, `lat`, `lng`, `accuracy_m`, `mock`, `visit_client_id`, `photo_media_client_id`, `status` (`queued|received|verified|voided|conflict|resolved_*`), `conflict_code`, `resolution_text`, `flags_json`, `outstanding_after_poisha`, `collector_id`, `collector_name`, `sync_state` | `(recorded_at DESC)`, `(customer_id)`, `(loan_id, status)` | own + branch 60 days; never deleted while queued/failed |
| `receipt_blocks` | `id PK`, `prefix`, `business_date`, `from_seq`, `to_seq`, `last_used` | `(business_date)` | |
| `visits` | `client_id PK`, `server_id`, `customer_id`, `user_id`, `user_name`, `check_in_at`, `check_out_at`, `outcome`, `note`, `lat`, `lng`, `accuracy_m`, `mock`, `distance_to_pin_m`, `photo_media_client_ids_json`, `sync_state` | `(customer_id, check_in_at DESC)` | |
| `notes` | `client_id PK`, `server_id`, `customer_id`, `author_name`, `category`, `text`, `created_at`, `editable_until`, `sync_state` | `(customer_id, created_at DESC)` | |
| `contact_attempts` | `client_id PK`, `customer_id`, `target`, `phone_index`, `at`, `outcome`, `sync_state` | | number never stored |
| `promises` | `client_id PK`, `server_id`, `customer_id`, `loan_id`, `promised_date`, `promised_amount_poisha`, `status`, `note`, `follow_up_of`, `follow_up_id`, `attempt`, `created_by_name`, `reminder_scheduled`, `sync_state` | `(promised_date, status)` | |
| `pin_proposals` | `client_id PK`, `server_id`, `customer_id`, `method`, `lat`, `lng`, `accuracy_m`, `device_geo_json`, `photo_media_client_id`, `note`, `status`, `decision_reason`, `sync_state` | | approvers also see branch pending ones (online in Admin tab) |
| `attendance_events` | `client_id PK`, `type`, `at`, `device_time`, `lat`, `lng`, `accuracy_m`, `mock`, `selfie_media_client_id`, `selfie_pending`, `sync_state` | `(at)` | |
| `attendance_days` | `business_date PK`, `status`, `first_in`, `last_out`, `break_min`, `late_min`, `late_kind`, `half_day`, `over_break_min`, `overtime_min`, `override_json` | | server's values replace local estimates |
| `leave_requests` | `client_id PK`, `server_id`, `type`, `from_date`, `to_date`, `reason`, `status`, `decision_reason`, `sync_state` | | |
| `samities` | `id PK`, `branch_id`, `code`, `name_bn`, `name_en`, `note`, `active`, `version`, `updated_at` | | the user's samities, as the server scopes them (FR-MF-230); deleted on a scope tombstone; no unsynced work points at it |
| `branches` | `server_id PK`, `code`, `name_bn`, `name_en`, `lat`, `lng`, `weekly_off_json` | | user's branches |
| `staff` | `server_id PK`, `name_bn`, `name_en`, `employee_code`, `branch_ids_json` | | colleagues, names only |
| `shifts`, `holidays` | as server | | |
| `notices` | `server_id PK`, `title_bn`, `title_en`, `body_bn`, `body_en`, `require_ack`, `sender_name`, `created_at`, `acked_at`, `ack_state`, `ack_mutation_id` | | |
| `notifications` | `server_id PK`, `type`, `title`, `body`, `data_json`, `read_at`, `created_at` | | 90 days |
| `media_queue` | `client_id PK`, `kind`, `local_path`, `sha256`, `size_bytes`, `captured_at`, `owner_entity`, `owner_client_id`, `server_media_id`, `state`, `attempts`, `next_attempt_at`, `last_error`, `last_attempt_at` | `(state, next_attempt_at)` | purged 7 days after confirm |
| `outbox` | `mutation_id PK`, `entity`, `op`, `payload_json`, `depends_on_json`, `created_at`, `state` (`pending|sending|done|failed`), `attempts`, `next_attempt_at`, `last_error` | `(state, created_at)` | never deleted while pending/failed; done purged after 7 days |
| `id_map` | `client_id PK`, `entity`, `server_id` | | |
| `sync_state` | single row: `pull_cursor`, `last_pull_at`, `last_push_at`, `server_offset_ms`, `bootstrap_done`, `bootstrap_stage` | | |
| `location_queue` | `id PK AUTOINCREMENT`, `t`, `lat`, `lng`, `acc`, `spd`, `hdg`, `alt`, `act`, `bat`, `chg`, `mock` | `(t)` | cap 20,000 |
| `kv_settings` | `key PK`, `value_json` | | settings subset, permissions, flags, me, caches |
| `consents` | `version PK`, `accepted_at` | | |

Wipe rules: logout wipes the DB only after the outbox, media queue and location queue are empty (FR-MF-308); remote unbind uploads first if possible; 5 wrong PINs keep the encrypted queue until the same user logs in again.
