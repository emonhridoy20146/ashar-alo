# 03 — Design Guide (Ashar Alo app + Microfinance pages in admin-web)

**Design system "খাতা ও আলো" (Ledger & Light), v2.0 — owner decision 2026-12-12 (ADR-MF-020).** The Ashar Alo app has its **own** design language. It must never read as a re-coloured Howlader staff-app: palette, type, shape, icons and navigation structure all differ. This guide is the single source for the app; `staff-app/docs/03-design-guide.md` no longer applies to it. (admin-web Microfinance pages keep following the admin-web guide, §6.)

## 0. Concept

### 0.1 Who uses it
- **মাঠকর্মী (field officer):** walks or cycles between samity meetings from early morning, collects weekly instalments from 20–40 members sitting together, writes in passbooks, carries cash. Cheap Android phone, bright sun, patchy network, one free hand. Their real tools are the **passbook (পাসবই)** and the **collection sheet**; the app must feel like a better version of those, not like office software.
- **শাখা ব্যবস্থাপক (branch manager):** the same app plus the office section; checks who is on duty, approves pins, reads the day's totals.
- Members do not use the app in v2. They see it over the officer's shoulder and on the receipt, so every money screen must be readable and honest to a watching member (big amount, words, receipt number).

### 0.2 What it should feel like
A well-kept ledger in morning light: **warm paper, dark ink, one lamp-coloured accent.** Calm, plain, respectful village Bangla. Nothing shiny: no gradients on surfaces, no glass, no decorative circles. Money is the largest thing on any screen that has money.

### 0.3 Five rules that make it Ashar Alo (and not Howlader, and not a template)
1. **Sheets, not cards.** Content sits on flat paper sheets divided by ruled hairlines, like ledger rows. No grid of identical bordered rounded cards; no card inside a card.
2. **One accent, one job.** Marigold "প্রদীপ" is only for the money action (আদায়) and the sunrise. Everything else is pine ink on paper.
3. **The sunrise.** Progress towards the day's collection is a sun rising over a horizon line (`SunriseDial`). It is the one signature graphic; it is not repeated as decoration.
4. **Rows read like a ledger.** Name left, amount right in tabular figures, one status stamp, a hairline. Amounts align in a column down the page.
5. **A dock, not a tab bar.** A floating dock with the collect button in its centre replaces the top branch bar + Material navigation bar + FAB (§3).

## 1. Brand

| Item | Value |
|---|---|
| Display name (bn) | **আশার আলো** (full legal name on receipts, About, login footer: আশার আলো সার্বিক গ্রাম উন্নয়ন সমবায় সমিতি লিঃ) |
| Display name (en) | **Ashar Alo** (full: Ashar Alo Sarbik Gram Unnayan Samabay Samity Ltd. — spelling TBC, OQ-01) |
| Meaning | "Light of hope": a lamp/sunrise over a field. Pine ink for trust and the village, marigold for the light |
| Launcher label | `আশার আলো` (Bangla device) / `Ashar Alo` (other locales) |
| Android application id | `bd.asharalo.field` |
| Mark | `AloMark`: a marigold half-sun rising over a pine horizon with two short field furrows, drawn in code (no bitmap). Wordmark "আশার আলো" in Anek Bangla 700 beside or under it. Until the owner delivers a logo (OQ-18) this is the mark |
| Tone of voice | Respectful, plain village Bangla; "আপনি" form; no jargon; amounts always with ৳ and in words on money screens |

## 2. Tokens (Alo tokens v2.0 — `docs/design-tokens.json`, `lib/core/theme/tokens.dart`)

The app's tokens are **its own** since v2.0 and are no longer kept identical to admin-web / staff-app. `test/core/theme/tokens_test.dart` checks Dart against the JSON and checks contrast (text ≥ 4.5 : 1, frames and icons ≥ 3 : 1) in light and dark.

### 2.1 Colour

**Pine (brand, `Brand`)** — primary ink for actions, active states, links.

| 50 | 100 | 200 | 300 | 400 | 500 | **600** | 700 | 800 | 900 | 950 |
|---|---|---|---|---|---|---|---|---|---|---|
| `#EEF7F2` | `#DCEFE6` | `#B5DDCB` | `#84C5AB` | `#4FA688` | `#26856A` | **`#0F5B48`** | `#0C4A3B` | `#0A3A2E` | `#082C23` | `#041A14` |

