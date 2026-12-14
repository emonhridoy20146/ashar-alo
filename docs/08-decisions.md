# 08 — Decisions (ADR log, Ashar Alo)

Format: **Context · Decision · Alternatives rejected · Consequences.** Statuses: `fixed` (owner decision, not re-opened), `accepted` (recommended by this spec, owner may still change via `10-open-questions.md`), `proposed`.
When implementation starts, ADRs that change field-api or admin-web are mirrored into their `docs/08-decisions.md` (field-api ADR-0xx, admin-web ADR-Wxx) with a link back here.

---

### ADR-MF-001 The microfinance reservation (FR-MF-001) is lifted · fixed (owner decision 2026-12-03)
- **Context.** field-api reserved a `microfinance` module boundary (FR-MF-001/002, ADR-020): no routes, no collections, no UI until legal approval; the flag `module.microfinance` is locked until `microfinance.legalApproved = true` with a document reference. The owner now wants to build the Ashar Alo microfinance product.
- **Decision.** The owner lifts the reservation on 2026-12-03. The lock is opened the way it was designed — a Howlader super admin sets `microfinance.legalApproved = true` and `microfinance.legalReference = "Owner decision 2026-12-03, ADR-MF-001; registration no. <OQ-02>"` (audited) — no code bypass. FR-MF-001 is amended (status active, text replaced); FR-MF-002 (separate `mf_` collections, separate permission set) stays and is strengthened (ADR-MF-002). The reserved Howlader keys `microfinance.view/manage` stay reserved and unused.
- **Alternatives rejected.** Delete the reservation and the lock (loses the documented gate and the off switch); a second backend (owner wants the existing field-api and MongoDB).
- **Consequences.** Regulatory status is recorded, not assumed: the owner confirms whether Ashar Alo is a registered cooperative (Department of Cooperatives, Cooperative Societies Act 2001) or needs MRA licensing (OQ-02). The flag can be switched off at any time; data stays.

### ADR-MF-002 One field-api module `microfinance`, separate database, strict isolation · accepted
- **Context.** Data must live in field-api's existing MongoDB; Howlader modules must stay untouched and isolated; Howlader staff must never see MF data and vice versa.
- **Decision.** All MF backend code is one module `src/modules/microfinance/` with sub-folders (identity, rbac, branches, settings, customers, loans, collections, visits, promises, attendance, location, media, notifications, inbox, reports, audit, sync), routes under `/api/v1/mf`, `dependsOn: []`. Data in a separate logical database (`MF_DB_NAME`, default `ashar_alo`) on the same Atlas cluster, every collection prefixed `mf_`. Business-agnostic pure rules are moved to `src/shared/domain/` and used by both; infrastructure is reached through `core/` with an MF connection parameter. dependency-cruiser forbids imports in both directions.
- **Alternatives rejected.** (a) A `tenantId` field on existing Howlader collections — every Howlader query would need a new filter, one miss leaks data, and Howlader modules would be edited everywhere. (b) Calling Howlader modules (promises, attendance) with an MF flag — couples MF to ERP-shaped data. (c) A separate service — more ops, against the owner's "existing field-api".
- **Consequences.** Some logic is duplicated (MF versions of collections, promises, attendance services) but on MF data with MF rules; shared rules live once in `shared/domain`. One additive core refactor (PR A1). Isolation suite in CI (NFR-MF-SEC-002).

### ADR-MF-003 Separate MF identities and token audience; linked admin accounts by token exchange · accepted
- **Context.** MF field staff are different people; the owner (Howlader super admin) must reach the MF menu in the same admin panel without a second login; isolation must hold even if a UI bug calls the wrong API.
- **Decision.** MF users, sessions, devices, overrides live in `mf_*`. MF tokens carry `aud: "mf"`; Howlader tokens `aud: "fos"`; each pipeline refuses the other (401 `TOKEN_AUDIENCE_MISMATCH`). An `mf_users` row may carry `linkedFosUserId` (set by an MF super admin); `POST /mf/auth/exchange` turns a valid Howlader access token of the linked user into an MF token pair. MF-only admins log in on the same admin-web page by choosing Ashar Alo. A person who works for both businesses has two accounts (one phone may be in both).
- **Alternatives rejected.** One `users` collection with per-business roles (Howlader `users.role` is single and required; adding business membership edits users/auth/rbac everywhere and makes a Howlader super admin implicitly powerful in MF). Shared token with a business claim only (one missing check leaks data).
- **Consequences.** Auth code paths are duplicated over shared `core/security` primitives. admin-web keeps two in-memory tokens. Exchange is audited in both audit logs.

