# 06 — API Contract Outline (`/api/v1/mf/...`)

This is the outline that field-api turns into `docs/openapi.yaml` paths and schemas (**contract first**, roadmap A2). It is additive to `/api/v1`: no existing Howlader path or schema changes meaning. When this outline and `openapi.yaml` disagree after A2, `openapi.yaml` wins and this file is updated.

## 1. Conventions (differences from `field-api/docs/05-api-contract.md` only)

| Topic | Rule |
|---|---|
| Base | `https://<api-host>/api/v1/mf` |
| OpenAPI tags | `mf-auth`, `mf-admin` (users, rbac, branches, settings, flags, devices), `mf-customers`, `mf-loans`, `mf-collections`, `mf-field` (visits, notes, promises, pins), `mf-attendance`, `mf-location`, `mf-sync`, `mf-media`, `mf-notifications`, `mf-reports`, `mf-audit` |
| Schema names | Prefixed `Mf` (`MfCustomer`, `MfLoan`, …) so generated clients never mix them with Howlader types |
| Auth | `Authorization: Bearer <mf access token>` (`aud: mf`). Native tracking: `Authorization: Tracking <mf tracking token>` on `/mf/location/points` and `/mf/location/state` only. Web refresh cookie `mf_rt` (`HttpOnly; Secure; SameSite=Strict; Path=/api/v1/mf/auth`). |
| Client header | `X-Client: ashar-alo/0.1.0 (android 11; Redmi 9A)` or `admin-web/x.y.z`; `X-Device-Id` (app) |
| Gates | `module.microfinance` off → 403 `FEATURE_DISABLED` on every MF path (except `/mf/meta/app-config`, which then says `enabled: false`); sub-flag off → 403 `FEATURE_DISABLED` with `details.flag` |
| Scope | Out-of-scope customer-linked id → 404 `NOT_FOUND` |
| Idempotency | `Idempotency-Key` required on `POST /mf/collections`, `POST /mf/collections/{id}/void`, `POST /mf/collections/{id}/resolve`, `POST /mf/customers`, `POST /mf/loans`, `POST /mf/loans/{id}/adjustments`; implicit in `/mf/sync/push` |
| Concurrency | `ETag`/`If-Match` on PATCH of customers, loans, users, branches, settings |
| Pagination | `{ items, nextCursor }`, `limit` ≤ 100; `GET /mf/customers` also `offset` and `limit` ≤ 1000 with `includeTotal` |
| Money / time | `…Poisha` integers; ISO UTC timestamps; `YYYY-MM-DD` Dhaka business dates |

### 1.1 New error codes
| Code | HTTP | When |
|---|---|---|
| `TOKEN_AUDIENCE_MISMATCH` | 401 | FOS token on `/mf/*` or MF token on a Howlader route |
| `NID_DUPLICATE` | 409 | NID already used by an MF customer (`details.existing` only if in scope) |
| `BRANCH_IN_USE` | 409 | Deactivating a branch with active loans/users (`details.activeLoans`, `details.users`) |
| `BRANCH_CODE_LOCKED` | 409 | Changing a code already used in loan/receipt numbers |
| `LOAN_NOT_ACTIVE` | 409 | Admin action that needs an active loan (adjust plan, write-off twice) |
| `ACTIVE_LOAN_LIMIT` | 422 | More active loans than `mf.loans.maxActivePerCustomer` |
| `NOT_LINKED` | 404 | `/mf/auth/exchange` for a Howlader user with no linked MF account |
| `OFF_DUTY` | 422 | Location point/state outside duty (as Howlader) |
Reused: `VALIDATION_FAILED`, `UNAUTHENTICATED`, `PERMISSION_DENIED`, `FEATURE_DISABLED`, `NOT_FOUND`, `IDEMPOTENCY_MISMATCH`, `PRECONDITION_FAILED`, `UPGRADE_REQUIRED`, `DEVICE_NOT_APPROVED`, `ACCOUNT_LOCKED`, `BUSINESS_RULE`, `INVALID_STATE`, `RATE_LIMITED`.

