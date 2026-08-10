# Decision watch — who checks whether a decision has expired

> **📄 Purpose** — Make reversal conditions real by giving each one a watcher and a trigger that forces the check.
> **✅ What goes here** — one row per live decision: its reversal conditions, the named watcher, when it was last checked, and whether anything has fired.
> **🚫 What does NOT go here** — the decision itself → [../DECISION-LOG.md](../DECISION-LOG.md); metric alarms → `../../4-learning/registers/metric_watchers.md`.
> **🔗 Related** — [../DECISION-LOG.md](../DECISION-LOG.md) · [../../0-control-tower/playbooks/system_review.md](../../0-control-tower/playbooks/system_review.md) · [routing.md](routing.md)
> **📌 Source of truth** — canonical for decision freshness.
> **🗓️ Last reviewed** — 2026-08-08

**Reversal conditions nobody checks are decoration.** Every decision in `DECISION-LOG.md` writes
down what would overturn it — this file is what makes that promise operational. Checking it is a
fixed step of the [system review](../../0-control-tower/playbooks/system_review.md) — run at every
session end and once on returning from a gap — and it is the step most often skipped.

**This is a decay check, not a scheduled one.** Nothing runs while you are away; the conditions
simply sit here until the next session reads them.

**The anti-thrash rule governs reopening:** new **evidence** reopens a decision; new **reasoning**
does not. Someone who has simply been having second thoughts does not get to relitigate; data does.

## Live decisions

| Decision | Made | Reversal conditions | Watcher | Last checked | Fired? |
|---|---|---|---|---|---|
| **DEC-7** — Meena-first; tradespeople sold to only at ~40% density | 2026-08-10 | The field afternoon finds <10 home earners, or none will list · Meenas generate no resident pull in the pilot's first months · months 1–12 funding proves impossible (re-opens Suresh-first) · tradespeople turn out to pay even at low density | the founder (field afternoon) + W-2 | 2026-08-10 | no — ⚠️ and its first step is blocked on naming the pilot locality |
| **DEC-1** — the v1 feature set is provisional | 2026-08-08 | **The structured review after the front-end build.** Any of FEAT-1…FEAT-17 that the review contradicts changes, in both the front end and the backend. Also fires early if any of P1–P9 is contradicted by real evidence | the founder | 2026-08-08 | **no — but this is the one to watch.** It is the largest open risk in the venture |
| **DEC-2** — adopt the Business OS in place | 2026-08-08 | Nothing foreseen. Reversal is one `git revert` | W-2 | 2026-08-08 | no |
| **DEC-3** — the sandbox rule is deliberately duplicated | 2026-08-08 | The Xano CLI gaining a genuine cross-project mismatch warning, **or** the account gaining per-workspace sandboxes | W-2 | 2026-08-08 | no |
| **DEC-4** — the front end is mirrored read-only from Draftbit | 2026-08-08 | Draftbit adding two-way sync between GitHub and its builder | W-2 | 2026-08-08 | no — ⏸ and not yet implemented; no front-end repository exists |
| **DEC-5** — phone numbers in full international form | 2026-08-08 | Nothing foreseen. Changing it later needs a data migration, so it hardens quickly | W-2 | 2026-08-08 | no — ⚠️ **still awaiting the founder's confirmation** |
| **DEC-6** — build the backend ahead of the evidence | 2026-07-14 | Superseded in substance by DEC-1 | the founder | 2026-08-08 | superseded |

## Decisions with a real calendar edge

Not decision decay — genuine outside deadlines that will change what is possible. Kept here because
they force a decision, and the calendar itself lives in the function tier.

| What | Date | Why it forces a decision | Where the date lives |
|---|---|---|---|
| Draftbit Pro expires | **2026-08-10** | After it, front-end authoring changes or stops. Decides whether DEC-4 survives in its current form | [../../6-money/registers/subscriptions.md](../../6-money/registers/subscriptions.md) |

## Reversed / superseded

| Decision | Superseded by | Date | The evidence that forced it |
|---|---|---|---|
| _(none yet)_ | | | |

*Never delete a decision. A superseded one stays, marked, with the chain intact — that history is
how a future agent understands why the current answer is the current answer.*