### ADR-MF-004 field-api is the money truth for Ashar Alo; outstanding is derived and stored transactionally · fixed (owner: no ERP) / accepted (mechanics)
- **Context.** Howlader rule "Money truth is Laravel" does not apply: Ashar Alo has no ERP. Customers' amounts are entered manually.
- **Decision.** For MF only, field-api is the system of record for loans, adjustments and collections. `outstanding = openingReceivable + Σ adjustments − Σ counted collections`, stored on the loan and updated in the same Mongo transaction as every change; a nightly integrity job recomputes and reports mismatches; corrections only through audited adjustments or voids. A collection is official once the server accepts it (`received`); there is no "pending in ERP" state. Collections are never dropped (Howlader ADR-018 carried over): problems become conflicts.
- **Alternatives rejected.** Compute outstanding on every read (slow lists, no index on outstanding); trust phone-computed balances (CLAUDE.md §2.5).
- **Consequences.** Money bugs have no external ERP to catch them: domain unit coverage ≥ 90 %, integrity job, audit hash chain, review step with amount in words.

### ADR-MF-005 No connection to the Laravel ERP · fixed (owner 2026-12-03)
- **Decision.** The `microfinance` module never uses `erp-gateway`, never reads `erp_customers`, and no MF screen shows ERP concepts (invoices, products, returned invoices, ERP payments, ERP HR). Branches are created in admin (not mirrored).
- **Consequences.** All ERP-specific staff-app features are removed from the ashar-alo copy (04-architecture §4.3).

### ADR-MF-006 Multi-branch users, branch scope by assignment · fixed (owner) / accepted (mechanics)
- **Decision.** `mf_users.branchIds[]` (first = home). FS/BM/VW act only on customers whose `branchId` is in their list; SA/AM on all MF branches (role-level rule, like Howlader ADR-065). Optional per-customer assignee for ordering and an optional stricter visibility (`assigned`). Out of scope → 404. Removing a branch from a user tombstones its data on the phone only after the user's pending mutations for it are accepted.
- **Alternatives rejected.** Per-customer assignment as the only scope (owner said "customers of assigned branches").

### ADR-MF-007 Manual customer entry with the first loan in one form; customer and loan are separate records · accepted
- **Context.** Owner's fields mix person data (name, father's, mother's, mobile, address, NID, guarantor) and loan data (amount receivable, loan taken date, maturity date).
- **Decision.** One form creates `mf_customers` + `mf_loans` atomically. The receivable entered is the **amount still to be collected as of `receivableAsOf`** (an opening balance), not a principal. Later loans for the same customer are new `mf_loans` rows. NID unique (hash index); same mobile only warns.
- **Alternatives rejected.** Loan fields on the customer (a second loan would overwrite history).
- **Consequences.** History before entry is not in the system; reports count collections from `receivableAsOf`. Bulk import is a proposed add-on (OQ-25).

### ADR-MF-008 Optional instalment plan; overdue logic never assumes plan length · accepted (pending OQ-03/OQ-05)
- **Decision.** A loan may have `{instalmentAmount, frequency, firstDueDate}`; lines are derived until receivable is covered or maturity; arrears/missed/due-today come from it. Without a plan only maturity-based status exists ("matured unpaid" = maturity passed with balance). Interest is not calculated in v1: the receivable already includes whatever the cooperative charges.
- **Alternatives rejected.** Mandatory full amortisation engine (unknown rules, OQ-04).

### ADR-MF-008a "Matured unpaid" replaces the ERP-based bad suggestion · accepted
- **Decision.** Pay state `bad` = maturity (+ grace setting) passed and outstanding > 0; shared pay-state tokens reused, labelled "মেয়াদোত্তীর্ণ বকেয়া". No manual bad tag in v1 (defaulter tag is a later option).