## 2. Shared schemas (outline)

```ts
MfMoney = integer // poisha
MfPoint = { lat: number; lng: number }
MfGeoFix = { lat; lng; accuracyM: number; mock: boolean; at: string; provider?: 'gps'|'network'|'fused' }
MfUserRef = { id: string; name: { bn: string; en?: string }; employeeCode: string }
MfBranchRef = { id: string; code: string; name: { bn: string; en?: string } }

MfCustomerListItem = {
  id; code; memberNo?: string; branch: MfBranchRef;
  name: { bn: string; en?: string }; fatherName: string;
  phone: string;                         // +8801…; masked to 017****5678 only in logs, never in API
  nidLast4: string | null;
  location: { status: 'ok'|'missing'; point?: MfPoint };
  status: 'active'|'inactive'|'closed';
  payState: 'bad'|'missedMany'|'missedOne'|'dueToday'|'onTrack'|'paidOff';
  totals: { activeLoans: number; outstandingPoisha: MfMoney; arrearsPoisha: MfMoney; daysOverdue: number;
            maturedUnpaid: boolean; nextDueDate: string | null; dueTodayPoisha: MfMoney };
  promiseCycle: { state: 'none'|'open'|'broken'|'partial'|'resolved'; promiseId?: string; promisedDate?: string; promisedAmountPoisha?: MfMoney };
  activity: { visitedToday: boolean; lastVisitAt?: string; lastVisitByName?: string;
              paidThisMonthPoisha: MfMoney; lastPaidDate?: string; lastPaidByName?: string };
  assignee?: MfUserRef;
  updatedAt: string;
}
MfCustomer = MfCustomerListItem & {
  motherName: string;
  address: { line: string; village?: string; union?: string; upazila?: string; district?: string };
  nid: string | null;                    // full only with mf.customer.nid.view
  phones: { number: string; label: 'self'|'spouse'|'child'|'parent'|'shop'|'other'; of: 'customer'|'guarantor'; addedBy?: MfUserRef; addedAt?: string }[];
  guarantor: { name: string; phone: string; address: string; relation?: string };
  photo?: { mediaId: string };
  note?: string; closedReason?: string;
  loans: MfLoan[];
  version: number; createdAt; createdBy: MfUserRef;
}
MfLoan = {
  id; loanNo; bookLoanNo?: string; customerId; branchId;
  openingReceivablePoisha: MfMoney; receivableAsOf: string;
  principalPoisha?: MfMoney; takenOn: string; maturityDate: string;
  plan?: { instalmentAmountPoisha: MfMoney; frequency: 'daily'|'weekly'|'monthly'; firstDueDate: string; weeklyDay?: 'sat'|'sun'|'mon'|'tue'|'wed'|'thu'|'fri' };
  lines?: { seq: number; dueDate: string; amountPoisha: MfMoney; paidPoisha: MfMoney; status: 'paid'|'partial'|'due'|'overdue'|'upcoming' }[];
  adjustmentsPoisha: MfMoney; paidPoisha: MfMoney; outstandingPoisha: MfMoney; // < 0 = advance
  arrearsPoisha: MfMoney; missedCount: number; daysOverdue: number; dueToday: boolean; matured: boolean; maturedUnpaid: boolean;
  status: 'active'|'paid_off'|'closed'|'written_off'|'cancelled';
  statusReason?: string; writtenOffPoisha?: MfMoney; lastCollectionAt?: string;
  version: number;
}
MfCollection = {
  id; clientId; customerId; loanId; branchId; collector: MfUserRef;
  amountPoisha; method: 'cash'|'bkash'|'nagad'|'rocket'|'bank_transfer'|string;
  transactionRef?: string; payerName?: string; note?: string;
  receiptNo: string; physicalReceiptNo?: string;
  recordedAt; deviceTime; receivedAt; businessDate;
  geo?: MfGeoFix; geoUnavailableReason?: 'permission_denied'|'location_off'|'timeout'|'no_fix';
  visitId?: string; photoMediaId?: string;
  status: 'received'|'verified'|'voided'|'conflict'|'resolved_applied'|'resolved_refunded'|'resolved_voided';
  counted: boolean; conflictCode?: 'LOAN_CLOSED'|'LOAN_NOT_FOUND'|'CUSTOMER_CLOSED'|'NOT_IN_SCOPE_AT_RECORD_TIME';
  resolution?: { action: string; by: MfUserRef; at: string; note?: string };
  flags: ('far_from_pin'|'mock_location'|'no_location'|'clock_skew'|'late_sync'|'duplicate_txn_ref'|'large_amount'|'same_day_repeat'|'overpaid')[];
  outstandingAfterPoisha: MfMoney;
  void?: { by: MfUserRef; at: string; reason: string };
}
```

