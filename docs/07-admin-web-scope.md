# 07 — Admin-web scope (Microfinance menu)

The Microfinance pages live in the **existing admin-web** (Next.js static export, client-side only), as one sidebar section. All rules of `admin-web/CLAUDE.md` apply (generated types, tokens only, i18n bn + en, DataTable patterns, 403 handling, no tokens in storage). Requirement IDs: FR-MF-400…405 plus the shared FR-MF rows with repo `W`.

## 1. Entry, session and gating
| Rule | Detail |
|---|---|
| Visibility | The section appears when the Howlader flag `module.microfinance` is on **and** an MF session exists. A Howlader user with a linked MF account gets the MF session silently through `POST /mf/auth/exchange` on first open; without a link the section is hidden (no error). |
| MF-only admins | Login page has a business choice (`হাওলাদার` / `আশার আলো`, remembered per browser — a preference only, no token) or `/login?biz=mf`; they see only the Microfinance section. |
| Tokens | MF access token in memory (feature `mf-session`), refresh cookie `mf_rt`. Logging out of Howlader also clears the MF session. |
| Per-tab gating | Each tab requires its MF sub-flag and `mf.*` key (from `GET /mf/auth/me`); a section with one visible tab is a plain item. |
| Context | Header business badge "আশার আলো" (token `biz.mf.*`), branch switcher with MF branches only, ⌘K scoped to MF, tab titles prefixed "আশার আলো · ". |
| Navigation code | `src/app/navigation.ts`: one `SectionDef { id: 'microfinance', title: 'mf-session:section', group: 'business', order: 55, tabs: [...] }` (new `NavGroup` `'business'`, additive); nested sub-groups via route path order below. |

## 2. Sidebar tree (submenus and pages)

```
মাইক্রোফাইন্যান্স / Microfinance                         [badge: pins waiting + conflicts + inbox critical]
├── ড্যাশবোর্ড / Dashboard                 /mf                         mf.report.view           mf.module.reports
├── দেখার বিষয় / Needs attention           /mf/inbox                   mf.inbox.view            mf.module.inbox
├── গ্রাহক / Customers                     /mf/customers               mf.customer.view         mf.module.customers
│   ├── নতুন গ্রাহক / New customer         /mf/customers/new           mf.customer.create
│   ├── গ্রাহক বিস্তারিত (hidden)          /mf/customers/view?id=      mf.customer.view
│   ├── ম্যাপ / Map                         /mf/map                     mf.customer.view
│   └── আমদানি / Import (proposed)         /mf/customers/import        mf.customer.import
├── ঋণ ও বকেয়া / Loans & dues              /mf/loans                   mf.loan.view             mf.module.customers
│   ├── মেয়াদোত্তীর্ণ / Matured unpaid      /mf/loans?maturedUnpaid=1
│   └── আজকের কিস্তি / Due today            /mf/loans?dueToday=1
├── আদায় / Collections                    /mf/collections             mf.collection.view       mf.module.collections
│   └── সমস্যা / Conflicts                 /mf/collections/conflicts   mf.collection.resolve
├── ভিজিট / Visits                         /mf/visits                  mf.visit.view            mf.module.visits
├── প্রতিশ্রুতি / Promises                  /mf/promises                mf.promise.view          mf.module.promises
│   └── কথা রাখেননি / Broken               /mf/promises?state=broken
├── লোকেশন পিন / Pins & approvals          /mf/pin-approvals           mf.pin.approve           mf.module.customers
├── কর্মী / Staff
│   ├── হাজিরা / Attendance                /mf/attendance              mf.attendance.view       mf.module.attendance
│   ├── ছুটি / Leave                       /mf/attendance/leave        mf.attendance.manage
│   ├── লাইভ ম্যাপ / Live map               /mf/live                    mf.location.view         mf.module.location
│   ├── ট্র্যাকিং / Tracking health         /mf/tracking                mf.location.view
│   └── রুট / Routes                        /mf/routes                  mf.location.history.view
├── রিপোর্ট / Reports                      /mf/reports                 mf.report.view           mf.module.reports
├── নোটিশ / Notices                        /mf/notices                 mf.notice.broadcast      mf.module.notifications
└── প্রশাসন / Administration  (admins only)
    ├── শাখা / Branches                    /mf/admin/branches          mf.branch.view (edit: mf.branch.manage)
    ├── ব্যবহারকারী / Users                 /mf/admin/users             mf.user.view
    ├── অনুমতি / Permissions               /mf/admin/permissions       mf.rbac.view
    ├── ডিভাইস / Devices                    /mf/admin/devices           mf.device.manage
    ├── সেটিংস / Settings                   /mf/admin/settings          mf.settings.manage
    ├── ছুটির দিন ও শিফট / Calendar          /mf/admin/calendar          mf.settings.manage
    ├── ফিচার / Feature flags               /mf/admin/flags             mf.flag.manage
    ├── অডিট / Audit log                    /mf/admin/audit             mf.audit.view
    ├── ছবি / Photos retention              /mf/admin/photos            mf.media.delete
    └── সিস্টেম / System                    /mf/admin/system            mf.settings.manage
```
"Admin-only info only for admins": the whole **Administration** group, the full NID, exports, loan adjustments/write-offs, audit and system pages are gated by keys that field staff and (mostly) branch managers do not hold by default (§4 of `02-requirements.md`). Every hidden button is also refused by the server (403), which the UI handles with a message.