### ADR-MF-009 Settings-first: nearly every rule is an admin-editable MF setting · fixed (owner: "most settings admin-editable")
- **Decision.** The settings registry in `02-requirements.md §5` with typed validation, per-branch overrides where useful, audit, and delivery to phones on every pull. Hardcoded values only where a setting would be unsafe (idempotency, money rounding, scope rules, audit).

### ADR-MF-010 The app is a copy of staff-app at a pinned commit, not a fork that tracks it · accepted
- **Context.** staff-app changes almost daily and contains much Howlader/ERP logic; the owner wants a professional clone with Ashar Alo branding in its own repo.
- **Decision.** Copy staff-app at a pinned commit into this repo (package `ashar_alo`, app id `bd.asharalo.field`), remove excluded features, replace the API layer with the generated MF client, re-brand. Keep an upstream port log; port relevant fixes each phase. A shared Dart package is a later option (OQ-29).
- **Alternatives rejected.** A flavor of staff-app (one codebase serving two businesses risks cross-business leaks and couples releases); a git fork with merges (constant conflicts in ERP-shaped code).

### ADR-MF-011 Offline-first app; office actions online only · accepted
- **Decision.** Field actions (collection, visit, note, promise, pin proposal, phone add, contact attempt, attendance, notice ack) are offline-first through the outbox. Office actions (customer/loan create & edit, adjustments, void, resolve, pin approval, admin tab, reports, leave decision) are online-only with "ইন্টারনেট প্রয়োজন".
- **Consequences.** Customer creation in the app (for holders of `mf.customer.create`) is online-only in v1 to avoid duplicate NIDs created offline (OQ-12).

### ADR-MF-012 One Microfinance sidebar section in admin-web with `mf-*` features · fixed (owner) / accepted (mechanics)
- **Decision.** One `SectionDef` "Microfinance" with the submenu tree of `07-admin-web-scope.md`, a new nav group `business`, `mf-session` as the only shared MF feature, business badge and MF-only branch switcher/search inside the section.
- **Consequences.** Shared token addition `biz.mf.fg/bg` for both design guides.

### ADR-MF-013 Same Firebase project, separate Android app; same storage, `mf/` prefix · proposed (OQ-17)
- **Decision (default).** Register `bd.asharalo.field` as a second Android app in the existing Firebase project so field-api's one FCM service account sends to both; MF push tokens live only in `mf_push_tokens`. Photos in the same bucket/Cloudinary account under `mf/` / `ashar-alo/` folder.
- **Alternative.** Separate Firebase project and storage account (stronger separation, more secrets) — owner chooses in OQ-17.

### ADR-MF-014 Distribution by GitHub Releases APK from CI · accepted (OQ-19)
- **Decision.** Like staff-app: every push to `main` builds a release-signed APK and publishes a GitHub Release; PRs build when build files change; `main` refuses to publish without the release key.

### ADR-MF-015 Build order: after the current Howlader staff-app work · fixed (owner 2026-12-03)
- **Decision.** Only documentation lands until the gate in `09-roadmap.md §0` is passed. The docs are written now so nothing is ambiguous later.

### ADR-MF-016 Personal data minimisation · accepted
- **Decision.** NID stored with a peppered hash for uniqueness and the value for permitted viewers; masked (last 4) for everyone else including the sync feed; never logged or pushed; full-NID views audited. Customer photo optional and off by default; no NID card image in v1.

