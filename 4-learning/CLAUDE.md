# 4 · Learning — CLAUDE.md

> **📄 Purpose** — Measure what happened and feed the truth back to every engine.
> **✅ What goes here** — `METRICS.md`, `EXPERIMENTS.md`, plus `registers/`.
> **🚫 What does NOT go here** — the fixes themselves → the workspace that owns the problem; who a worker is and what they may do → `7-people/registers/roster.md`.
> **📌 Source of truth** — canonical for measurement and conclusions.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

**Tier: engine.** This is where the evidence ladder is enforced on everyone else. Triggered by work
and by decay, not by the calendar.

**Role:** measure what happened; feed conclusions back to every engine.
**Reads:** every published truth file.
**Owns / writes:** `METRICS.md`, `EXPERIMENTS.md`; `registers/analytics_stack.md`, `registers/metric_watchers.md` (every threshold has a **named** watcher — a number nobody watches is decoration), `registers/experiment_backlog.md` (ranked by cost-of-learning: cheapest kill-shot first, not most exciting first), `registers/agent_performance.md` (how well the AI workforce actually did); `playbooks/experiment_run.md`.

**The line that keeps this department from duplicating another:** `7-people/` holds
**establishment** — who exists and what they are allowed to do. This folder holds **evaluation** —
how well they actually performed. Never restate one in the other; link.

**Disaggregate before concluding.** An aggregate hides splits, and the split is usually the finding.
Check the obvious cuts before writing a conclusion, and say in the record which cuts you checked.
**How it works:** for each experiment, record the belief tested, the prediction made *before* the result, the actual result, and the conclusion; route each conclusion to the workspace that owns the problem (weak sign-up page → growth; low retention → product; wrong audience → insights; poor margin → control tower); propose belief-status changes to the control tower with evidence attached; explicitly flag when a sample is too small to conclude.
**Stop and ask the founder when:** a belief the focus depends on is contradicted; a conclusion implies stopping or pivoting the focus; a guardrail event.
