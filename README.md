# Ashar Alo — field app and requirements

**আশার আলো সার্বিক গ্রাম উন্নয়ন সমবায় সমিতি লিঃ**
**Ashar Alo Sarbik Gram Unnayan Samabay Samity Ltd.** *(English spelling to be confirmed by the owner — OQ-01)*

Ashar Alo is a microfinance cooperative (সমবায় সমিতি). It is a **separate business** from Howlader Electronics, with its own branches, field staff, members/customers and loans. It shares the owner and the technical platform of the Howlader Field Operations System (FOS), but **no data**.

## What this repository is

1. **Now:** the system requirements for the Ashar Alo microfinance product (`docs/`). Docs only — no code yet.
2. **Later (after the current Howlader staff-app work, see `docs/09-roadmap.md §0`):** the Flutter field app for Ashar Alo staff — an adaptation of the Howlader `staff-app`, offline-first, Bangla + English, branded Ashar Alo. CI builds a downloadable APK (GitHub Releases).

## The product in one picture

```
 Ashar Alo field staff                Ashar Alo admins / owner
 ┌─────────────────────┐              ┌───────────────────────────────────────┐
 │ ashar-alo app       │              │ admin-web (existing Howlader panel)   │
 │ (this repo, Flutter)│              │  sidebar → "মাইক্রোফাইন্যান্স" menu      │
 └─────────┬───────────┘              └──────────────┬────────────────────────┘
           │ /api/v1/mf/* (MF token, aud=mf)          │ /api/v1/mf/* (MF token via exchange or MF login)
           ▼                                          ▼
 ┌─────────────────────────────────────────────────────────────────────────┐
 │ field-api — new module `microfinance` (own mf_* collections, own users, │
 │ roles, permissions, flags, settings, audit, change feed)                │
 │ Howlader modules untouched; no ERP / Laravel link for Ashar Alo         │
 └─────────────────────────────────────────────────────────────────────────┘
                             MongoDB Atlas (existing cluster)
```

- **No ERP.** Customers and loans are entered manually in the admin panel. field-api is the money truth for Ashar Alo collections.
- **Isolation.** Ashar Alo users can never reach Howlader data and Howlader users can never reach Ashar Alo data; the owner reaches both through a linked account.
- **Multi-branch users.** A user can be assigned several Ashar Alo branches and works only with the customers of those branches.

## Documents

| File | Content |
|---|---|
| `CLAUDE.md` | Rules for AI agents working in this repo |
| `docs/01-system-analysis.md` | Business, actors, scope in/out, risks |
| `docs/02-requirements.md` | FR-MF-xxx functional requirements, NFRs, roles, permission catalog, flags, settings |
| `docs/03-design-guide.md` | Brand, tokens, app IA, Bangla naming and glossary |
| `docs/04-architecture.md` | App architecture, field-api module design, tenancy/isolation, sync |
| `docs/05-data-model.md` | Mongo `mf_*` collections and app local tables |
| `docs/06-api-contract-outline.md` | `/api/v1/mf/...` endpoints with request/response shapes |
| `docs/07-admin-web-scope.md` | Microfinance sidebar menu and pages in admin-web |
| `docs/08-decisions.md` | ADR-MF-xxx decisions |
| `docs/09-roadmap.md` | Phased PR plan across field-api, admin-web and this app, with acceptance criteria |
| `docs/10-open-questions.md` | Questions for the owner, each with a proposed default |

## Related repositories
- `field-api` — backend and API contract owner (`docs/openapi.yaml`); will get module `microfinance`.
- `admin-web` — admin panel; will get the Microfinance menu.
- `staff-app` — Howlader field app; the source this app is adapted from.
