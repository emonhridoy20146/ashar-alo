# 03 — Design Guide (Ashar Alo app + Microfinance pages in admin-web)

Design intent is the Howlader staff-app's: **a tool used with one thumb, in sunlight, on a cheap phone, while a customer watches** — calm, fast, Bangla-first. This guide lists only what differs; everything else follows `staff-app/docs/03-design-guide.md` (app) and `admin-web/docs/03-design-guide.md` (web).

## 1. Brand

| Item | Value |
|---|---|
| Display name (bn) | **আশার আলো** (full legal name on receipts, About, login footer: আশার আলো সার্বিক গ্রাম উন্নয়ন সমবায় সমিতি লিঃ) |
| Display name (en) | **Ashar Alo** (full: Ashar Alo Sarbik Gram Unnayan Samabay Samity Ltd. — spelling TBC, OQ-01) |
| Meaning | "Light of hope" — the brand uses a deep green ("growth, village, trust") with a warm sunrise accent for the logo only |
| Launcher label | `আশার আলো` (Bangla device) / `Ashar Alo` (other locales) |
| Android application id | `bd.asharalo.field` (proposed, OQ-18) |
| Logo | From the owner (OQ-18). Until delivered: a placeholder mark — a rising half-sun over three lines (field rows) in brand-600 with the accent sun; never shipped to production without owner approval |
| Tone of voice | Respectful, plain village Bangla; "আপনি" form; no jargon; amounts always with ৳ and words on money screens |

## 2. Tokens

### 2.1 Shared tokens v1.4 (identical to admin-web and staff-app)
Neutral, semantic, **status**, **pay state**, tag kind, action tone, spacing (4-pt), radius, shadow, motion and icon rules are taken **unchanged** from `admin-web/docs/03-design-guide.md §2` (canonical) / `staff-app/docs/03-design-guide.md §2`. They must stay identical: a change there is applied here in the same week (owner rule for shared tokens v1.x). Status is never shown by colour alone (icon + label).