600 on paper = 7.5 : 1. Dark theme primary `#7FD1B0` (10.3 : 1 on night).

**Marigold (accent, `Lamp`)** — `#F2A20C` (light) / `#FFC04A` (dark) with ink `#2A1A00` on it (8 : 1 / 10 : 1); tint `#FCEFCF` / `#3A2A08`. Only: the collect button, the sun, the brand mark, "today" on calendars. Never a status colour, never text on paper.

**Paper (neutral, `Neutral`, warm)**

| 0 sheet | 25 | 50 paper | 100 | 200 rule | 300 | 400 frame | 500 | 600 ink-2 | 700 | 800 | 900 ink | 950 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `#FFFDF8` | `#FDFAF3` | `#FBF7EF` | `#F3EDE0` | `#E6DDCB` | `#CFC4AD` | `#9A8D74` | `#7A6F5C` | `#655B4A` | `#4A4337` | `#332E25` | `#1F1B14` | `#12100B` |

**Night (dark surfaces, `DarkTokens`)** — warm charcoal, never blue-black: background `#12140F`, surface `#1A1D16`, raised `#23271E`, border `#34392D`, frame `#6F6A5A`, text `#EFEADD`, textSecondary `#B9B29F`, primary `#7FD1B0`.

**Status and semantic** (always icon + label, never colour alone):

| Token | Light fg / bg | Dark fg / bg | Meaning |
|---|---|---|---|
| `overdue` / `danger` | `#B3261E` / `#FBE9E5` | `#FF8A7A` / `#3A1612` | arrears, errors, failed sync |
| `dueToday` / `warning` | `#7A4B00` / `#FBEFD2` | `#F5C26B` / `#33260A` | due today, cautions |
| `promised` | `#2F4B8F` / `#E6ECF8` | `#9DB6F5` / `#172444` | promise to pay |
| `paid` / `success` | `#1E6B3A` / `#E4F2E6` | `#7BD694` / `#12301B` | paid, synced, on duty |
| `partial` | `#8A3A12` / `#FBE8DC` | `#F5A37A` / `#3A1E10` | part paid |
| `pending` | `#5B5445` / `#EFE9DB` | `#CFC7B2` / `#2B2A22` | on the phone, not synced |
| `info` | `#0B5F73` / `#E0F1F4` | `#6FCBE0` / `#0C2B33` | notices, neutral information |

Pay state, tag-kind and action tones are derived from the same seven families (no extra hues). Payment-method marks: cash = pine, bKash `#C2185B`, Nagad `#D8590B`, Rocket `#6A3FA0`, bank `#0B5F73`, other `#655B4A` (glyphs only, no third-party logos).

### 2.2 Type
Two families, both with Bangla **and** Latin glyphs so a line never mixes fonts:
- **Anek Bangla** (600, 700) — display: screen titles, amounts, numbers on the dial. Slightly condensed, strong conjuncts.
- **Hind Siliguri** (400, 500, 600) — text: body, labels, buttons, inputs. Designed for small Bangla on low-density screens.
- JetBrains Mono (500, 600) — receipt and loan numbers only.

| Role | Family | Size / line | Weight |
|---|---|---|---|
| display (amount hero) | Anek | 40 / 48 | 700 |
| headline (screen title) | Anek | 28 / 36 | 700 |
| title L / M / S | Anek | 22 / 30 · 18 / 26 · 16 / 24 | 600 |
| body L / M / S | Hind | 17 / 28 · 16 / 26 · 14 / 22 | 400 |
| label L / M / S | Hind | 16 / 24 · 14 / 20 · 12 / 16 | 600 |

Body ≥ 16 sp for content; 14 sp only for meta lines. Bangla needs taller lines than Latin: never set `height` below 1.35. Amounts use Bangla or Latin digits by the language setting (`core/format`), tabular where the font provides it.

### 2.3 Shape, elevation, spacing
- Spacing: 4-pt scale (unchanged values). Screen margin **20** (was 16). Section gap 28.
- Radius: `xs 6` · `sm 8` (stamps, small chips) · `md 12` (inputs) · `lg 16` (tiles, notices) · `xl 22` (sheets) · `xxl 30` (bottom sheets, dialogs) · `full` (buttons, dock, chips). Buttons are **pills**.
- Sheets: `Neutral.0` on paper with a 1 dp hairline edge (`Neutral.200`, needed in sunlight) and **no shadow**; rows inside are separated by a 1 dp rule (`Neutral.200`) inset 20 dp from the left. A sheet is never nested in a sheet.
- Elevation: exactly two shadows, both warm ink `rgb(31 27 20)`: `dock` (floating dock, collect button) and `lift` (bottom sheets, menus). Dark theme: no shadows, raised surfaces + border.
- Inputs: filled `Neutral.100`, radius md, no outline at rest, 2 dp pine outline on focus, label above the field (not floating inside).
- Targets ≥ 48 dp; primary buttons 56 dp; ledger row ≥ 64 dp.