### ADR-MF-017 Samity = a server-scoped cluster of members; the app only shows it · accepted
- **Context.** Under each branch Ashar Alo groups members into samities (code + name); a member belongs to one. Staff must see only the samities and members they are given.
- **Decision.** The samity is a first-class record in field-api (`samity` sync entity, contract 1.77.0; `customer.samityId` / `samity`; `me.samityIds`; keys `mf.samity.view` for all roles and `mf.samity.manage` for super admin, area manager and branch manager; setting `mf.customers.samityRequired`). **The server enforces the scope**: it sends only the user's samities and members and a `delete` tombstone (`reason: scope`) when one leaves the scope; the existing scope-tombstone behaviour of the app is unchanged (unsent mutations are sent first, unsynced data is never deleted, CLAUDE.md §2.4, §2.16). The app caches the samity list (`samities`), copies the member's samity code and names onto the customer row, shows it (line on rows and the page), filters the list by it (multi-select, shown only when the user has more than one samity) and searches its code and name. The app has no create/edit screen for samities (office work in admin-web) and, until a member-create form exists, no samity dropdown.
- **Alternatives rejected.** Filtering by `me.samityIds` on the phone (the server already limits the data; a second rule on the phone could drift from it). A join at read time (a denormalised copy keeps rows and search offline and cheap).
- **Consequences.** A member keeps the samity name it came with until the server re-sends it; renaming a samity reaches members through the server's change feed.

### ADR-MF-020 The app has its own design system ("খাতা ও আলো"); shared tokens no longer apply to it · accepted (owner 2026-12-12)
- **Context.** The app was copied from the Howlader staff-app and differed only in its brand ramp (CLAUDE.md rule 11 kept every other token identical). The owner: "nobody should think it is a clone of Howlader Electronics… a fully different style, from login and home onward".
- **Decision.** `docs/03-design-guide.md` v2 is the single design source for the app: own tokens (paper / pine / marigold, own status hues, type pair Anek Bangla + Hind Siliguri, Phosphor icons, own radius / shadow / motion), own navigation model (floating dock with the collect button, status pill, Ledger tab) and own components. Status **meanings** (overdue, due today, promised, paid, pending…) and every money, sync, permission and privacy rule are unchanged. admin-web Microfinance pages keep the admin-web design.
- **Alternatives rejected.** Re-colouring only (still reads as the same app). Sharing a new token set with admin-web (the admin panel is one product for both businesses and keeps its look).
- **Consequences.** `design-tokens.json` here is 2.0.0 and is not synced with admin-web / staff-app any more; upstream UI ports from staff-app must be re-drawn in this system (`docs/upstream-ports.md`). Route paths are kept so links and tests keep working.

### ADR-MF-021 Breaks pause tracking; precise location required on duty; GPS fixes graded · accepted (owner 2026-12-13)
- **Context.** Staff take breaks at home or a shop; tracking them there adds nothing for the office and costs battery. Android 12+ lets a user grant only "approximate" location (1–3 km off), which makes live map, pins and geofences useless while the app looks fine. Staff could not tell a 10 m fix from a 300 m one.
- **Decision.** (1) A break stops location sampling on the phone (provider and native service) and break end starts it at once, following the existing MF setting `mf.location.trackDuringBreak` (default false, already in the contract and the settings list; the server also stores break points only with it). Queued and natively buffered points are still uploaded; the tracking token is kept (still on duty); the phone's health check does not call a paused break a problem. (2) The duty location gate gets a step "precise location" (permission → always → precise → GPS), missing only when Android reports reduced accuracy; unknown never blocks; the gate still applies only on duty / on a break. (3) Every fix shown is graded good ≤ 30 m, fair ≤ 100 m, poor > 100 m, with ± metres; the grade is information only and never blocks a save; a poor fix on the set-pin screen is explained with "try again" / "place on the map".
- **Alternatives rejected.** Keeping the native service alive but idle during a break (needs native changes; the notification would claim tracking that is not happening). Refusing poor fixes (staff indoors could not work; the server and reviewers already see the accuracy). Blocking on unknown accuracy (iOS and tests would be blocked for nothing).
- **Consequences.** The live map shows a staff member on a break by the break, not by points; the native service writes its usual `service_stopped` state event at break start and `service_started` at break end. The gate shows four numbered steps.