### 2.2 Ashar Alo brand ramp (replaces only the `brand` group in this app)
Proposed values (pending the owner's logo, OQ-18). Contrast of 600 on white = 5.5:1 (AA for text).

| Step | Light | Use |
|---|---|---|
| 50 | `#EAF7F0` | tonal backgrounds, selected rows |
| 100 | `#D2EFDF` | `primaryContainer` |
| 200 | `#A6DFC0` | |
| 300 | `#72C99C` | |
| 400 | `#3FAE78` | |
| 500 | `#1F925E` | |
| **600** | **`#13784C`** | **primary** (buttons, FAB, active nav) |
| 700 | `#0F603D` | pressed |
| 800 | `#0D4C31` | |
| 900 | `#0B3E29` | `onPrimaryContainer` |
| 950 | `#062317` | |
| Accent (logo/splash only) | `#F5A524` sunrise | never for UI states (collides with warning) |
| Dark theme primary | `#6FD3A0` on `#0B0E14`; `primaryContainer` `#0F603D`; `onPrimaryContainer` `#D2EFDF` | |

M3 `ColorScheme.fromSeed(seedColor: Color(0xFF13784C))` then overridden role by role as in the staff-app table (§3.1), replacing only the brand-derived roles (`primary`, `onPrimary`, `primaryContainer`, `onPrimaryContainer`). `success`/`paid` stay the shared green `#166534`; because brand and success are both green, success is **always** shown with its check icon and label (rule already in NFR-A11Y-003).

### 2.3 admin-web
The admin panel keeps its own (Howlader) brand; inside the Microfinance menu it adds only a **business badge** "আশার আলো" (brand-600 `#13784C` text on brand-50 `#EAF7F0`, radius full, 12/600 label) in the header and on the sidebar section icon. This is the only new token pair for admin-web (`biz.mf.fg` / `biz.mf.bg`, dark `#6FD3A0` / `#0F2A1A`) and must be added to `admin-web/docs/03-design-guide.md §2` and `design-tokens.json` in the same PR (roadmap W1).

### 2.4 Typography, sizing
Unchanged: Noto Sans Bengali + Inter (tabular figures for money), body 17 sp, min 16 sp content, 48 dp targets, 56 dp primary buttons, font scale 1.3 supported.

## 3. App information architecture

Bottom navigation (4, + Admin for office keys): **হোম (Home)** · **গ্রাহক (Customers)** · **ম্যাপ (Map)** · **আমি (Me)** · [**অ্যাডমিন (Admin)**].
Global: sync chip, duty chip, bell. FAB on Home/Customers: **আদায় (Collect)**.

```
Splash/version gate → Login (MF) → Change password → PIN → Privacy & tracking consent (MF text) → Permissions primer
                                         ↓
                                  Work-in (if not on duty and attendance required)
┌──────────────┬──────────────┬──────────────┬──────────────┬──────────────┐
│ Home         │ Customers    │ Map          │ Me           │ Admin*       │
│ • Duty card  │ • Search     │ • Pay-state  │ • Attendance │ • Dashboard  │
│ • Progress   │ • Filter     │   pins       │ • My month   │ • Inbox      │
│ • Chips      │   chips      │ • Filters    │ • Today's    │ • Pin        │
│ • Work list  │ • List       │ • Sheet      │   work       │   approvals  │
│ • Quick      │ • Branch     │ • Set pin    │ • Leave      │ • Staff on   │
│   actions    │   switch     │              │ • Notices    │   duty       │
│              │              │              │ • Sync centre│ • Broken     │
│              │              │              │ • Settings   │   promises   │
└──────────────┴──────────────┴──────────────┴──────────────┴──────────────┘
Customer page → Collect · Visit · Promise · Pin · Note · Call (customer/guarantor) · Navigate
```

## 4. Key screens (differences from staff-app)

### 4.1 Customer header
Name (titleLarge) · "পিতা: <father's name>" (bodyMedium) · branch chip (if user has > 1 branch) · pay-state badge · member no. Outstanding (headlineSmall, tabular) with "সর্বশেষ সিঙ্ক: ১০:৪২" (bodySmall). If unsynced collections exist: second line "ফোনে আদায় ৳৫০০ · আনুমানিক বাকি ৳১২,০০০" in `pending` colour.

### 4.2 Loan card (replaces the ERP invoice card)
Loan no. · taken on · maturity date (red "মেয়াদ শেষ" chip if matured unpaid) · receivable at entry · collected · adjustments (if any) · **outstanding**. With an instalment plan: instalment amount and frequency, next due date, arrears and missed count, lines list (date, amount, paid, status). No products, invoice numbers or ERP labels anywhere.

### 4.3 Collect flow
As staff-app §5.4 with: loan picker (only when > 1 active loan), keypad chips "কিস্তি ৳৫০০", "বকেয়া ৳১,৫০০", "সম্পূর্ণ ৳১২,০০০"; overpay confirm when amount > outstanding; success screen with receipt number, "ফোনে সংরক্ষিত · সিঙ্ক হবে" or "সার্ভারে জমা হয়েছে"; share image/PDF.

### 4.4 Customer form (app, online, only with `mf.customer.create`) and admin form
Sections: গ্রাহকের তথ্য (name, father's, mother's, mobile, NID, address) · জামিনদার (name, mobile, address) · ঋণ (amount receivable, loan taken date, maturity date, optional instalment plan) · review step with amount in words. Bangla digits accepted in every number field.

### 4.5 Status chips used
`dueToday`, `overdue` (arrears), `promised`, `paid`, `pending` (unsynced), pay-state `bad` labelled **"মেয়াদোত্তীর্ণ বকেয়া"** (matured unpaid), `mock`. No `returned`, `badSuggested` or tag-kind chips in v1.

### 4.x Samity line and samity filter chip (FR-MF-230)
- **Samity line:** `groups_rounded` icon (18) + "কোড · নাম" in `bodySmall`, `onSurfaceVariant`, one line, under the branch/invoice line of a customer row and under the customer page header. Nothing when the member has no samity or the user lacks `mf.samity.view`. TalkBack: "সমিতি: কোড · নাম".
- **Samity filter chip:** first chip of the customers filter row (`FilterChip`, group icon); label "সমিতি" or "সমিতি (২)" when picked; opens a bottom sheet with "সব সমিতি" and one checkbox row (≥ 48 dp) per samity, closed ones marked "বন্ধ", button "শেষ". Hidden when the user has one samity or none. Tokens only; works at font scale 1.3.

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
| Promise to pay | প্রতিশ্রুতি | Promise | |
| Broken promise | কথা রাখেননি | Promise broken | |
| Visit | ভিজিট | Visit | |
| Location pin | লোকেশন পিন | Location pin | |
| Branch | শাখা | Branch | |
| Samity (cluster of members under a branch) | সমিতি | Samity | label "কোড · নাম" (e.g. "S-01 · উত্তর পাড়া") |
| Duty / attendance | ডিউটি / হাজিরা | Duty / Attendance | |
| Field staff | মাঠকর্মী | Field staff | |
| Branch manager | শাখা ব্যবস্থাপক | Branch manager | |
| Write-off | অবলোপন | Write-off | |
| Adjustment | সমন্বয় | Adjustment | |
| Microfinance (menu) | মাইক্রোফাইন্যান্স | Microfinance | admin-web sidebar |