### 2.4 Motion
`fast 140 ms` (press, chip) · `base 240 ms` (sheet, page) · `slow 420 ms` (sunrise, success mark); curve `easeOutCubic` in, `easeInCubic` out. Pages slide up 12 dp and fade (not the Material zoom). The sun rises once per screen entry; nothing loops. With "remove animations" on in Android, everything is instant.

### 2.5 Iconography
**Phosphor** icons (MIT; Regular and Fill fonts bundled in `assets/fonts`), regular weight, 24 dp; **fill** weight for the active dock item and inside status stamps. Reached only through `AloIcons` (`lib/core/theme/alo_icons.dart`) so no screen names an icon font directly. Material `Icons.*` is not used in the app.

### 2.6 Components (all in `lib/core/ui/`)
| Component | Use |
|---|---|
| Root header | each root tab opens with a kicker line (date) and a large Anek title on the paper. No coloured app bar |
| `StatusPill` (`lib/app`) | top row of the shell: online/offline in words + the branch in view; opens the status sheet (internet, GPS, sync, branch switch). GPS icon and bell sit at the right of the same row |
| `Sheet` + `LedgerRow` | the list building block: leading mark, title, meta, trailing amount / stamp / chevron, hairline |
| `Stamp` (`StatusBadge`) | status: tinted pill with fill icon + label |
| `SunriseDial` | day target vs collected |
| `FigureStrip` | 2–3 figures in one sheet divided by vertical rules (replaces KPI card grids) |
| `Notice` (`InfoBanner`) | inline message: tinted, icon, one action; left edge bar in the tone colour |
| `EmptyState` | line drawing of the horizon with the sun low, title, one sentence, one action |
| `AloDock` | floating dock (§3) |
| Page kit (`paper.dart`) | `paperAppBar` (back arrow only), `PageHead` (kicker + title), `LedgerRow`/`LedgerRule`, `LedgerSkeleton`, `FigureStrip`, `MarginNote`, `PaperRoundButton`, `MapFootSheet` — every page is built from these |
| Buttons | filled pine pill (primary), marigold pill (collect only), tonal sand pill (secondary), text |