## 3. Endpoints

### 3.1 Meta, auth, me (tag `mf-auth`)
| Method & path | Permission | Request → Response | FR |
|---|---|---|---|
| `GET /mf/meta/app-config` | public | → `{ enabled, minVersion, latestVersion, downloadUrl, tileProvider, privacyNoticeVersion, org: {nameBn, nameEn} }` | 017 |
| `POST /mf/auth/login` | public (rate-limited) | `{ login: phone\|username, password, deviceId?, device?: {model, os, appVersion} }` → `{ accessToken, refreshToken? (app), expiresIn, user: MfMe }` · 401 · 403 `DEVICE_NOT_APPROVED` `{pendingDeviceId}` · 423 `ACCOUNT_LOCKED` | 020, 025, 027 |
| `POST /mf/auth/refresh` | refresh token | `{ refreshToken }` (app) / cookie (web) → same as login | 020 |
| `POST /mf/auth/exchange` | Howlader access token (aud fos) | `{}` → `{ accessToken, expiresIn, user: MfMe }` + `mf_rt` cookie · 404 `NOT_LINKED` | 021 |
| `POST /mf/auth/logout` | MF auth | `{ revokeTracking?: true }` → 204 | 030 |
| `POST /mf/auth/password/change` | MF auth | `{ current, next }` → 204 | 026 |
| `GET /mf/auth/me` | MF auth | → `MfMe = { id, name, role, branches: MfBranchRef[], homeBranchId, permissions: string[], flags: Record<string,boolean>, attendanceRequired, mustChangePassword, locale, digits, linkedFos: boolean }` | 024 |
| `GET /mf/auth/sessions` · `DELETE /mf/auth/sessions/{id}` | own / `mf.device.manage` | → `{ items: {id, client, device, lastUsedAt, current}[] }` | 030 |