## 3. Pages (default sort, primary actions, key components)

| Page | Content | Default sort | Primary actions | FR |
|---|---|---|---|---|
| Dashboard `/mf` | KPI cards (collected today/month, outstanding, arrears, matured unpaid, due today, promises today, broken without follow-up, visits today, present/late/absent, pins waiting, conflicts); per-day collection chart; branch table; top staff; each KPI links to its filtered list; "as of" time | — | branch switch, date range | 200 |
| Needs attention `/mf/inbox` | Severity-sorted items | severity, age | resolve, snooze, open | 206 |
| Customers `/mf/customers` | DataTable (code, name + father's name, branch, phone, outstanding, arrears, days overdue, maturity, pay state, promise state, last visit, assignee); filter bar = FR-MF-044 filters; page sizes 100/500/1000; card list < 640 px | `-daysOverdue` | New customer, export, bulk assign | 044, 052 |
| Customer drawer / detail | Tabs: Overview (profile, guarantor, phones, NID masked + "show" if permitted), Loans (cards with schedule), Collections, Visits, Promises, Pin (map, history), Timeline, History (field edits) | — | Edit, add loan, adjust (if key), close/reopen, transfer, set/delete pin, add phone | 042–053, 143 |
| New customer `/mf/customers/new` | Form sections (customer, guarantor, loan, instalment plan optional) with live duplicate check; review step with amount in words | — | Save (confirm dialog naming name + amount) | 040, 041, 404 |
| Map `/mf/map` | Pay-state pins, clusters, filters, no-location list, drag pin (approver) | — | set pin | 143, 144 |
| Import (proposed) | Template download, upload, dry-run table, commit | — | commit | 050 |
| Loans `/mf/loans` | Loan no., customer, branch, taken on, maturity, receivable, paid, adjustments, outstanding, arrears, status | `maturityDate` | open, adjust, close/write-off | 060–067 |
| Collections `/mf/collections` | Date range, branch, staff, method, status, flags; totals by method/staff; drawer with map, photo, audit | `-recordedAt` | void (ReasonDialog, names amount + customer), print receipt | 073–080 |
| Conflicts | Conflict code, suggested action | oldest | resolve | 074 |
| Visits | Date range, staff, outcome; map toggle; photo viewer | `-checkInAt` | — | 106 |
| Promises | Due today/next 7/15 days, broken, partial, without follow-up | `promisedDate` | open customer | 120–124 |
| Pins & approvals | Queue with side-by-side map (current vs proposed), distance, photo, staff | oldest | approve / reject (reason) | 142 |
| Attendance | Day grid / month summary per staff; events with selfies; override and correction dialogs | staff | correct, override | 162–165 |
| Live map / Tracking / Routes | as Howlader pages on MF data | — | — | 173, 174 |
| Reports | Portfolio (ageing), Collections (day/staff/method), Collection sheet (printable per staff/day), Staff performance, Promise fulfilment; export CSV/XLSX/PDF | — | export | 201–205 |
| Notices | List with read counts; compose | newest | send | 186 |
| Branches | Code, names, address, map point, default shift, weekly off, active; counts of customers/loans/users | code | create, edit, deactivate (409 shows counts) | 028, 029 |
| Users | Name, phone, role, branches (multi-select chips), employee code, device status, last login, linked Howlader user (SA) | name | create (shows temporary password once), edit branches/role, reset password, deactivate | 021–026 |
| Permissions | Matrix role × key with branch and user overrides; effective view per user with source | — | set override (reason) | 024 |
| Devices | Pending approvals first | status | approve, unbind | 025 |
| Settings | Grouped forms for every key in `02-requirements.md §5`, per-branch override where allowed, diff + reason on save | — | save | 012 |
| Calendar | MF holidays and shifts | date | add, delete | 162 |
| Feature flags | MF sub-flags with branch overrides | — | toggle (reason) | 013 |
| Audit | Filters actor/action/entity/date; diff view | `-at` | export | 208 |
| System | MF health, jobs last run, change-feed seq | — | — | 018 |

## 4. Feature folders and boundaries
`src/features/mf-session` (token, exchange, client, me, flags, business context) is the only MF feature others import (via `index.ts`); `mf-dashboard`, `mf-inbox`, `mf-customers`, `mf-loans`, `mf-collections`, `mf-visits`, `mf-promises`, `mf-pins`, `mf-attendance`, `mf-tracking`, `mf-reports`, `mf-notices`, `mf-admin` (branches, users, permissions, devices, settings, calendar, flags, audit, photos, system). eslint-plugin-boundaries rule: `mf-*` features never import Howlader features and Howlader features never import `mf-*` (except `shell` reading the section list). Query keys `['mf-<feature>', resource, params]`. i18n namespaces `mf-*` in `bn.json` and `en.json`.

## 5. Tests (admin-web)
MSW handlers from the MF OpenAPI examples; component tests for the customer form (validation, duplicate warning, amount in words), money dialogs, permission gating; Playwright journeys: (1) linked owner opens Microfinance via exchange, creates branch, user with two branches, customer + loan; (2) branch manager sees only own branches' customers (other branch id → 404 page); (3) void a collection with reason; (4) approve a pin; (5) MF-only admin login sees only the MF section; axe on every MF page at 390 px and 1440 px.

## 6. What the app's office section does (and leaves to admin-web)
The app has a small, online-only office section under "আরও" (FR-MF-307; as built 2026-12-14). It covers what a branch manager checks in the field. Every decision that needs a form, a reason or money stays in admin-web.

| In the app (read, or a one-tap decision) | Left to admin-web |
|---|---|
| Today's numbers (`GET /mf/dashboard/overview`) | All reports, exports, ageing |
| Inbox, with "নিষ্পত্তি" (`POST /mf/inbox/{id}/resolve`) | Snooze, assign, the full inbox history |
| Staff on duty, as a list and on a map, with fix time and grade (`GET /mf/location/latest`, FR-MF-330) | Route history, stops, tracking health detail |
| Broken promises nobody followed up | Promise reports |
| Pin approvals: approve / reject (`POST /mf/pin-proposals/{id}/decision`) | Pin history, deleting a pin |
| Collection conflicts, read only | Resolving a conflict (apply to another loan, apply anyway, refund, void, always with a note) |
| Today's collections in labelled groups, read only (FR-MF-329) | Voiding a collection, any money correction |

Each app list is gated by its own `mf.*` key and module flag (ADR-MF-023), the same gates admin-web uses for its pages. The app never stores office rows.