**States (every screen):** *loading* — ledger-row skeletons on the sheet (no spinner in the middle of a blank page); *empty* — `EmptyState`; *error* — `Notice` danger with "আবার চেষ্টা করুন"; *offline* — the status pill turns sand with a cloud-slash icon and online-only actions show "ইন্টারনেট প্রয়োজন" in place; *unsynced money* — `pending` stamp "ফোনে আছে · সিঙ্ক হয়নি". *not allowed* (403) — `Notice` info with a lock, "এটি দেখার বা করার অনুমতি আপনার নেই।", no retry; *gone* (404) — `Notice` info, the list is read again; *no such page* (a link the app cannot open) — `PageHead` "পাতাটি পাওয়া যায়নি", `EmptyState` with "আজ-এ ফিরুন" (never the router's English error).

## 3. App information architecture

**Floating dock** (pill, 68 dp, 12 dp above the system bar, `dock` shadow): **আজ (Today)** · **গ্রাহক (Customers)** · **[ আদায় ]** · **খাতা (Ledger)** · **আরও (More)**. The centre is the marigold collect button (64 dp circle, lifted 12 dp above the dock); it opens the member picker for a collection. There is no top bar shared by tabs and no FAB.

```
Splash → Login → Change password → PIN → Consent → Permissions primer → First download
┌───────────────┬────────────────┬──────────┬────────────────────┬──────────────────┐
│ আজ            │ সদস্য           │ [আদায়]  │ খাতা                │ আরও              │
│ • Sunrise dial│ • Search first │ member   │ • Cash of the day  │ • Profile, duty  │
│   (target)    │ • Samity groups│ picker → │   by method        │ • Attendance,    │
│ • Duty strip  │ • Filters      │ collect  │ • Today's receipts │   leave          │
│ • Today's     │ • List ⇄ Map   │ flow     │ • Collection sheet │ • Notices        │
│   samities    │                │          │   by samity        │ • Sync centre    │
│ • Needs you   │                │          │ • Overdue / at risk│ • Settings       │
│   (alerts)    │                │          │ • Promises         │ • Office* (admin)│
│               │                │          │ • Day end · My     │                  │
│               │                │          │   month · Calculator│                 │
└───────────────┴────────────────┴──────────┴────────────────────┴──────────────────┘
Member page → Collect · Visit · Promise · Pin · Note · Call (member/guarantor) · Navigate · Passbook
```
Route paths are unchanged (`/today`, `/customers`, `/map`, `/me`, `/admin`) plus `/khata`; the map is opened from সদস্য (toggle) and is no longer a tab.

## 4. Key screens

### 4.0 Splash, login, gates
Splash: paper background, `AloMark` centred, the sun rises once (420 ms). Login: paper, mark and wordmark top-left, "স্বাগতম" headline, fields on the page (no hero block, no gradient), full legal name in the footer. PIN: large dots, a 3×4 keypad of flat keys divided by rules.

### 4.1 Member header
Name (headline) · "পিতা: <father's name>" (bodyMedium) · samity line · pay-state stamp · member no. Outstanding (display, tabular) with "সর্বশেষ সিঙ্ক: ১০:৪২" (bodySmall). If unsynced collections exist: second line "ফোনে আদায় ৳৫০০ · আনুমানিক বাকি ৳১২,০০০" in `pending`.

### 4.2 Loan sheet (passbook page)
Loan no. (mono) · taken on · maturity date ("মেয়াদ শেষ" stamp if matured unpaid) · receivable at entry · collected · adjustments · **outstanding**. With an instalment plan: instalment amount and frequency, next due date, arrears and missed count, and the lines as passbook rows (date · amount · paid · stamp). No products, invoice numbers or ERP labels anywhere.

### 4.3 Collect flow
Loan picker (only when > 1 active loan), amount in display type with words under it, flat keypad, suggestion chips "কিস্তি ৳৫০০", "বকেয়া ৳১,৫০০", "সম্পূর্ণ ৳১২,০০০"; overpay confirm when amount > outstanding; hold-to-confirm on the marigold button; success screen = the receipt itself (perforated top edge), receipt number, "ফোনে সংরক্ষিত · সিঙ্ক হবে" or "সার্ভারে জমা হয়েছে"; share image/PDF.

### 4.4 Customer form (app, online, only with `mf.customer.create`) and admin form
Sections: গ্রাহকের তথ্য · জামিনদার · ঋণ · review step with amount in words. Bangla digits accepted in every number field.

### 4.5 Status stamps used
`dueToday`, `overdue` (arrears), `promised`, `paid`, `partial`, `pending` (unsynced), pay-state `bad` labelled **"মেয়াদোত্তীর্ণ বকেয়া"** (matured unpaid), `mock`.

### 4.6 Samity line and samity filter (FR-MF-230)
- **Samity line:** users-three icon (18) + "কোড · নাম" in `bodySmall`, ink-2, one line, under the member's name in rows and under the member header. Nothing when the member has no samity or the user lacks `mf.samity.view`. TalkBack: "সমিতি: কোড · নাম".
- **Samity filter chip:** first chip of the members filter row; label "সমিতি" or "সমিতি (২)" when picked; opens a bottom sheet with "সব সমিতি" and one checkbox row (≥ 48 dp) per samity, closed ones marked "বন্ধ", button "শেষ". Hidden when the user has one samity or none.

### 4.7 Location marks: fix grade, break, precise gate (FR-MF-170, 175, 176)
- **Fix grade** (`FixGradeBadge`, `lib/core/location/fix_grade.dart`): a 24 dp `StatusPill` with icon + word + "±N মি" / "±N m" — ভালো (good, ≤ 30 m, crosshair, `paid` colours), মাঝারি (fair, ≤ 100 m, target, `dueToday`), দুর্বল (poor, > 100 m, warning, `overdue`). Shown only where a fix already exists (set pin, work-in / work-out GPS line, tracking card); never a new GPS read for it, never a block.
- **Poor fix on the set-pin screen:** a warning `Notice` that says what it means and two outlined 48 dp buttons under it: "আবার চেষ্টা" (asks the GPS again) and "ম্যাপে বসান" (the notice steps aside for an info notice "drag the map…"). The send button is unchanged.
- **Break:** while a break pauses location the duty chip, the attendance status and the tracking card say **"বিরতি — লোকেশন বন্ধ"** (warning tone, coffee icon); never a red / danger state.
- **Location gate** keeps its look; the steps are 1 permission · 2 all the time · 3 precise location ("সঠিক অবস্থান", with the path Settings → Apps → আশার আলো → Permissions → Location → "Use precise location") · 4 GPS.

### 4.8 Day's route and offline area (FR-MF-327, 328)
- **Route sheet (`/route`):** `PageHead` (date kicker, "আজকের রুট"; under it, when sorted, `FixGradeBadge` + "আপনার অবস্থান থেকে কাছের জন আগে"), a `FigureStrip` (আজ কিস্তি · পিন আছে · মোট পথ (সোজা)), one `MarginNote` saying why the order is what it is (info "ডিউটি শুরু করলে দূরত্ব অনুযায়ী সাজানো হবে" off duty; warning "বিরতি — লোকেশন বন্ধ…" on a paused break; info "খোঁজা হচ্ছে…"; warning "অবস্থান পাওয়া যায়নি" with an outlined 48 dp "আবার অবস্থান নিন"), then **stop rows**: the member's ledger row (`CustomerTile`, instalment in the amount column, no list distance) and under it a stop line "৩ নং · আগের জন থেকে ৪৫০ মি" in labelLarge ink-2 with two 48 dp pills on the right — outlined "পথ দেখুন" (directions) and the marigold "আদায়" (the one money action). A collection on this phone today adds a `paid` stamp "আজ আদায় ৳৫০০". Members without a pin follow under a `SectionHeader` "পিন নেই (N)" with one ink-2 line of why; their rows have no "পথ দেখুন". TalkBack: "নাম: পথ দেখুন", "নাম: আদায়".
- **Offline area (`/map/offline`):** entry is a `PaperRoundButton` (cloud-download) above the locate button on the members map and a Settings › Work row, both only when the office allows it. Page: `PageHead` (kicker "ম্যাপে দেখা অংশ" / "শাখার সদস্যদের পিন ঘিরে"), `FigureStrip` (আয়তন · জুম · টাইল), info `MarginNote` with the Wi-Fi hint and size, warning note when the top zoom was lowered for the 3,000 cap, danger note for a refusal (too large, too many tiles, no area) with no start button. Running: an 8 dp rounded progress bar (live region) with "N / M টাইল", an outlined 56 dp "বন্ধ করুন" and the line that leaving stops it. Result: a success (or warning when stopped / some failed) note "নতুন · আগেই ছিল · পাওয়া যায়নি".

### 4.9 Office section (FR-MF-307, ADR-MF-023)
- **Entry:** the first row under "আরও", only when the user can see at least one office list. Each list (numbers, inbox, staff on duty with its map, broken promises, pin approvals, collection conflicts, today's collections) is shown by its own key and module flag; a module that is off removes only its list.
- **Hub:** the day's collection as the one large figure, the portfolio on a figure strip, the counts as rows with the number in its column (a chevron only when the user may open that list), then the lists as plain rows under an ink rule.
- **Lists:** ledger rows on the paper, ruled off; the member's name from the phone's own list, the meta line under it, the amount (`MoneyText`) in its column. Loading draws `LedgerSkeleton`; offline / not allowed / gone / failed are notices in their tone; empty is the horizon `EmptyState`.
- **আদায়ের দ্বন্দ্ব (collection conflicts):** read only. A `MarginNote` (info) under the head says the office decides each one in admin-web. Row: warning mark (sync-problem icon), member, the reason (`conflictCode` in words) on the first meta line and "date · staff" on the second, the amount right; a tap opens the member.

- **ডিউটিতে কর্মী · ম্যাপ (FR-MF-330):** reached by "ম্যাপে দেখুন" (a text button at the right of the on-duty page head). Each staff member is a 40 dp round mark at their last point, in the tone of its state: success = up to date, warning = on a break or old, danger = fake location, muted = lost. The page head counts staff "without a location yet". A tap opens a `MapFootSheet` with the name, "শেষ অবস্থান {time} · {n} মিনিট আগে", the state in words and the `FixGradeBadge`. The on-duty list rows carry the same badge and state words.
- **আজকের আদায় (FR-MF-329):** a `MarginNote` says that only collections that reached the office are shown and that there is no single total. A closed `FigureStrip` holds three labelled figures (জমা হয়েছে · যাচাইয়ের অপেক্ষায় · সমস্যা, the problem figure in danger ink when not zero). Then one `SectionHeader` per group with a coloured dot and the count, and its rows: payments mark in the group's tone, member, "time · collector · রসিদ no.", the reason for a problem or a void, and the amount in its column. A voided or refunded amount is struck through in muted ink, and its group shows its own sum on a line under the header. **Never one unlabelled total.**

### 4.10 Paths and arrows
The app's fonts (Anek Bangla, Hind Siliguri) have no "→". Any text that shows a settings path ("সেটিংস → অ্যাপস → …") is drawn with `PathText` (`core/ui/path_text.dart`), which draws each "→" as the `AloIcons` arrow, sized and coloured with the text; TalkBack reads the steps as words. Never put a raw "→" in a `Text`.

### 4.11 Every page at 360 dp and font scale 1.3
Every officer page and every manager page is opened by a test at 360 dp, in bn at font scale 1.0 and 1.3 and in en at 1.3 (`officer_routes_test`, `manager_routes_test`). A row that can grow (a badge with words, two buttons side by side, coordinates) must wrap or shrink: use `Flexible` / `Wrap`, never a fixed `Row` of unbounded texts.

## 5. Receipts
80 mm card/PDF: org full name (bn), registration no., branch name and phone, "আদায় রসিদ", receipt no., date-time (Dhaka), customer name + father's name, loan no., amount (figures + words), method (+ txn ref), staff name and code, outstanding after this collection with "সিঙ্কের পর চূড়ান্ত" until confirmed, hotline. English variant from the language setting.

## 6. Admin-web Microfinance pages
Follow admin-web §3–§7 exactly (DataTable, Drawer, ReasonDialog, StatusBadge, KPI → list links, "as of" lines, 390/1440 px). Inside the MF menu, every page title is prefixed in the browser tab with "আশার আলো · " so a user never confuses the two businesses.

## 7. Glossary (Bangla UI terms — use these exact words)

| Concept | Bangla (UI) | English (UI) | Note |
|---|---|---|---|
| Customer (loan taker) | গ্রাহক | Customer | "সদস্য" (member) is an alternative — OQ-26 |
| Father's name | পিতার নাম | Father's name | |
| Mother's name | মাতার নাম | Mother's name | |
| Mobile | মোবাইল নম্বর | Mobile | |
| Address | ঠিকানা | Address | |
| NID | জাতীয় পরিচয়পত্র (এনআইডি) নম্বর | NID number | |
| Guarantor | জামিনদার | Guarantor | |
| Loan | ঋণ | Loan | |
| Amount receivable (outstanding at entry) | পাওনা টাকা | Amount receivable | |
| Outstanding | বকেয়া / বাকি | Outstanding | "বাকি" in lists, "বকেয়া" in headers |
| Loan taken date | ঋণ গ্রহণের তারিখ | Loan taken date | |
| Maturity / expiry date | মেয়াদ শেষের তারিখ | Maturity date | |
| Matured unpaid | মেয়াদোত্তীর্ণ বকেয়া | Matured unpaid | |
| Instalment | কিস্তি | Instalment | |
| Arrears | বকেয়া কিস্তি | Arrears | |
| Collection | আদায় | Collection | |
| Receipt | রসিদ | Receipt | |
| Promise to pay | promise (Latin, as in the Howlader staff-app; "Promise" at the start, "promise-এর") | Promise | owner 2026-12-14 |
| Broken promise | কথা রাখেননি | Promise broken | |
| Visit | ভিজিট | Visit | |
| Target (day / month) | লক্ষ্য | Target | never "টার্গেট" |
| Location pin | লোকেশন পিন | Location pin | |
| Branch | শাখা | Branch | |
| Samity (cluster of members under a branch) | সমিতি | Samity | label "কোড · নাম" (e.g. "S-01 · উত্তর পাড়া") |
| Duty / attendance | ডিউটি / হাজিরা (never "উপস্থিতি") | Duty / Attendance | owner 2026-12-14 |
| Field staff | মাঠকর্মী | Field staff | |
| Branch manager | শাখা ব্যবস্থাপক | Branch manager | |
| Write-off | অবলোপন | Write-off | |
| Adjustment | সমন্বয় | Adjustment | |
| Microfinance (menu) | মাইক্রোফাইন্যান্স | Microfinance | admin-web sidebar |