### 3.2 Administration (tag `mf-admin`)
| Method & path | Permission | Request → Response | FR |
|---|---|---|---|
| `GET /mf/users?branchId&role&active&q` | `mf.user.view` | → page of `MfUser = { id, name, phone, username?, role, branchIds, employeeCode, active, linkedFosUserId?, lastLoginAt, device?: {status, model, lastSeenAt} }` | 023 |
| `POST /mf/users` | `mf.user.manage` | `{ name, phone, username?, role, branchIds[], employeeCode }` → `{ user: MfUser, temporaryPassword }` | 023 |
| `GET /mf/users/{id}` · `PATCH /mf/users/{id}` | view / manage | partial `MfUser` (+ `linkedFosUserId` SA only) → `MfUser` | 021, 023 |
| `POST /mf/users/{id}/reset-password` · `/deactivate` · `/activate` | `mf.user.manage` | `{ reason? }` → `{ temporaryPassword }` / 204 | 023, 026, 031 |
| `GET /mf/rbac/permissions` | `mf.rbac.view` | → `{ items: { key, description{bn,en}, defaults, neverFor[] }[] }` | 024 |
| `GET /mf/rbac/users/{id}/effective` | `mf.rbac.view` | → `{ items: { key, allowed, source: role\|branch\|user\|neverFor } }` | 024 |
| `PUT /mf/rbac/overrides/branch/{branchId}` · `PUT /mf/rbac/overrides/user/{userId}` | `mf.rbac.manage` | `{ role?, key, effect: allow\|deny\|inherit, reason }` → 200 | 024 |
| `GET /mf/branches` · `POST /mf/branches` · `GET/PATCH /mf/branches/{id}` | view / `mf.branch.manage` | `MfBranch = { id, code, name{bn,en}, address, phone, district, upazila, location?, defaultShiftId?, weeklyOffDays, active, codeLocked }` · deactivate via `PATCH {active:false}` → 409 `BRANCH_IN_USE` | 028, 029 |
| `PUT /mf/branches/{id}/location` | `mf.branch.manage` | `{ lat, lng }` → `MfBranch` | 028 |
| `GET /mf/settings` · `PATCH /mf/settings` | any MF user (subset) / `mf.settings.manage` | `{ values: { key: value }, branchOverrides?: {branchId, key, value}[], reason? }` → `{ values, branchOverrides, version }` | 012 |
| `GET /mf/feature-flags` · `PUT /mf/feature-flags/{key}` | `mf.flag.manage` | `{ enabled, branchId?, reason }` → flag | 013 |
| `GET/POST /mf/holidays` · `DELETE /mf/holidays/{id}` · `GET/POST/PATCH /mf/shifts` | any MF user (GET) / `mf.settings.manage` | holiday `{ date, name{bn,en}, branchIds[] }`; shift as §2.2 of data model | 162 |
| `GET /mf/devices?status` · `POST /mf/devices/{id}/approve` · `POST /mf/devices/{id}/unbind` | `mf.device.manage` | → `{ items: MfDevice[] }` | 025 |
| `GET /mf/system/health` | `mf.settings.manage` | → `{ db: ok, changefeedSeq, jobs: {name, lastRunAt, ok}[], counts }` | 018 |

### 3.3 Customers (tag `mf-customers`)
| Method & path | Permission | Request → Response | FR |
|---|---|---|---|
| `GET /mf/customers` | `mf.customer.view` | query: `branchId, status, payState (csv), dueToday, overdue, maturedUnpaid, promisedToday, brokenPromise, noLocation, paidThisMonth=yes\|no, assigneeId, q, near=lat,lng,r, sort, limit, cursor, offset, includeTotal` → `{ items: MfCustomerListItem[], nextCursor, total? , totals?: {outstandingPoisha, arrearsPoisha, customers} }` | 044, 047, 052 |
| `GET /mf/customers/map?bbox&…filters` | `mf.customer.view` | → `{ pins: {id, point, payState, name, outstandingPoisha}[], clusters? }` | 144 |
| `POST /mf/customers` | `mf.customer.create` | `MfCustomerCreate = { branchId, name{bn,en?}, fatherName, motherName, phone, address{line,…}, nid?, guarantor{name, phone, address, relation?}, memberNo?, note?, assigneeId?, loan: MfLoanCreate }` → 201 `MfCustomer` · 409 `NID_DUPLICATE` · `warnings: [{code:'PHONE_IN_USE', customers:[…]}]` | 040, 041 |
| `GET /mf/customers/{id}` | `mf.customer.view` | → `MfCustomer` (`nid` per permission; viewing full NID audited) | 045, 048 |
| `PATCH /mf/customers/{id}` | `mf.customer.edit` | partial fields + `reason` (required for name/father/NID) + `If-Match` → `MfCustomer` | 042 |
| `POST /mf/customers/{id}/close` · `/reopen` | `mf.customer.edit` | `{ reason, code: entered_by_mistake\|left_area\|deceased\|other }` → `MfCustomer` | 046 |
| `POST /mf/customers/{id}/transfer` | `mf.customer.edit` (scope over both) | `{ toBranchId, reason }` → `MfCustomer` | 053 |
| `GET /mf/customers/{id}/timeline?cursor` | `mf.customer.view` | → `{ items: { kind: collection\|visit\|note\|promise\|pin\|loan_event\|adjustment\|edit\|contact, at, by, summary, ref }[] }` | 045 |
| `GET /mf/customers/{id}/history` | `mf.customer.view` | → field change history | 042 |
| `POST /mf/customers/{id}/phones` · `DELETE /mf/customers/{id}/phones/{number}` | `mf.customer.phone.manage` | `{ numbers: {number, label, of}[] }` → `{ phones }` | 043 |
| `POST /mf/customers/duplicates-check` | `mf.customer.create` | `{ nid?, phone?, guarantorPhone? }` → `{ nidTaken: bool, phoneMatches: MfCustomerListItem[] }` | 041 |
| `PUT /mf/customers/{id}/assignee` · `POST /mf/customers/assign` (bulk) | `mf.customer.edit` | `{ assigneeId \| null }` / `{ customerIds[], assigneeId }` | 052 |
| `POST /mf/imports` · `GET /mf/imports/{id}` · `POST /mf/imports/{id}/commit` | `mf.customer.import` | multipart XLSX/CSV → `{ id, rows, valid, errors[], duplicates[] }` (proposed) | 050 |
| `POST /mf/exports` · `GET /mf/exports/{id}` | `mf.customer.export` / `mf.report.export` | `{ kind, params }` → `{ id, status, url? }` | 051, 204 |

