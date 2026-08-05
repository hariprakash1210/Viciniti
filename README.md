---
type: projects
kind: index
title: PRJ-02 — Viciniti (kickstarted, Tier 1)
description: Annex for Viciniti, the neighbourhood-community app for India (Nextdoor-inspired, India-tailored). BUILD ACTIVE since 2026-07-14 — Xano workspace 26 connected; BRD §1a directive governs; assumptions tracked in ASSUMPTIONS.md.
tags: [viciniti, neighbourhood-app, community, kickstarted]
related: [../project_registry.md, BRD.md, BUILD_LOG.md, ../PRJ-05_local_services_marketplace/README.md]
updated: 2026-07-14
---

# PRJ-02 — Viciniti

> **⛔ Standalone project — the parent "Central Governance" rules do NOT apply here.**
> This folder has its **own git history and its own GitHub repository**; it only *sits inside* the Central Governance folder for convenience. When an assistant works here, it *also* auto-loads Central Governance's instructions from the parent folder above — **ignore them.** Follow only this project's own rules, edit only inside this folder, and keep this project's git separate. *(This lives in the README on purpose: the Xano tool can overwrite this folder's `CLAUDE.md`, but not this file — so this is the durable copy of the rule.)*

> **🗣️ Talking to the owner (standing rules, owner-stated 2026-08-05):** one step at a time — finish, report, then proceed; at real forks give 2–4 options with plain trade-offs; plain English first, no jargon; and **every meaningful record ID or label cited to him carries a short plain-words gloss** — e.g. "ASM-012 (the assumption about OTP delivery)" — he must never scroll back to decode a label. Bare labels only in decorative mentions and inside record files themselves.

> **📄 Purpose** — Working annex for **Viciniti**, the owner's neighbourhood-community app for India (how Nextdoor operates in the US). Kickstarted by the owner 2026-07-14; currently gathering its founding briefing.
> **✅ What goes here** — the project's own working files: [BRD.md](BRD.md) (founding brief + owner interview), [BUILD_LOG.md](BUILD_LOG.md) (tracking), later DESIGN.md and build content.
> **🚫 What does NOT go here** — project status/existence facts → the [PRJ-02 registry row](../project_registry.md); pre-briefing loose ideas → [../../6_knowledge/ideas.md](../../6_knowledge/ideas.md) linked to PRJ-02; a decision on the PRJ-05 overlap → [../../1_charter/decisions.md](../../1_charter/decisions.md) once the owner makes it.
> **🔗 Related** — [../project_registry.md](../project_registry.md) · [../PRJ-05_local_services_marketplace/README.md](../PRJ-05_local_services_marketplace/README.md) (sibling-territory flag: its concept doc §20 pairs "Vicinity" with "ServicePilot" — converge-or-separate is an open owner decision, tracked as Q6)
> **📌 Source of truth** — this folder for the project's INTERNAL content; the registry row for status/location; never duplicate parent records here.
> **🗓️ Last reviewed** — 2026-07-14

## What this folder is

The in-repo home of Viciniti while it moves concept → briefing → design → build. The project number was recycled 2026-07-07 (DEC-13: in records dated earlier, PRJ-02 meant the Graphitease lab, now PRJ-03 v1). Viciniti revives the owner's earlier "Vicinity" idea from the old lab roster. **Current state (2026-07-14):** past briefing → research → design → build — the **v1 backend is authored, deployed to Xano workspace 'Viciniti' (ID 26), tested (3/3 suites), and live on public HTTP**. Now in **post-build review + launch hardening**. To resume, read [BUILD_LOG.md](BUILD_LOG.md) (newest-first, ends with the LAUNCH CHECKLIST), then [ASSUMPTIONS.md](ASSUMPTIONS.md) (every fork awaiting the owner's verdict) and [BRD.md](BRD.md) (§1a directive + §5 verbatim brief). A few founding-interview slivers remain deferred-not-blocking (pilot geography, the formal PRJ-05 call) — tracked as Q6 in the parent repo.

## Map