### ADR-MF-022 Day's route by nearest neighbour, on duty only; offline areas warm the maps' own tile cache · accepted (2026-12-14)
- **Context.** Officers asked for today's due members in walking order, and for village maps that work without network. Location may only be read on duty (CLAUDE.md §2.7); OSM's tile policy forbids fast bulk downloads; field-api's `MapConfig.offline` (contract 1.95.0) carries `allowed`, `maxAreaKm2`, `maxZoom` but the MF route that sends it does not exist yet.
- **Decision.** (1) The route orders members nearest-neighbour from one fresh fix read on the page (straight lines, no road routing, nothing stored or sent); off duty or on a paused break no fix is read at all and the list keeps the collection sheet's order. (2) The offline download asks the app's single `NetworkTileProvider` (with `BuiltInMapCachingProvider`) for each tile with the same `TileLayer` options the maps use (`aloTileOptions`), and loads it like a map does: the image provider reads the cache, fetches with the app's User-Agent and writes the tile under the same URL key. Fresh cached tiles are skipped. Hard limits: 3,000 tiles (the top zoom is lowered to fit), 16 tiles/s, area ≤ `offline.maxAreaKm2`, zoom ≤ min(`offline.maxZoom`, provider `maxZoom`), from zoom 10. Hidden unless `offline.allowed`.
- **Alternatives rejected.** Exact shortest route (TSP) — no gain worth the cost for 10–40 stops and straight lines. Road routing (needs an online service). `flutter_map_tile_caching` or a second cache (another store the maps would not read, plus a licence review). Writing tiles with our own HTTP client and `putTile` (a second copy of flutter_map's request and header logic that could drift from it).
- **Consequences.** A tile only the fallback provider could give is drawn but not kept (as when a map draws it). The download runs only while its page is open. Downloaded tiles count against the 300 MB cache and age out after 30 days like any drawn tile.

### ADR-MF-023 Each office list is gated by its own key and module flag · accepted (coordinator 2026-12-14)
- **Context.** The office (admin) feature carried the flag `mf.module.reports`, so turning reports off also hid pin approvals and the inbox, whose modules were on. admin-web already gates each page by its own flag (`docs/07-admin-web-scope.md §2`).
- **Decision.** The admin feature has no flag of its own. Each list checks its key and the module flag that owns it (`OfficeList` in `lib/features/admin/src/admin_screen.dart`): today's numbers `mf.report.view` + `mf.module.reports`; inbox `mf.inbox.view` + `mf.module.inbox`; staff on duty `mf.location.view` + `mf.module.location`; broken promises `mf.promise.view` + `mf.module.promises`; pin approvals `mf.pin.approve` + `mf.module.customers` (pins belong to it, §3); collection conflicts `mf.collection.resolve` + `mf.module.collections`. The office entry under "আরও" is shown when the user can see at least one list. Broken promises alone do not open it, because every field officer holds `mf.promise.view` by default; `mf.attendance.view` alone no longer opens it either (the app has no attendance list in the office; such a user saw only "nothing here"). No catalog key or flag was added.
- **Consequences.** Reports off hides only the numbers on top of the hub (and its counts); all office modules off hides the entry even for a manager. A list opened by a link while its module is off answers "অনুমতি নেই" without asking the server.

### ADR-MF-024 No returned products in Ashar Alo · accepted (owner 2026-12-14)
- **Context.** The app's code came from the Howlader staff-app, and the Howlader "returned invoices / products" feature (FR-M-085) was still live. That meant the "ফেরত পণ্যের গ্রাহক" mark on rows and pins, members whose every invoice was returned not opening, the returned-invoices section with its payments on the member page, a "পণ্য" (products, serials) line on loan plans, and the visit outcome "পণ্য ফেরত দিতে চান". Owner: "ashar alo te keno howlader er return product thakbe".
- **Decision.** The feature is removed from the app: its UI, domain getters, provider, demo-server helpers, strings, tests and screenshots. This is an explicit owner exception to "never remove a feature". **Data is kept:** the `returned_plans` table and the `customers.returned_invoice_count` / `only_returned` and `erp_payments.returned` columns stay in the schema, are still filled by the legacy payload reader, and are never deleted (CLAUDE.md §2.4). A payment that old data marks as returned is no longer listed in a member's timeline. A visit already saved with the outcome `product_returned_request` still shows its words and icon in history; the outcome is just no longer offered.
- **Consequences.** A member is never greyed out or blocked for returned invoices. Other Howlader-only product / invoice leftovers are listed for the owner (CHANGELOG 2026-12-14) and are not removed without a decision.