### 3.4 Loans (tag `mf-loans`)
| Method & path | Permission | Request → Response | FR |
|---|---|---|---|
| `GET /mf/loans` | `mf.loan.view` | `branchId, status, maturedUnpaid, maturityFrom/To, overdue, q, sort, limit, cursor` → page of `MfLoan & {customer: {id, name, fatherName, code}}` | 060 |
| `POST /mf/loans` | `mf.loan.manage` | `MfLoanCreate = { customerId, openingReceivablePoisha, receivableAsOf?, takenOn, maturityDate, principalPoisha?, plan?, bookLoanNo?, note? }` → 201 `MfLoan` · 422 `ACTIVE_LOAN_LIMIT` | 060, 065 |
| `GET /mf/loans/{id}` | `mf.loan.view` | → `MfLoan & { adjustments: MfAdjustment[], collections: MfCollection[] (last 50) }` | 061, 062 |
| `PATCH /mf/loans/{id}` | `mf.loan.manage` | `{ maturityDate?, plan?, bookLoanNo?, note?, reason }` + `If-Match` → `MfLoan` (receivable never edited here) | 060 |
| `POST /mf/loans/{id}/adjustments` | `mf.loan.adjust` | `{ amountPoisha (±), kind, reason }` → `MfLoan` | 064 |
| `POST /mf/loans/{id}/close` · `/write-off` · `/cancel` · `/reopen` | `mf.loan.adjust` | `{ reason }` → `MfLoan` | 063, 067 |
| `GET /mf/loans/{id}/schedule` | `mf.loan.view` | → `{ lines[], expectedByTodayPoisha, arrearsPoisha, missedCount }` | 062 |

