# CHANGELOG — dated, newest first

> **📄 Purpose** — The venture-wide history of what changed.
> **✅ What goes here** — one dated line per notable change, newest first.
> **🚫 What does NOT go here** — per-workspace detail → each workspace's `LOG.md`.
> **📌 Source of truth** — canonical for the repo's change history.
> **🗓️ Last reviewed** — 2026-08-08

## This venture's history

### 2026-08-08 — Adopted the Business OS template `v3.0`, in place

The whole repository was restructured from a flat set of seven documents into the nine-department
Business OS shape. **Viciniti is the first venture to adopt this template**, and it did so as an
*adoption* rather than a birth — see [TEMPLATE.md](TEMPLATE.md).

**Structure**
- The template's nine departments, governance files, playbooks, templates and tools copied in.
- `backend/xano/` → **`2-product/delivery/backend/xano/`**, moved whole, all 163 files, tracked by git
  as renames so the history survives. **Proven inert:** a dry-run push from the old path and one from
  the new path produced byte-identical output. Recorded as `DEC-2`.
- Root now holds only governance files, plus `profile.yaml`, which must stay at the root because the
  Xano tool finds it by walking up the directory tree.

**Content redistributed** — every fact moved to exactly one home
- `BRD.md` → split into [0-control-tower/CHARTER.md](0-control-tower/CHARTER.md) (the founding idea,
  verbatim), [0-control-tower/BELIEFS.md](0-control-tower/BELIEFS.md) (P1–P9), and
  [2-product/PRODUCT.md](2-product/PRODUCT.md) (FEAT-1…FEAT-17). The original is kept whole in
  [legacy/BRD.md](legacy/BRD.md) — never deleted (guardrail 4).
- `ASSUMPTIONS.md` → [5-backbone/assumptions.md](5-backbone/assumptions.md), all 47 rows byte-exact.
- `BUILD_LOG.md` → [2-product/LOG.md](2-product/LOG.md), intact; the July deploy events extracted
  forward into [2-product/logs/releases.md](2-product/logs/releases.md).
- `DESIGN.md` and the front-end brief → `2-product/delivery/architecture/`.
- `RESEARCH.md` → `1-insights/sources/`. ⏸ **Not yet converted into insight records** — that needs an
  answer the founder has not given.

**Rules**
- [CLAUDE.md](CLAUDE.md) merged: the template's guardrails plus **guardrail 6** (never touch the Xano
  sandbox) and **guardrail 7** (never assume — ask). Carries a sentinel comment so an overwrite by
  tooling is detectable.
- [README.md](README.md) rewritten as the plain-language front door, keeping the durable copy of the
  sandbox rule (`DEC-3`) and the founder's standing rules for how to talk to him.

**Recorded**
- Six decisions, `DEC-1`…`DEC-6`, with reversal triggers and a watcher for each.
- `DEC-1` is the important one: **the entire v1 feature set is provisional**, chosen on the founder's
  instinct rather than evidence, and any part of it that the post-front-end review contradicts changes.
- Registers populated with verified facts only. **Every unknown is marked `unconfirmed` or `⚠️ ask`
  rather than estimated** — eleven of them are queued in [INBOX.md](INBOX.md).
- Four findings logged in [AGENT_FEEDBACK_LOG.md](AGENT_FEEDBACK_LOG.md), three of them `UPSTREAM`.
  The main one: **the setup playbook is a birth checklist and cannot describe an adoption.**

**Found while doing it, and worth more than the restructure:** the live backend has **no localities**,
so no user can complete signup. The front end is untestable end to end until that is fixed.

### 2026-08-08 — First front end generated

Draftbit app `baf77054fa` created and a first version built from
[2-product/delivery/architecture/FRONTEND_BRIEF.md](2-product/delivery/architecture/FRONTEND_BRIEF.md) —
a complete API contract compiled from the backend source, including every response shape, because
Xano's published schema declares all responses as empty objects.

### 2026-07-14 — v1 backend built, deployed and tested

38 tables, 95 endpoints, 24 functions, 3 scheduled tasks. Deployed to Xano workspace 26 on branch
`v1`; 3 of 3 workflow test suites passed; verified live over public HTTP. Full narrative in
[2-product/LOG.md](2-product/LOG.md).

### 2026-07-14 — Own git repository and remote

This folder became its own repository with a private GitHub remote, and the parent Central Governance
repository stopped tracking its contents.

### 2026-07-07 — Concept named

"Viciniti", reviving the founder's earlier "Vicinity" idea.
