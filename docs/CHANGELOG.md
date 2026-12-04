# Changelog — ashar-alo

All notable changes. Format: Keep a Changelog. Contract version = field-api `docs/openapi.yaml` `info.version` used by the app (none yet).

## [Unreleased]
### Changed — MF-1 built (2026-12-04)
- field-api: **A1** core refactor (#69, contract 1.65.1: token audience, store parameters, `core/push`, `shared/domain`, dependency rules), **A2** `/mf/*` contract (#70, **1.66.0**: 139 operations, 118 `Mf*` schemas, FR-MF catalog, ADRs mirrored), **A3** `microfinance` module skeleton (#71: own database, MF identity, RBAC, branches, users, settings, flags, audit chain, isolation suite, `pnpm seed:mf`). admin-web: **W1** (#59: MF session, section, badge `biz.mf.*`, nine administration pages).
- Pinned contract for the app: field-api **1.66.0**.
- Not done by the agent (owner's, row Ops): deploy field-api and admin-web, set `microfinance.legalApproved` + reference and turn `module.microfinance` on in staging, back up the `ashar_alo` database, run `pnpm seed:mf` with a password of your choice (not committed).

### Changed — gate met (owner decision 2026-12-03)
- Roadmap §0 gate passed: staff-app work finished, all ★ open-question defaults accepted, copy point = staff-app main commit `fce4dfd8cd960f1b40b908ba9455e1f5fe559f3f`. MF-1 (A1 → A2 → A3 → W1) may start.

### Added — requirements set (owner request 2026-12-03)
- README, CLAUDE.md and docs 01–10: system analysis, FR-MF requirements with MF roles, permission catalog, flags and admin-editable settings, design guide (Ashar Alo brand, glossary), architecture (field-api module `microfinance`, isolation by token audience and separate database, sync), data model (`mf_*` collections, app tables), API contract outline (`/api/v1/mf/...`), admin-web Microfinance menu, ADR-MF-001..016 (reservation FR-MF-001 lifted by owner decision 2026-12-03, no ERP link, multi-branch users, manual customer entry, field-api money truth for MF), phased roadmap with acceptance criteria, open questions with defaults.
- No code. Implementation starts after the current Howlader staff-app work (roadmap §0).