### 3.5 Collections (tag `mf-collections`)
| Method & path | Permission | Request → Response | FR |
|---|---|---|---|
| `POST /mf/collections` | `mf.collection.record` | `Idempotency-Key` = clientId; `{ clientId, customerId, loanId?, amountPoisha, method, transactionRef?, payerName?, note?, receiptNo, physicalReceiptNo?, recordedAt, deviceTime, geo?, geoUnavailableReason?, visitClientId?, photoMediaId? }` → 201 `MfCollection` (or 200 + `Idempotent-Replayed`) · 409 `IDEMPOTENCY_MISMATCH` · conflict cases are 201 with `status: conflict` | 070–077 |
| `GET /mf/collections` | `mf.collection.view` | `from, to, branchId, collectorId, method, status, flag, customerId, loanId, cursor` → `{ items, nextCursor, totals: { countedPoisha, byMethod, byCollector } }` | 080 |
| `GET /mf/collections/{id}` | `mf.collection.view` | → `MfCollection & { audit[] }` | 080 |
| `POST /mf/collections/{id}/void` | `mf.collection.void` | `{ reason }` → `MfCollection` | 075 |
| `GET /mf/collections/conflicts` · `POST /mf/collections/{id}/resolve` | `mf.collection.resolve` | `{ action: apply_to_loan\|apply_anyway\|refund\|void, loanId?, proofMediaId?, note }` → `MfCollection` | 074 |
| `POST /mf/receipt-blocks` | `mf.collection.record` | `{ deviceId, businessDate, size? (default 100) }` → `{ prefix, fromSeq, toSeq }` | 071 |
| `GET /mf/collections/{id}/receipt` | `mf.collection.view` | → receipt data (for web print) | 079 |

### 3.6 Field work (tag `mf-field`)
| Method & path | Permission | Request → Response | FR |
|---|---|---|---|
| `GET /mf/visits` · `GET /mf/visits/{id}` | `mf.visit.view` | `from, to, branchId, userId, outcome, customerId` → `MfVisit = { id, clientId, customerId, user, checkInAt, checkOutAt?, outcome, note?, geo, distanceToPinM?, flags, photos: {mediaId}[] }` | 100, 106 |
| `POST /mf/visits` · `POST /mf/visits/{id}/checkout` | `mf.visit.record` | as sync payloads (online fallback) | 100 |
| `GET /mf/customers/{id}/notes` · `POST /mf/customers/{id}/notes` · `PATCH /mf/notes/{id}` | view / `mf.note.create` | `{ clientId, category, text }` | 104 |
| `GET /mf/promises` | `mf.promise.view` | `from, to (promisedDate), status, state=broken\|partial, branchId, userId, customerId, withoutFollowUp` → `MfPromise = { id, clientId, customerId, loanId, createdBy, promisedDate, promisedAmountPoisha, status, paidTowardPoisha, followUpOf?, attempt, note? }` | 120–124 |
| `POST /mf/promises` · `POST /mf/promises/{id}/cancel` | `mf.promise.create` | `{ clientId, customerId, loanId, promisedDate, promisedAmountPoisha, note?, followUpOf?, geo? }` | 120, 124 |
| `GET /mf/pin-proposals?status&branchId` | `mf.pin.approve` | → `{ items: MfPinProposal[] }` with current pin and distance | 142 |
| `GET /mf/pin-proposals/mine` | `mf.pin.propose` | own proposals | 140 |
| `POST /mf/customers/{id}/pin-proposals` | `mf.pin.propose` | `{ clientId, method: gps\|map, lat, lng, accuracyM?, mock, deviceGeo?, photoMediaId?, note? }` → `{ proposal, applied: bool, direct: bool }` | 140, 141 |
| `POST /mf/pin-proposals/{id}/decision` | `mf.pin.approve` | `{ decision: approve\|reject, reason? }` → proposal | 142 |
| `POST /mf/customers/{id}/location` · `DELETE /mf/customers/{id}/location` | `mf.pin.approve` | `{ lat, lng }` / `{ reason }` → `{ location }` | 143 |

