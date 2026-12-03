# 10 — Open questions for the owner (each with a proposed default)

How to answer: write the answer (or "default OK") in the **Answer** column with the date. ★ = blocking for the start of MF-1 (see `09-roadmap.md §0`); unanswered ★ questions after the gate use the default. Each answer may change an FR, setting or ADR — the linked item is updated in the same PR.

## A. Organisation, legal, brand

| ID | Question | Proposed default | Affects | Answer |
|---|---|---|---|---|
| OQ-01 ★ | Exact English spelling of the name: "Ashar Alo Sarbik Gram Unnayan Samabay Samity Ltd."? (alternatives: "Ashar Alo Sarbik Gram Unnayan Somobay Somity Ltd.", "… Samabaya Samiti Limited") | As written in the brief: **Ashar Alo Sarbik Gram Unnayan Samabay Samity Ltd.** — the spelling on the registration certificate wins | `mf.org.nameEn`, receipts, README | |
| OQ-02 ★ | Legal status and registration number: registered cooperative (Department of Cooperatives, Cooperative Societies Act 2001) or MRA-licensed? Registration no. for receipts and `microfinance.legalReference`? | Registered cooperative; number entered by the owner in settings before go-live; until then receipts omit the line | ADR-MF-001, `mf.org.registrationNo` | |
| OQ-18 ★ | Logo, colours, app name on the phone, Android app id | Placeholder logo until delivered; brand green `#13784C` + sunrise accent; launcher "আশার আলো"; app id `bd.asharalo.field` (cannot change after first install) | 03-design-guide §1–2, FR-MF-312 | |
| OQ-26 | Do staff say "গ্রাহক" (customer) or "সদস্য" (member)? | "গ্রাহক" (owner's word in the brief); a member no. field exists | glossary | |
| OQ-30 | Expected size: branches, staff, customers, loans, collections per day in year 1 | ≤ 10 branches, ≤ 50 staff, ≤ 10,000 customers, ≤ 3,000 collections/day | NFR-MF-PERF | |

## B. Loans and money

| ID | Question | Proposed default | Affects | Answer |
|---|---|---|---|---|
| OQ-03 ★ | Loan model: is "amount receivable" the total the customer still owes (principal + service charge already included)? Do loans have a fixed instalment amount and frequency (daily/weekly/monthly)? | Receivable = total still owed at entry; **optional** instalment plan (amount + frequency + first due date) per loan, setting on | FR-MF-060–062, ADR-MF-007/008 | |
| OQ-04 | Should the system calculate interest/service charge (flat or declining), or is it always pre-included in the receivable? | Not calculated in v1; pre-included | ADR-MF-008 | |
| OQ-05 ★ | When is a customer "overdue"? (a) any missed instalment, (b) only after maturity date, (c) both | (c) both: arrears from the instalment plan = overdue; maturity passed with balance = "মেয়াদোত্তীর্ণ বকেয়া" (red) | FR-MF-047, 062 | |
| OQ-06 | Savings (সঞ্চয়): do field staff also collect savings deposits / pay withdrawals? Separate balance per customer? | Not in v1; data model reserves `kind` for later; separate phase after go-live | 01 §3.3 | |
| OQ-07 | Admission fee, share capital, insurance/risk fund, passbook fee? | Not in v1 | — | |
| OQ-08 ★ | Can a customer have more than one active loan at the same time? | Max 1 active (`mf.loans.maxActivePerCustomer = 1`); new loan after the old one is paid off/closed | FR-MF-065 | |
| OQ-09 | Loan number format; do you keep paper ledger numbers to search by? | `{BRANCH}-{YY}-{SEQ5}` (e.g. `GLC-26-00042`) + optional `bookLoanNo` | FR-MF-066 | |
| OQ-11 | Must the office verify each collection (cash check) before it counts? | No: counted on receipt; manager can void with reason; verification setting exists (off) | FR-MF-073 | |
| OQ-13 | Late fee / penalty on missed instalments? | None in v1 (adjustment kind `charge` can add one manually with reason) | FR-MF-064 | |
| OQ-27 | Write-off and closing: who may do it, and is a written-off loan still collected if the customer pays later? | Only `mf_super_admin` (`mf.loan.adjust`); a later payment on a written-off loan arrives as a conflict and the admin applies it (reopen) | FR-MF-063, 067, 074 | |
| OQ-28 | Overpayment (customer pays more than the outstanding): accept as advance or refuse? | Accept and flag `overpaid`; admin decides (refund or keep as advance shown on the loan) | FR-MF-076 | |
| OQ-10 ★ | Cash handling: do staff deposit collected cash to the branch/bank daily, and should the app track cash in hand with a limit and deposits with slip photo? | Not in v1 (show "my collections today" totals by method instead); add `mf.module.cash` after the pilot if wanted | FR-MF-081/082 | |
| OQ-32 | Payment methods used: cash only, or also bKash/Nagad/Rocket/bank? | All five available, admin can remove some in settings | `mf.collections.methods` | |

## C. Customers and data

| ID | Question | Proposed default | Affects | Answer |
|---|---|---|---|---|
| OQ-12 ★ | Who enters customers: only office (admin/branch manager in admin-web) or also field staff from the app? Offline? | Office in admin-web; branch managers also in the app (online); field staff cannot create (permission can be granted later) | FR-MF-040, ADR-MF-011 | |
| OQ-14 ★ | May field staff see the full NID number? | No: last 4 digits; full for SA/AM/BM (`mf.customer.nid.view`) | FR-MF-048 | |
| OQ-15 | Customer photo? NID card photo? | Customer photo optional, **off** by default, camera only; no NID card photo in v1 | FR-MF-049 | |
| OQ-25 | Existing customers on paper/Excel: bulk import, or typed in one by one? | Provide CSV/XLSX import (MF-2b) if more than ~200 customers exist; else manual entry | FR-MF-050 | |
| OQ-31 | Extra protection for NID at rest (field-level encryption) beyond Atlas encryption at rest? | Atlas encryption at rest + masking + hashed uniqueness; field-level encryption later if required by counsel | ADR-MF-016 | |
| OQ-33 | Is NID mandatory for every customer? Guarantor NID too? | Customer NID required (setting can relax); guarantor NID not collected | FR-MF-040 | |
| OQ-34 | Field staff visibility: all customers of their branches, or only customers assigned to them? | All customers of their assigned branches (`branch`); `assigned` available per branch | FR-MF-052 | |

## D. Field operations

| ID | Question | Proposed default | Affects | Answer |
|---|---|---|---|---|
| OQ-21 ★ | Duty hours, weekly off day(s), holidays for Ashar Alo staff | 09:00–17:00, Friday off, late grace 15 min, break limit 60 min, selfie at work-in and work-out; national holidays entered by admin | `mf.attendance.defaultShift` | |
| OQ-20 | Receipts: digital (share image/PDF) enough, or thermal printer / SMS needed? | Digital share + 80 mm PDF in v1; Bluetooth printer and SMS later | FR-MF-079 | |
| OQ-22 | Promise rules: max days ahead, grace days, reminder time | 60 days, 0 grace, 09:00 | `mf.promises.*` | |
| OQ-35 | Visit outcome list for Ashar Alo | paid, partial paid, promised, not home, refused, shifted, sick, dead, runaway, guarantor contacted, other | FR-MF-102 | |
| OQ-36 | Daily targets / leaderboard for MF staff? | Not in v1; staff see their own month only | FR-MF-205 | |

## E. Accounts, platform, distribution

| ID | Question | Proposed default | Affects | Answer |
|---|---|---|---|---|
| OQ-16 ★ | Database: separate logical database `ashar_alo` on the same Atlas cluster (recommended), or same database with `mf_` collections only? | Separate database `ashar_alo`, same cluster, same backups | FR-MF-002, 014 | |
| OQ-17 ★ | Firebase and photo storage: same Firebase project / storage account with a separate app id and `mf/` folder, or fully separate accounts? | Same project/accounts, separate app id and folder (ADR-MF-013) | push, media | |
| OQ-23 | Which Howlader accounts should be linked to Ashar Alo accounts (one login for both)? | Only the owner's super admin (and area manager if wanted) | FR-MF-021 | |
| OQ-24 | Can the same person work for both businesses (two accounts, possibly same phone number)? | Yes, separate accounts and passwords | ADR-MF-003 | |
| OQ-19 | Distribution: GitHub Releases APK link (like staff-app) or Google Play closed track? | GitHub Releases APK; Play later | ADR-MF-014 | |
| OQ-29 | Later, share common code between staff-app and ashar-alo as a package? | Not in v1; revisit after go-live | ADR-MF-010 | |
| OQ-37 | One device per staff (device binding) like Howlader? | Yes; only the MF super admin may use several phones | FR-MF-025 | |
| OQ-38 | Retention: location points, photos, audit | Points 90 days, photos 12 months, audit 8 years (money) / 3 years (other) | settings | |
| OQ-39 | Admin-web: same domain and login page for both businesses? | Yes, same admin-web; business choice on the login page for MF-only admins | FR-MF-402 | |