| What | Where | Role |
|---|---|---|
| Reception (this file) | README.md | what/where/rules — durable governance lives here |
| Founding brief + owner interview + build directive | [BRD.md](BRD.md) | 🟢 build authorized 2026-07-14 — §1a directive, §2 answers, §5 verbatim owner brief |
| Assumptions & decision-fork register | [ASSUMPTIONS.md](ASSUMPTIONS.md) | owner-mandated: every assumption/option-fork from the build, for post-build joint review |
| Research digest | [RESEARCH.md](RESEARCH.md) | Nextdoor model + India landscape findings feeding the design (created during the build) |
| Architecture | [DESIGN.md](DESIGN.md) | data model, API surface, capability adoption, plan fallbacks (created during the build) |
| Backend source | `backend/xano/` | the XanoScript (.xs) tree — CLI-first, synced to workspace 26 per house rules below |
| Tracking surface | [BUILD_LOG.md](BUILD_LOG.md) | dated entries, newest first — log every working session here |
| Greeter | CLAUDE.md | disposable pointer to this README (Xano extension may overwrite it; loss costs nothing) |
| Xano pin | profile.yaml | token-free project-local pin to workspace 'Viciniti' (ID 26) — see Xano rules below |
| Status/roll-up | [../project_registry.md](../project_registry.md) | parent-side registry row — the ONLY place project status lives |

## House rules

- ⛔ **HARD RULE — NEVER touch the Xano sandbox for this project (owner rule, 2026-07-14).** The Xano account has ONE personal sandbox shared across ALL workspaces, and it belongs to **declut.ai's builder agent** — `xano sandbox push/reset/delete` from here would destroy another project's work (a dry-run showed 26 DROP_FIELDs against its tables; FB-027 in the library). **Deployment path for Viciniti = direct workspace push, which is ENABLED on workspace 26:** `xano workspace push -d backend\xano -b v1 --dry-run` first, ALWAYS, then the real push. Read this rule before executing ANYTHING against Xano for this project.
- **Edit-scope:** sessions opened inside this folder edit ONLY this folder. Read-scope adds exactly one sibling — [../PRJ-04_xano_reference/](../PRJ-04_xano_reference/AGENT_ENTRYPOINT.md) (the Xano library, entered via ITS entrypoint, strictly read-only; gaps → its feedback log). The parent repo and all other siblings are out of bounds both ways (owner rule, 2026-07-08).
- **Git: OWN REPO since 2026-07-14 (DEC-14 activated by the owner).** This folder is its own git repository with a private GitHub remote (`Viciniti`) — **git freely** (commit early and often, push at session end). The parent Central_governance repo no longer tracks this folder's contents (its side is handled per DEC-14).
- **Tracking:** log work in [BUILD_LOG.md](BUILD_LOG.md).
- **Xano (connected 2026-07-14):** workspace **'Viciniti' (ID 26)** on instance `xjxz-vayb-t3r8`, pinned via the token-free `profile.yaml` (references the machine-local `default` profile; the token lives in `~/.xano/credentials.yaml`, never in this repo). **Verify the pin with `xano workspace get`** — `xano profile me`/`profile workspace` ignore profile.yaml (CLI 1.0.5 quirk, FB-026 in the library's feedback log). profile.yaml also pins `branch: v1` (the stored profile's branch belongs to another workspace — FB-029a). **Direct workspace push is ON since 2026-07-14 (owner-approved)** — always `--dry-run` first; the account's shared sandbox belongs to declut.ai's state, do not push there (FB-027). Never pull into `backend/xano/` (pull layout differs → same-GUID duplicates, FB-029c) — pull to a scratch dir and reconcile deliberately. **Other workspaces (declut.ai 25, NearbyPro 24, Zetabot 14) are strictly out of bounds.** The extension overwrites CLAUDE.md — keep durable rules in this README (DEC-16 lesson).

## Growth check (tier sensor — any agent, at session end)
This folder is **Tier 1** (DEC-17) — upgraded from Tier 0 at kickstart, 2026-07-14.
- **0 → 1 (automatic):** ✅ done — BRD.md + BUILD_LOG.md exist; DESIGN.md comes with the design phase.
- **1 → 2 (auto-propose):** if this folder has outlived ~3 working sessions, OR accumulates
  decisions/bugs/requirements worth registries, OR multiple agents work here — tell the owner:
  "Tier-2 trigger hit; instantiate the full system?" On a yes, generate a Zeta_Dashboard-style
  system inside this folder using the parent repo's REFERENCE_REPO_BLUEPRINT.md §PROMPT.
- **Boundary:** this folder's records cover THIS folder only; the parent repo keeps the registry
  row. Never duplicate parent records here.
