# 2 · Product — CLAUDE.md

> **📄 Purpose** — Decide what to build, specify it, and build & document it — discovery and delivery as one engine.
> **✅ What goes here** — `PRODUCT.md`, `discovery/` (whether to build), `delivery/` (how — the code and its docs), plus `registers/` and `logs/`.
> **🚫 What does NOT go here** — beliefs → `0-control-tower/`; metrics → `4-learning/`; the pain being solved → `1-insights/PROBLEMS.md`.
> **📌 Source of truth** — `PRODUCT.md` for intent; the code in `delivery/` for behaviour.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

**Tier: engine.** The evidence ladder applies — only `user did` and above may justify building
something. Triggered by work, not by the calendar.

**Role:** decide what to build and specify it (discovery); then build it reliably (delivery — the codebase lives here).
**Reads:** `CHARTER.md`, `BELIEFS.md`, `SEGMENTS.md`, `INSIGHTS.md`, `PROBLEMS.md`, `METRICS.md`.
**Owns / writes:** `PRODUCT.md`; `discovery/` (options, tradeoffs, whether to build); `delivery/` (architecture, frontend, backend, database, plus `verification_status.md` and `bugs_and_tech_debt.md`); `registers/stack.md` (every third-party service the product touches, with its autonomy level), `registers/environments.md`, `registers/unit_economics.md`; `logs/releases.md` (what shipped, when, to whom), `logs/delivery_operations.md` (the contract for raw operating data — the rows live in Sheets); `playbooks/release_run.md`.

**Where releases are recorded:** `logs/releases.md` is canonical for *what shipped and when*.
`delivery/` holds the code and its documentation, not the shipping history. One home per fact.
**How it works:** no feature enters `delivery/` without a linked belief or insight justifying it; every feature stores its decision chain (problem → evidence → expected outcome → success metric → decision); every spec states how success will be measured so `4-learning/` can read it. Discovery and delivery must never drift apart.
**Stop and ask the founder when:** promoting a spec/decision; any spend; any outside contact (e.g., a release that reaches users); a guardrail event.
