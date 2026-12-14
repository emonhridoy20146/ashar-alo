# Changelog — ashar-alo

All notable changes. Format: Keep a Changelog. Contract version = field-api `docs/openapi.yaml` `info.version` used by the app (none yet).
### Changed — breaks pause tracking; precise location on duty; GPS fixes graded (FR-MF-170, 173, 175, 176, ADR-MF-021, owner 2026-12-13)
- **Breaks:** break start stops location sampling (the tracking provider and the native service; no one-off fixes; a watchdog wake does not restart it) and break end starts it again at once. It follows the existing MF setting `mf.location.trackDuringBreak` (read as `location.trackDuringBreak`, default false; it was already in the contract and in the settings list, so no new server key). The tracking token is kept (still on duty). Points already on the phone, and those the native service buffered, are still uploaded during the break; nothing is deleted. The duty chip, the attendance status, the tracking card and the background set-up screen say "বিরতি — লোকেশন বন্ধ" (warning tone, never the red "not running"). The health check does not show "tracking stopped" during a paused break (other warnings still do). The fake server sends `location.trackDuringBreak: false`. The location gate is unchanged in when it applies (on duty and on a break).
- **Precise location:** the duty location gate has a new step 3 "সঠিক অবস্থান" (GPS is now step 4): missing when Android reports approximate (reduced) accuracy; unknown (iOS, tests, an error) never blocks; off duty it never shows. The step explains Settings → Apps → আশার আলো → Permissions → Location → "Use precise location" and opens the app's settings (`Geolocator.requestTemporaryFullAccuracy` is iOS-only in geolocator 14 / geolocator_android 5.2, so it is not called); re-checked on resume.
- **Fix grade:** `gradeFix` (good ≤ 30 m, fair ≤ 100 m, poor > 100 m) and `FixGradeBadge` (icon + word + "±N মি"). Shown on the set-pin screen, the work-in / work-out GPS line (the fix it already reads) and the tracking card (last point). It never blocks anything; collection and attendance rules are untouched. Set pin with a poor fix shows a warning with "আবার চেষ্টা" (asks the GPS again) and "ম্যাপে বসান" (switches to a drag-the-map hint); sending and whether the pin applies are unchanged.
- Strings (bn + en): `dutyBreakLocationOff`, `fixGradeGood`, `fixGradeFair`, `fixGradePoor`, `fixAccuracyMetres`, `fixGradeSemantics`, `locationGateStepPrecise`, `locationGateStepPreciseHint`, `locationGatePreciseOpen`, `pinPoorFix`, `pinRetryFix`, `pinPlaceOnMap`, `pinPlaceOnMapHint`; `locationGateStepGps` renumbered to 4.
- Tests: `fix_grade_test` (boundaries 30 / 30.01 / 100 / 100.01, broken values, badge bn/en), `location_gate_test` (precise step: every permission × GPS × accuracy combination incl. unknown, order, widget at 360 dp / 1.3, resume; existing probes gained `accuracy: null`), `tracking_break_flow_test` (break stops provider and native service and break end resumes them; no points or fixes while paused; queued and native-buffered points upload during the break; health is clean during a paused break and flags a stopped service again after it; `trackDuringBreak` keeps tracking; work-out after a break clears the token), `map_pin_screen_test` (poor fix: mark, warning, retry, place on map, pin still sent; a good retry clears it), `duty_chip_break_test` (bn/en label). New screenshots `14b-set-location-poor-fix`, `33-location-gate-precise`; other goldens regenerated. Device-only checks are listed in `docs/09-roadmap.md` (MF-6 device checks).

### Changed — the map provider reads field-api's MapConfig shape (FR-MF-325)
- The provider parser now reads field-api's `MapConfig` (contract 1.95.0) instead of field names the app had proposed: `provider` (adds `maptiler`), `tileUrl`, `styleUrl`, `attribution`, `minZoom`, `maxZoom`, `problem`, `offline`, `fallback`. A `problem` or a style-only provider draws the fallback (OSM). The stored provider uses the same shape. The app-config `mapProvider` field is no longer read (no server sent it).
- The MF route `GET /mf/maps/config?client=app` is not called yet: it does not exist (planned field-api 1.97.x, contract first). Until it does, the provider comes from app-config `tileProvider`, else OSM — the same as today.

### Added — member statement to show or send (FR-MF-326)
- "হিসাব বিবরণী" on the member page opens a passbook page for the member: society name, member, father's name, samity, and per loan the receivable / paid / outstanding with every instalment line. Collections on this phone that have not synced are listed apart as "ফোনে আছে · সিঙ্ক হয়নি" and are not counted in the outstanding. "বিবরণী শেয়ার" sends it as a picture (always paper-coloured). No phone number, NID or guarantor on it; the file is named by member code only. Works offline from phone data.
- Tests: flow test (opens from the member page, loan shown, unsynced apart, no phone number) and screenshots bn light / en dark.

### Fixed — a page opened from a notification has a way home
- Pages opened with nothing under them (a notification, a link) showed an empty top bar. Every page now uses the shared `paperAppBar`: the back button when there is a page to go back to, otherwise a Today button. Test: `paper_app_bar_test`.