### 3.7 Attendance and location (tags `mf-attendance`, `mf-location`)
| Method & path | Permission | Request → Response | FR |
|---|---|---|---|
| `POST /mf/attendance/events` | `mf.attendance.record` | `{ clientId, type, at, deviceTime, geo?, mock, selfiePending?, geoUnavailableReason? }` → event + day | 160 |
| `GET /mf/attendance/me/today` · `GET /mf/attendance/me/month?month` · `GET /mf/attendance/me/shift` | `mf.attendance.record` | own events/days/summary/shift | 160, 162 |
| `GET /mf/attendance/days?date\|from,to&branchId&userId` · `GET /mf/attendance/events?userId&date` | `mf.attendance.view` | day rows with status, late, breaks, override; raw events with photos | 162 |
| `POST /mf/attendance/corrections` · `PUT /mf/attendance/days/{userId}/{date}/override` | `mf.attendance.manage` | `{ …, reason }` | 164 |
| `GET/POST /mf/leave-requests` · `POST /mf/leave-requests/{id}/decision` · `/cancel` | `mf.leave.request` / `mf.attendance.manage` | leave request rows | 165 |
| `POST /mf/location/tracking-token` | `mf.attendance.record` (app session with device) | → `{ token, expiresAt }` | 171 |
| `POST /mf/location/points` | Tracking or Bearer | gzip `{ deviceId, points: {t, lat, lng, acc, spd?, hdg?, alt?, act?, bat?, chg?, mock}[], states?[] }` → `{ accepted, rejected: {index, reason}[] }` | 170, 171 |
| `POST /mf/location/state` · `POST /mf/location/heartbeat` | Tracking or Bearer | state events / heartbeat | 173 |
| `GET /mf/location/latest?branchId` · `GET /mf/location/route?userId&date` · `GET /mf/tracking/status` · `GET /mf/tracking/gaps?userId&date` | `mf.location.view` / `mf.location.history.view` | latest markers, polyline + stops + visits/collections, health | 173, 174 |

### 3.8 Sync and media (tags `mf-sync`, `mf-media`)
| Method & path | Permission | Request → Response | FR |
|---|---|---|---|
| `GET /mf/sync/bootstrap?cursor` | MF auth (app) | → `{ stage, items: MfSyncItem[], nextCursor, done, serverTime }` | 180 |
| `GET /mf/sync/pull?cursor&limit&deviceState…` | MF auth (app) | → `{ changes: { seq, entity, op: upsert\|delete, id, data? }[], nextCursor, hasMore, serverTime, me: MfMe, settings, flags }` · 410 `CURSOR_EXPIRED` | 180 |
| `POST /mf/sync/push` | MF auth (app) | `{ deviceState?, mutations: { mutationId, entity, op, payload, clientTime }[] (≤ 50) }` → `{ results: { mutationId, status: applied\|replayed\|conflict\|rejected, entityId?, code?, message?, data? }[], serverTime }` | 181 |
| `POST /mf/media/upload-url` | MF auth | `{ kind, contentType, sizeBytes, sha256, capturedAt }` → `{ mediaId, url, headers, expiresAt }` (PUT 5 min) | 103 |
| `POST /mf/media/{id}/confirm` · `GET /mf/media/{id}/url` | owner / scope | → `{ ok }` / `{ url, expiresAt }` (GET 5 min) | 103 |
| `GET /mf/media/retention-preview?month` · `POST /mf/media/purge` | `mf.media.delete` | `{ month, confirm: "DELETE YYYY-MM" }` | 209 |

`MfSyncMutation.entity` enum: `collection`, `visit`, `visit_checkout`, `note`, `promise`, `promise_cancel`, `pin_proposal`, `customer_phone`, `contact_attempt`, `attendance_event`, `attendance_selfie`, `media_link`, `notice_ack`, `leave_request`.
`MfSyncItem.entity` enum: `customer`, `loan`, `collection`, `visit`, `note`, `promise`, `pin_proposal`, `attendance_day`, `leave_request`, `notice`, `notification`, `branch`, `staff`, `shift`, `holiday`.

### 3.9 Notifications, notices, inbox (tag `mf-notifications`)
| Method & path | Permission | Request → Response | FR |
|---|---|---|---|
| `POST /mf/devices/push-token` | MF auth | `{ deviceId, fcmToken }` → 204 | 185 |
| `GET /mf/notifications?cursor` · `POST /mf/notifications/read` | own | list / `{ ids[] \| all }` | 185 |
| `GET /mf/notices` · `POST /mf/notices` · `GET /mf/notices/{id}/recipients` | own / `mf.notice.broadcast` | `{ title{bn,en}, body{bn,en}, branchIds[], roles[], requireAck }` | 186 |
| `GET /mf/inbox?status&severity&type&branchId&from&to` · `POST /mf/inbox/{id}/resolve` · `/snooze` | `mf.inbox.view` | items with link | 206 |

### 3.10 Reports, search, audit (tags `mf-reports`, `mf-audit`)
| Method & path | Permission | Request → Response | FR |
|---|---|---|---|
| `GET /mf/dashboard/overview?from&to&branchId` | `mf.report.view` (staff: own subset via `/mf/reports/me`) | → `{ collections: {today, month, range, perDay[], byMethod}, portfolio: {receivablePoisha, outstandingPoisha, arrearsPoisha, activeLoans, maturedUnpaid: {count, poisha}}, dueToday, promises: {dueToday, next7, kept, broken, brokenWithoutFollowUp}, visits: {today, byOutcome}, attendance: {present, late, absent, onLeave}, pinsWaiting, conflicts, topStaff[] }` — each number with `link` | 200 |
| `GET /mf/reports/portfolio?date&branchId&groupBy=branch\|staff` | `mf.report.view` | rows + ageing buckets | 201 |
| `GET /mf/reports/collections?from&to&branchId&groupBy=day\|staff\|method` · `GET /mf/reports/collection-sheet?userId&date` | `mf.report.view` | rows | 202 |
| `GET /mf/reports/staff-performance?month&branchId` · `GET /mf/reports/me?month` | `mf.report.view` / own | rows / own month | 203, 205 |
| `GET /mf/reports/promises?month&branchId` | `mf.report.view` | fulfilment rates | 125 |
| `GET /mf/search?q` | MF auth | → `{ customers[], staff[], receipts[] }` in scope | 207 |
| `GET /mf/audit?actorId&action&entity&entityId&from&to&cursor` | `mf.audit.view` | → entries with before/after | 016, 208 |

## 4. Worked example — offline collection via sync push

```http
POST /api/v1/mf/sync/push
Authorization: Bearer eyJ…(aud=mf)
X-Client: ashar-alo/0.4.0 (android 11; Redmi 9A)

{ "mutations": [ { "mutationId": "0193b1e2-7c4d-7a10-9f2e-3b8f6a1c2d01", "entity": "collection", "op": "create",
    "clientTime": "2026-12-10T05:12:44Z",
    "payload": { "clientId": "0193b1e2-7c4d-7a10-9f2e-3b8f6a1c2d01", "customerId": "6758…", "loanId": "6758…",
      "amountPoisha": 50000, "method": "cash", "receiptNo": "AA-GLC-FS007-261210-0012",
      "recordedAt": "2026-12-10T05:12:40Z", "deviceTime": "2026-12-10T05:12:40Z",
      "geo": { "lat": 22.151, "lng": 90.412, "accuracyM": 9, "mock": false, "at": "2026-12-10T05:12:38Z" } } } ] }

200 { "results": [ { "mutationId": "0193b1e2-…", "status": "applied", "entityId": "6759…",
        "data": { "status": "received", "outstandingAfterPoisha": 1200000, "flags": [] } } ],
      "serverTime": "2026-12-10T05:13:02Z" }
```
A retry with the same `mutationId` and payload → `"status": "replayed"` with the same `entityId`; same id, different amount → `"status": "rejected", "code": "IDEMPOTENCY_MISMATCH"` (kept in Problems, never silently dropped).

## 5. Contract versioning
- The MF paths land in one field-api minor version (the next after the then-current one, e.g. `1.6x.0`), announced in field-api `docs/CHANGELOG.md` under "Notes for the clients: ashar-alo, admin-web".
- Later MF additions are additive minor versions like every other change; the ashar-alo app pins the contract version in `docs/CHANGELOG.md` and `tool/gen_api.sh`.