### Added — map provider layer, OSM fallback and offline tiles (FR-MF-325); pin screen GPS fixes
- One tile layer (`core/map/map_tiles.dart`, `AloTileLayer`) for the members map, the set-pin map and the place map. It reads the office's provider from app-config `mapProvider` (new, field-api is adding it; the app accepts osm / barikoi / google / custom with an https `{z}/{x}/{y}` template), falls back to the older `tileProvider` and then to OSM, and fetches a failed tile from the fallback (OSM unless the server names one). The provider is stored on the phone, so an offline start still uses it.
- Tiles stay on the phone for 30 days (300 MB cap, flutter_map's built-in cache), so villages visited recently show their roads without network.
- Attribution: the provider's, plus OSM's when OSM may be drawn; now also on the place map (it had none).
- Set pin: a circle shows how far the phone's GPS position may be off, and "my location" says when no position was found instead of doing nothing.
- Tests: `map_provider_test` (parsing, fallbacks, unusable configs, storage, app-config).

### Changed — demo data reads like Ashar Alo (audit round 2)
- The demo members now have **loans** (সাধারণ ঋণ, ক্ষুদ্র ব্যবসা ঋণ, গাভী পালন ঋণ…) with loan numbers `GLC-26-000NN`, a father's name, and a **samity** (four demo samities; every eighth member has none). Before, the demo looked like an electronics shop (invoices `INV-30101`, "microwave oven", product items), so a walk-through read as the Howlader app.
- The demo feeds the four samities as `samity` sync rows, so the samity filter, the samity line and the collection sheet have data. The older customer payload the demo uses now also carries `samity` and `fatherName` (read like the MF payload; absent keys keep what the phone has).
- "প্ল্যান" (plan) headings on the member page and the collect review say "ঋণ" (loan).
- Tests: two flow tests scroll to rows that the taller member header and the extra samities push down; the "customer invoice" screenshot is now "member loan".

### Fixed — audit round 1 (walk-through as field officer and as branch manager)
- **Demo office user had an empty office:** the demo server gave Howlader office keys (`report.view`…) instead of MF keys (`mf.report.view`…), so the office section showed almost nothing. The demo now gives a branch manager's MF keys, and a second demo login **01712345679 / demo1234** opens the app as a manager (…678 stays the field officer). The login hint says so.
- **English words inside Bangla text:** "promise", "late", "duty", "customer" in 60 Bangla strings are now প্রতিশ্রুতি, দেরি, ডিউটি, গ্রাহক (glossary, design guide §7). Android menu names in the battery guide stay in English on purpose (that is what the phone shows).
- **Search on a small phone:** while the members search field has the keyboard, the big title steps aside so results stay above the keyboard (found by `customer_search_keyboard_test` once the Bangla words made rows taller).
- **Stale screenshot tests replaced, not dropped:** `admin_test` drew Howlader office screens this app never had (dashboard, live, payroll, targets…; 8 of them failed). It now covers the five office screens that exist (hub, inbox, on duty, broken promises, pin approvals) in bn/en, light/dark, 360 dp at 1.3, plus the offline hub. `tags_test` "tag sheet" (no tag action in this app) is replaced by the absconded member page at 360 dp, 1.3. The whole screenshot suite passes again.

### Changed — one shared page kit; no more ERP or invoice words on screen
- `lib/core/ui/paper.dart` is the one kit of design v2 pages: `paperAppBar`, `PageHead` (kicker, title, optional sentence, trailing), `LedgerRow` / `LedgerRule` / `LedgerRows`, `LedgerSkeleton`, `FigureStrip` (+ `Figure.text`, `closed`, `compact`), `MarginNote`, the map surfaces. The three copies made during the redesign (`paper_kit.dart`, `attendance/src/att_ui.dart`, the member page's own strip) and the private page heads of notices, notifications and alerts are gone.
- 45 Bangla and English strings left over from the Howlader app said "ERP" or "invoice". Ashar Alo has no ERP: they now say ঋণ (loan), অফিস (office) or সার্ভার (server), e.g. "কোন ঋণের টাকা", "সার্ভার অনুযায়ী · …", "আদায় হয়েছে, সিঙ্কের অপেক্ষায়". Only the words changed; four flow tests now look for the new words.

### Changed — design v2: member list and member page as a passbook
- Member list: count as kicker, large title, a "তালিকা | ম্যাপ" switch (the map is no longer a dock tab), search, chips, a ruled head with sort, rows on the paper, row skeletons while loading.
- Member page: code as kicker, name, father's name, samity, stamps; the outstanding as the display figure with its sync line and the unsynced line in `pending` colour; instalment / arrears on a ruled strip; tag, runaway and promise notes in the margin; sections (month, contact & address, guarantor, loans, returned, timeline) under ledger column heads. Loans are passbook pages (number in mono, receivable / collected / outstanding strip, instalment lines as rows). The action bar floats like the dock; Collect is the marigold pill.
- Strings: `cust2ViewList`, `cust2Father`, `cust2Contact`. Presentation only.

### Changed — design v2, step 3 "office": office hub and lists, promises, visit, note, map chrome, pin, today's work (ADR-MF-020)
Presentation only: no provider, route, permission, API call, sync handler or domain rule changed; every key and user-visible string that tests use is kept; no new strings.
- **New shared pieces (now in `lib/core/ui/paper.dart`):** `PageHead` (kicker + Anek title on the paper), `paperAppBar` (back arrow and actions only), `LedgerSkeleton` (loading rows), `FigureStrip` (ruled figures, replaces KPI grids), `PaperRoundButton` (round paper button with the `dock` shadow, for maps), `PaperPlate` and `MapFootSheet` (paper over / under a map).
- **Office hub (`/admin`):** today's collection as the one large figure, outstanding and active loans on a ruled figure strip, broken promises / pins waiting / conflicts as ledger rows with the number in its column, the "as of" line, then the lists as plain rows. No card grid. Offline / not allowed / failed are notices (retry as a pill; none for 403).
- **Office lists (inbox, on duty, broken promises, pin approvals):** kicker "অ্যাডমিন · N" and title, ledger rows ruled off on the paper with a toned mark, amount right-aligned; pin approvals show reject / approve as two pills.
- **Promises:** the screen opens with the day and the title on the paper, tabs under it, rows directly on the paper; the promise sheet has the member as kicker, labels above the fields and the save pill at the foot; history is ledger rows (day left, amount right, status stamp); the Home broken list is a ruled group, not a card.
- **Visit and note:** kicker + member as title, ruled section labels, tonal camera pill, save pill at the foot.
- **Map:** the controls are one band of paper hanging from the top with the dock shadow; the count is a plain kicker line; the locate button is a round paper button; the picked member is a paper sheet with navigate + the marigold collect pill, clear of the dock; pins keep their status colours with a paper ring and the token shadow (the raw `Color(0x33000000)` is gone). Places sheets and the move screen follow the same sheet pattern; set-pin has a paper foot sheet over the map.
- **Today's work:** day and title on the paper, a figure strip for the day, one ledger row per thing done (time and mark, who and what, amount), the same row for colleagues' work.
- Tests: none changed. The set-pin sheet is no longer a lazy list, so its notice exists even when scrolled out of view.
### Changed — design system v2, step 3: "আরও", settings, sync centre, gates, location set-up, my month, keypads (ADR-MF-020)
Presentation only: no provider, route, permission, string or data flow changed; the sign-out guard is untouched.
- **New building blocks (`lib/core/ui/paper.dart`):** `PageHeader` (kicker + large Anek title), `LedgerRow`, `LedgerRule`, `LedgerRows`, `FigureStrip`, `RowSkeletons`.
- **আরও (`/me`):** kicker (date) + title "আরও"; the officer as a plain header line closed by an ink rule; the entries features publish and Settings as one list of ledger rows under two column heads; sign-out is a quiet outlined pill; room for the dock. The entry widgets of attendance, leave, location, notifications, notices, reports, sync and admin are rows, not cards.
- **Settings:** six column heads with ledger rows on the paper (no cards, no tonal icon squares).
- **Sync centre:** state, last sync and "sync now" on the paper; waiting, photos and problems as ledger rows; a conflict shows the amount in its column with a stamp.
- **Gates:** change password, PIN, consent, permissions and first download open like the login page (`BrandHero`). PIN: larger dots and a ruled 3×4 pad of flat keys. First download: the sunrise dial with the percentage under the arc, the stage under the horizon, the counts as ruled lines (`SyncProgressView`; its compact form keeps the bar). Update-required: headline, horizon, one pill.
- **Location set-up and battery guide:** kicker + title, three ruled steps with stamps; brands as ledger rows that open their numbered steps.
- **My month:** one figure for the month's money, the counts on two ruled strips; loading shows row skeletons, an error is a danger notice with retry.
- **Shared widgets:** `AmountKeypad` is one sheet of flat keys divided by hairlines; `HoldToConfirmButton` is a pill and takes `money: true` for the marigold look (default pine); `ExpandHint` has no pill behind it; the blocking dialog's line is in ink.
- Goldens regenerated: `08-sync-centre`, `09-me`, `22-performance`, `settings/*`.
### Changed — design v2: attendance, leave, calendar, notices, notifications, alerts (presentation only)
- Attendance hub, work-in, work-out, my month, leave list, leave request, work calendar, notices list and detail, notifications and the alerts page are re-drawn in "খাতা ও আলো" (design guide §2.6): a kicker and a large title on the paper under a plain back bar, ledger rows divided by hairlines instead of cards, ruled figure strips for times and money, `StatusPill` stamps for late / leave / notice state, `InfoBanner` for GPS and offline, row skeletons while loading.
- `DutyCard` on Today is one sheet (no tinted block); the late summary is a ruled block; the admin-override note is a margin note.
- Leave list: the "ask for leave" action is a pill at the bottom instead of a floating button. No behaviour, route, string or data change.

### Changed — design v2: collect picker, collect flow and receipt
- Picker: date kicker, large title, search, ledger rows. Flow: three ruled step segments; member and loan as one quiet line; the amount in display type with words; suggestion pills (instalment, promise, and a new **full outstanding** pill, `col2ChipFull`); methods as ledger rows with a radio mark; review as label/value rows; the hold-to-confirm in the marigold lamp colours.
- Success and receipt: a pine check that arrives once, then the receipt as a paper slip with a zig-zag top edge, the society's legal name, receipt no. in mono, amount with words. The "saved on phone · will sync" / "reached the server" logic and wording are unchanged; the slip is always drawn light so the shared image stays paper.
- Presentation only: no change to recording, receipt numbers, mutation ids or sync.

### Changed — launcher icon and first frame (FR-MF-312)
- Launcher icon: the Alo mark (marigold half-sun over a paper horizon) on pine, as legacy PNGs and an adaptive icon. The window behind the first frame is paper (night in dark mode) instead of white. Placeholder until the owner's logo arrives (OQ-18).

### Added — three Ledger books from phone data (FR-MF-322…324)
- **আদায় শিট (collection sheet):** samities of the branch in view with who paid today against who was due; inside a samity every member with instalment, paid / due / arrears stamps and Collect.
- **বকেয়া তালিকা (arrears list):** late members by bucket (matured unpaid, > 90, 31–90, 8–30, 1–7 days), hardest first, with count and total.
- **কিস্তির হিসাব (instalment planner):** amount ÷ instalments, weekly / fortnightly / monthly dates. Advisory only: **no interest, nothing saved, nothing sent** (the screen says so). An interest method waits for the owner.
- All three read only what is on the phone (members, today's collections): no table, no migration, no endpoint, same offline. Rules in `khata_rules.dart` with unit tests (grouping, expected-today, buckets, plan dates across month ends, year end and a leap year); flow tests in `khata_books_test`; goldens in `test/screenshots/goldens/khata`.
- Customer rows are ledger lines (status bar in the margin instead of an avatar), work marks are round stamps, the row's Collect wears the marigold tint.

### Changed — design system v2 "খাতা ও আলো" (Ledger & Light): foundation, dock, Home, Ledger, login (owner 2026-12-12, ADR-MF-020)
The owner asked that the app must not look like the Howlader staff-app anywhere. This is step 1 of the redesign (see `docs/09-roadmap.md` "Redesign").
- **Tokens v2.0 (own to this app):** warm paper neutrals, pine primary `#0F5B48`, one marigold accent (collect action, sunrise, mark), own status hues, warm dark theme; radius, shadow and motion scales changed. `docs/design-tokens.json` 2.0.0; the token test checks Dart = JSON and contrast. CLAUDE.md rule 11 no longer ties the app's tokens to admin-web.
- **Type:** Anek Bangla (titles, amounts) + Hind Siliguri (text), both OFL and bundled; Inter and Noto Sans Bengali removed.
- **Icons:** Phosphor (MIT) through `AloIcons`; the Regular and Fill fonts are bundled in `assets/fonts` (the `phosphor_flutter` package does not build on Flutter 3.50, so it is not a dependency). Material `Icons` is no longer used.
- **Navigation:** the coloured branch bar, the Material navigation bar and the Map/Admin tabs are gone. A floating dock: আজ · গ্রাহক · [আদায়] · খাতা · আরও. The collect button opens the member picker (`/collect`), only with `mf.collection.record`. Branch, online/offline and sync are one status pill that opens a status sheet (branch switch there). The map and the office keep their routes (`/map`, `/admin`); the office is a row under আরও for holders of an office key; back from either returns to its parent tab.
- **Home:** the summary card is replaced by the sunrise dial (collected vs target) and a ruled strip of the three work counts; shortcuts are a strip that scrolls sideways; section heads are ledger column heads. Keys and behaviour (filters, counts, expand) are unchanged.
- **New tab খাতা (FR-MF-320):** the day's total with cash / mobile split and every receipt of the day (sync state shown as "সার্ভারে জমা হয়েছে" or "ফোনে আছে · সিঙ্ক হয়নি"), plus the books other features publish. Reads the phone only; no table, no endpoint.
- **Login / splash:** no gradient hero; mark + wordmark, headline on paper, full legal name in the footer.
- Shared widgets restyled: sheets (hairline, no shadow), notices with an edge bar, empty state, section header, pill buttons, filled inputs, page transition (rise + fade).
- Tests: token test moved to v2.0; `admin_tab_widget_test` and `customer_list_reload_test` now look for the dock; all other tests unchanged and passing. Screenshot goldens regenerated. Not done yet: the remaining screens still use their old layout inside the new theme (next PRs), the launcher icon is unchanged.

### Fixed — a promise made on the phone never reached the server (owner 2026-12-06)
- **Cause:** the promise sheet queued the promise without `loanId`, and field-api refuses one ("a loan of this customer is required"), so it stayed on the phone as a refused item and never became a server promise.
- **Fix:** a new promise is recorded against the member's active loan (the one maturing first; the sheet shows "no active loan, a promise cannot be taken" and does not save when there is none). Promises already queued or refused without a loan are completed before the next push (`PushResultHandler.beforePush`, new hook) and sent again under the **same mutationId**; a promise whose member has no active loan stays visible in Problems. Nothing unsent is deleted.
- Tests: `promise_loan_test` (loan choice, repair keeps the mutationId, untouched cases); the flow tests that record a promise now name a loan like the server needs.

### Added — samity (cluster) of a member (FR-MF-230, field-api contract 1.77.0, ADR-MF-017)
- Each branch has samities (code + name) and a member belongs to one. The app shows the member's samity ("কোড · নাম", small line with a group icon) on the customer list row, the Home row, the tile and the customer page (nothing for a member without one), and the customer list gets a **samity filter** chip (multi-select sheet; hidden when the user works with one samity only). The search also finds the samity code and name.
- Scope is the server's: it sends only the user's samities and members, and a tombstone (`reason: scope`) deletes a samity (and, as before, a member) from the phone. Unsent work (outbox, collections, media, Problems) is never touched. The app has no screen to create or edit samities (`mf.samity.manage` is office work in admin-web).
- Sync: new pull entity `samity`, bootstrap stage right after `branch` (progress now counts 14 stages); the `customer` payload's `samityId` / `samity` are stored (a payload without the keys keeps the samity the phone has). `GET /mf/auth/me` `samityIds` is read into the user. The pinned `mf_api_client` is not regenerated (the sync payload is read as JSON, like the other pull handlers).
- Database: schema 28 (table `samities`, customer columns `samity_id`, `samity_code`, `samity_name_bn`, `samity_name_en`); migration test from 27. Permission keys `mf.samity.view` (all roles) and `mf.samity.manage` (office) added to the catalog and `Perm`.
- Tests: `mf_samity_sync_test` (pull, update, scope tombstone with unsent work kept, member fields, search, filter logic, user json), `samity_ui_test` (bn/en, light/dark, font scale 1.3, picker, permission, one-samity case). Not done: image goldens for the new line/chip (the widget test checks layout at scale 1.3; a screenshot golden can follow); the setting `mf.customers.samityRequired` and a samity dropdown need a member-create form, which the app does not have.

### Removed — installment / credit-sale chips and labels (owner 2026-12-05)
- The customer list no longer has the "কিস্তি" / "বাকি" filter chips, and no invoice-kind labels show on rows or the customer page (Ashar Alo has loans, not invoices). The status chips stay.

### Fixed — a pin you set did not show on the map (server fix in field-api)
- The server saved the new pin but never told the phones; it now puts the customer on the change feed, so the pin appears after the next sync. A field staff member's change of an existing pin still waits for an approver (the map keeps the old pin until then).

### Changed — places are shared with the Howlader app's place data (field-api)
- The map shows the same places the Howlader staff set (and the other way round); customer pins are not shared. Long-press the customer map to add a place.

### Added — places on the map (FR-MF-043)
- Shops, mosques, markets and other landmarks: long-press the customer map to add one (works offline, sent as `place`), edit your own words (`place_edit`, also before the create synced, by `placeClientId`), and a branch manager or super admin (`mf.place.manage`) moves one at once. Everyone sees all places on the customer map and the pin screen. There is no "ask the office to move it" (the MF server has none).
- Contract 1.71.0 (`/mf/places`); the create's `clientId` is its mutation id.

### Fixed — first download no longer hangs on "connecting" (FR-MF-091)
- Cause: a snapshot row of `GET /mf/sync/bootstrap` has no `op` (it is always an upsert) and the app required one, so the very first page threw and the download stopped silently at 0 %. The app now reads a missing `op` as `upsert`. Test: `test/flows/mf_real_bootstrap_test.dart` stores the real pages captured from field-api's own sync test (`test/fixtures/mf_bootstrap_pages.json`, fake data).
- Also: one record the app cannot read is skipped (counted, logged) instead of stopping the whole download, and any failure that is not an API answer now ends the run with an error and Retry (`APP_ERROR`) instead of staying at 0 %. Test: `test/features/sync_bootstrap_test.dart`.

### Fixed — "current password is wrong" when setting the new password (FR-MF-020)
- The change-password call sent the Howlader body (`currentPassword`, `newPassword`); field-api `POST /mf/auth/password/change` takes `current` and `next`, so the first login of every staff member failed. Now it sends the MF body, and the screen says "wrong password" only for a real wrong-password answer (the fake server checks the same body, so the flow tests guard it).

### Removed — secondary address (M3; a Howlader / ERP idea, FR-CUS-025)
- The customer page no longer offers to add, change or remove a secondary address, nor the address history: the Ashar Alo server has no `customer_secondary_address` mutation, so each tap would have ended as a stuck item in Problems. Addresses already on a phone are still shown, read only. The database columns stay (no migration). Removed the tests and screenshots of the feature (`secondary_address_screen_test`, `secondary_address_flow_test`, `screenshots/address_test`).
### Removed — unused Howlader API calls (M4)
- 24 methods of `field_api.dart` that called Howlader / ERP routes (cowork, HR, payslips, location history, user directory, void and similar) and that nothing in the app used. The app now has no unused call to a non-MF route of that kind.

### Fixed — payment methods follow the office list (M4, FR-MF-070)
- The collect flow offered "other mobile", which the server refuses (a rejected money record stuck in Problems), and never read the office list. It now offers exactly `mf.collections.methods` (sent as `collections.methods`; default cash, bKash, Nagad, Rocket, bank transfer). New `allowed_methods_test`.
### Fixed — first-download progress follows the MF server stages (M3, FR-MF-094)
- The progress bar counted the Howlader stages (attendance day, cowork, customer, location proposal, promise, visit, task), so against the MF server it would have stayed at 0 until the customers came. It now follows the MF order (branch, staff, shift, holiday, customer, loan, collection, visit, note, promise, pin proposal, notice) and names loans, collections, notes, notices, branches, staff, shifts and holidays instead of "অন্যান্য".
### Fixed — attendance days from the MF server (M6, FR-MF-160)
- The server names a day `date` (not `businessDate`) and sends its events, with no `firstIn` / `lastOut`: the first attendance change from the server would have thrown in the sync. The phone now reads both spellings and works first in / last out out of the events. `GET /attendance/me/month` answers `{ items }` (not `{ days, summary, rules }`) and has no summary: a missing summary is now "worked out on the phone", no longer "exempt from attendance". New `mf_attendance_day_test`.
### Added — Admin tab (M7, FR-MF-307, ADR-MF-011)
- A fifth tab "অ্যাডমিন" for holders of an office key (`mf.report.view`, `mf.location.view`, `mf.attendance.view`, `mf.inbox.view` or `mf.pin.approve`). It opens on today numbers (collected today, outstanding, broken promises, pins waiting, conflicts, active loans; field-api `GET /dashboard/overview`) and lists: Inbox (resolve), Staff on duty (last seen, battery), Broken promises (open the customer) and Pin approvals (approve or reject, open the customer). Online only and nothing stored; "ইন্টারনেট প্রয়োজন" with retry when offline, "অনুমতি নেই" on 403. New `admin_tab_test`, `admin_tab_widget_test`. Not yet: collection list with void, customer create from the Admin tab, a live map.
### Fixed — server flag and setting names (M3, found when checking against the real server)
- The MF server names its switches `mf.module.collections` and its app settings `mf.location.sampling`; the app asked for `module.collections` and `location.sampling`, so against the real server every feature would have read as OFF and every setting as missing. Login and pull answers now drop the `mf.` prefix on flag and setting keys (`org.hotline` is also kept as `hotline`). Notes follow the visits switch (`mf.module.visits`) like the server. New `flag_keys_test`.
### Added — notification centre (M7, FR-MF-185)
- New feature `notifications`: `/notifications` lists the server notifications (newest first, 90 days), a tap marks one read and opens what it points at, "সব পড়া হয়েছে" marks all; an entry in the Me tab. Read online (the list is the server) with "ইন্টারনেট প্রয়োজন" and a retry when there is no network. Uses `GET /notifications` and `POST /notifications/read` (field-api A9c). FCM push receipt is separate and still waits for the owner Firebase setup. New `notifications_test`.
### Changed — my month and holidays follow the MF contract; Howlader reports removed (M3/M7, FR-MF-205)
- **My month** (`/performance`) now reads `GET /reports/me` (collected, receipts, visits, promises made and kept, days present and late) and keeps the last answer for offline reading. No targets, no rank, no "posted by ERP" figures.
- **Removed:** the leaderboard and the collection board (the server has no such routes; `reports.leaderboardVisibleToStaff` stays a server setting for later), the late-tier card on the performance screen, and their tests (`me_leaderboard_test`, `targets_reports_test`, `performance_late_test`: they tested Howlader features that no longer exist here). New `my_month_test`.
- **Holidays** read `GET /holidays` (all holidays, picked by year and branch on the phone).
- Strings: `perfReceipts`, `perfVisitsTotal`, `perfPromisesMade`, `reportNotAllowed` (bn and en). Needs field-api A9l for the visits, kept and attendance numbers.
### Changed — notices follow the MF contract (M7, FR-MF-186)
- The notices feature now reads the `notice` sync entity and sends the `notice_ack` mutation (`{noticeId, at}`) instead of the Howlader `broadcast` / `broadcast_ack`. The screens, offline behaviour and "পড়েছি" are unchanged. Needs field-api A9h. Not verified on a device.
### Changed — location upload follows the MF contract (M6, FR-MF-170)
- `POST /location/state` sends `states` (was `events`); the native service does the same. A batch refused with 422 `OFF_DUTY` is dropped on the phone (the server stores nothing off duty) instead of being re-queued for ever. Not verified on a device.

## [Unreleased]
### Changed — M6a attendance events on the MF contract
- The `attendance_event` mutation now carries the required `mock` flag (with `geo` and, when there is a photo, `selfieMediaId`); points, state events and the heartbeat already used the MF shapes. The phone still holds points back while a work-in is unsent, so `OFF_DUTY` is not hit by ordering.
### Changed — M5b photo upload on the MF media contract
- The media queue reads `MfMediaUpload` (`url`, empty when the file is already on the server) next to the older `uploadUrl`/`alreadyExists`; the presign and confirm paths are `/mf/media/upload-url` and `/mf/media/{id}/confirm` through the `/api/v1/mf` base. Camera photos only, kinds unchanged (`visit_photo`, `location_proof`, `selfie`).
### Changed — M5a visits, notes, promises, pins and contact attempts speak the MF contract
- `geoFields` now sends `geo{lat,lng,accuracyM,mock,at}` (MF `MfGeoFix`); promises send `loanId`; pin proposals go up as `pin_proposal` with `{customerId, method, lat, lng, mock, accuracyM?, photoMediaId?, note?}` (a mock fix is sent as mock and refused by the server, visible in Problems — never dropped).
- Pull handlers read the MF shapes: promise `createdBy` user ref + `loanId` + `paidTowardPoisha`; note `createdBy`; visit `user` ref; `pin_proposal` (`proposedBy`, `point`, `reason`). The fake API follows (pin rules, mock refusal). Tests: `mf_field_pull_test.dart`, pin flow tests updated to the MF body.
- Still open in M5: photos (MF media upload, PR A7d), the Broken chip and Today's Work check against MF data.
### Added — release job (acceptance MF-3 #1)
- CI job `apk` on push to main: builds the live APK (`config/live.env`, base URL `/api/v1/mf`; every call is under `/mf`), uploads it as an artifact and, when the release key is present, publishes a GitHub pre-release `ashar-alo-<version>-<run>.apk`. Owner secrets (once, `tool/make_release_keystore.sh`): `AA_KEYSTORE_B64`, `AA_KEYSTORE_PASSWORD`, `AA_KEY_ALIAS`, `AA_KEY_PASSWORD`, `GOOGLE_SERVICES_JSON`. Without the key main stays green and publishes no release (a debug key cannot update an installed app); without `GOOGLE_SERVICES_JSON` the build has no push.
- Gradle signing env renamed `STAFF_*` → `AA_*`. Not run here: no Android SDK in this environment, so the first main push is the first real APK build; check the job log.
### Changed — M4b receipt wording (FR-MF-079, CLAUDE.md §2.5)
- Receipt header shows the society's full name; "ফোনে আছে · সিঙ্ক হয়নি" until the server answered; `received`/`verified`/`resolved_applied` are the official states (badge "গৃহীত"), `resolved_refunded` counts as voided. No ERP wording left on the receipt.
### Changed — M4a collections on the MF contract (roadmap M4, FR-MF-070…074)
- The collect flow, receipt numbers, Problems and the Today totals keep working; underneath they now speak MF: the mutation sends `loanId` and `geo{lat,lng,accuracyM,mock,at}` (or `geoUnavailableReason`); receipt blocks come from `POST /mf/receipt-blocks` (`fromSeq/toSeq`, the day is cut from the server prefix and appended on the phone); a push answer `applied`/`replayed` is "received", a `conflict` keeps its code (LOAN_CLOSED, LOAN_NOT_FOUND, CUSTOMER_CLOSED, NOT_IN_SCOPE_AT_RECORD_TIME) in Problems.
- Pull of `collection` reads the MF shape (collector name, `conflictCode`, `resolution.note`, `void{by,reason}`) and a phone without the row (reinstall) takes its own collections from the server.
- Each MF loan is also written as a plan with its schedule lines (loan id = plan id, loan number = invoice number) so the collect flow, the schedule and the Home rows read it until the ERP concepts are removed (M3 last step).
- Tests: `mf_collection_sync_test.dart`, bridge assertions in `mf_customer_pull_test.dart`.
- Still open in M4: receipt image/PDF share with org details (FR-MF-079), amount-in-words + hold-to-confirm review, "আনুমানিক" label audit, FLAG_SECURE (NFR-MF-SEC-006).
### Added — M3b loans on the customer page, matured-unpaid badge
- Customer page gets a "ঋণ / Loans" section (extension point `customerSections`): loan number, status, server outstanding (labelled "সার্ভার অনুযায়ী"), arrears, instalment, maturity date and the next unpaid instalments, from the local `mf_loans` table (offline). `Customer.maturedUnpaid` (pay state `bad`) shows the "মেয়াদোত্তীর্ণ বকেয়া" badge on the list row. Tests: `loans_section_test.dart` (bn/en, font scale 1.3).
- Still open in M3: branch switch check, pay-state pins on the map, Home work list chips, removal of the ERP concepts and the legacy customer handler, fake API with MF data.
### Added — M3a MF customers and loans on the phone (partly done)
- Schema 27 (migration test from 26): `customers.pay_state/member_no/father_name/nid_last4` and table `mf_loans` (loan as sent, server outstanding/arrears, instalment, maturity).
- `MfCustomerPullHandler` maps the MF `customer` entity (totals, pay state, location point, phones without the guarantor's, loans) onto the existing customer cache, so list, search (loan number finds the member), map and detail read MF data; `MfLoanPullHandler` stores `loan`. A payload without `payState`/`totals` still goes to the old Howlader handler until the fake API and the ERP concepts are removed (next M3 step). Tests `mf_customer_pull_test.dart`, `migration_test.dart`.
- Still open in M3: Home work list with pay-state chips, customer page loans section, branch switch, pay-state pins, removal of plans/invoices/returned/ERP payment concepts, fake API with MF data.
### Changed — M2a auth on the MF contract (partly done)
- Pinned `contract/openapi.yaml` (MF tags only, `tool/filter_mf_openapi.py`) and generated `packages/mf_api_client` (`tool/gen_api.sh`; never hand-edit). Analysis excludes `packages/**`.
- Login sends `{login, password}`; `LoginResponse`/`ApiUser` read `MfAuthResponse` (permissions and flags inside `user`, `branches`). `X-Client: ashar-alo/…`; base URL `/api/v1/mf` (`config/live.env`, test updated).
- M2b: sync models read the MF shapes: bootstrap `done`/`feedSeq`, pull `me.permissions`/`me.flags`, push result `status`/`code`/`message`, mutation `clientTime` (no `deviceId`/`lastPullCursor` in the push body), app-config `enabled`/`minVersion`/`latestVersion`/`downloadUrl`. Unit test `test/core/mf_contract_models_test.dart`.
- M2c: login sends `deviceId` + `device` (without it the server treats the call as web: no refresh token, no device approval); `DEVICE_NOT_APPROVED`/`ACCOUNT_LOCKED` handling already matched the MF codes. Consent text (onboarding + settings) gets the member-data line `consentMembers` (bn/en).
- **Still open in M2:** release job (moves to the end of M3, once ERP concepts are gone and the app talks only to `/mf`) (only once the app calls `/mf` alone).
### Added — M1 bootstrap from staff-app (roadmap M1; partly done)
- Copy point: staff-app main `fce4dfd8cd960f1b40b908ba9455e1f5fe559f3f`. Package `staff_app` → `ashar_alo`, Android id `bd.asharalo.field` (Kotlin sources moved), launcher label "আশার আলো", method channel `bd.asharalo.field/permissions`, `config/live.env` gets `BUSINESS=ashar_alo`.
- Removed: features `cash`, `tags`, `handovers`, `cowork`, `hr`, `places`, `prospects`, `requests`, `tasks`, the Howlader `admin` tab (the MF office tab is MF-7, FR-MF-307), the cash meter and warning on Today, co-work from visits, the sync centre's place and deposit cards, and the tests that covered them (named cases only; no test was weakened).
- State: `flutter analyze` clean, `flutter test --exclude-tags screenshots` 565 passed, `tool/check_l10n.dart` ok (Flutter 3.50.1 / Dart 3.14). Generated drift code is committed as in staff-app.
- **Not yet true to the rules, on purpose, until M2:** the app still calls the Howlader routes (`/api/v1/...`) through the copied API layer, still has ERP concepts inside `customers` (plans, invoices, returned invoices, ERP payments, fresh ERP pull) and the Howlader brand colours; there is **no release job** so no APK is published. Do not install it for field use.
- **Still to do in M1:** brand theme and launcher icon (§2.2 of the design guide), glossary strings, `packages/mf_lints`, Makefile/CI check job, demo flavor with fake Ashar Alo data, `docs/upstream-ports.md`; the MF-only cleanup of `customers` belongs with M2/M3 (API layer replaced by `mf_api_client`).
- Not run: any emulator, device or APK build.

### Added — M1 brand, checks and CI (2026-12-04)
- **Brand:** Ashar Alo ramp (design guide §2.2) in `Brand`, dark primary `#6FD3A0`, brand action tone, `docs/design-tokens.json`; app name "আশার আলো"/"Ashar Alo"; a **placeholder launcher icon** (sunrise on green) until the owner's logo (OQ-18); receipt PDF author and map user-agent renamed.
- **Permissions:** every `Perm` key is now an `mf.*` key (`mf.pin.propose/approve`, `mf.notice.broadcast`, …), Howlader-only keys removed; `docs/mf-permission-catalog.json` (47 keys) is the catalog, `tool/check_permissions.dart` fails on any key outside it. Two transitional constants for the ERP secondary address map to `mf.customer.edit` and go away in M3.
- **Checks:** `tool/check_boundaries.dart` (no dio outside core/data, no gallery/file picker, no `DateTime.now()` outside `core/time`), `make check` runs l10n, permissions, boundaries, analyze and tests; **CI** workflow `check` job (generated code must be committed; analyze; tests). No release job yet.
- `docs/upstream-ports.md` created. A custom-lint package `packages/mf_lints` is replaced by the boundary script for now (simpler, same rules).
- Still open in M1: the demo flavor with fake Ashar Alo data (its fake API adapter returns Howlader-shaped data until M2 replaces the API layer).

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
