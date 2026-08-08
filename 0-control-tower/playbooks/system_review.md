# Playbook — the system review

> **📄 Purpose** — The checklist that keeps the loop turning: what gets checked, by whom, in what order — run **at the end of every working session** and **once on returning after a gap**.
> **✅ What goes here** — the review steps, what each produces, the routing rule, the disaggregation rule.
> **🚫 What does NOT go here** — when things fire → [../../TRIGGERS.md](../../TRIGGERS.md); the findings themselves → the owning truth files; the current focus → [../registers/priorities.md](../registers/priorities.md).
> **🔗 Related** — [../../TRIGGERS.md](../../TRIGGERS.md) · [../registers/priorities.md](../registers/priorities.md) · [../../5-backbone/registers/decision_watch.md](../../5-backbone/registers/decision_watch.md) · [../../5-backbone/registers/routing.md](../../5-backbone/registers/routing.md)
> **📌 Source of truth** — canonical for how a review is run.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

**Why this exists:** every register in this venture is worthless without a reader. Raw data is not
evidence until somebody reads it; a reversal condition nobody checks is decoration. This playbook is
the reader.

## When it runs — never on a weekday

| Trigger | Which pass |
|---|---|
| **End of every working session** | the full pass below — this is the heartbeat |
| **Returning after a gap** | the full pass **plus** the catch-up sweep in [../../TRIGGERS.md](../../TRIGGERS.md) — run once, not once per week missed |
| **A threshold is crossed** (unread log rows pile up, several new insights land) | the full pass, even mid-session |
| **A Level-3 event fires** | stop and ask immediately — never wait for a review |

Twenty sessions in a day means twenty passes. A quiet fortnight means none, then one on return.
**Nothing is scheduled; everything is triggered.**

## The pass

| # | Step | Who | Reads | Produces |
|---|---|---|---|---|
| 1 | Read the operational logs — any pattern? | agent | each engine's `logs/` + the operations spreadsheet | a new insight (`CI-##`), or "nothing new" recorded |
| 2 | Route new evidence to the beliefs it touches | agent | `../BELIEFS.md` | belief status/strength changes, with dated reasons |
| 3 | Any belief change → does it need an experiment? | agent | `../../4-learning/registers/experiment_backlog.md` | a queued `EXP-##` |
| 4 | **Check every decision's reversal conditions** | agent | `../../5-backbone/registers/decision_watch.md` | "none fired", or a flagged decision |
| 5 | Any feature status change? | agent | `../../2-product/PRODUCT.md` | updated claimed / partial / proven labels |
| 6 | Are metric thresholds breached? | agent | `../../4-learning/registers/metric_watchers.md` | alerts raised to the founder |
| 7 | Has anything expired? | agent | `../../1-insights/registers/research_runs.md` — recheck dates and reopen triggers | re-runs queued |
| 8 | Is the current focus still the right one? | founder | `../registers/priorities.md` | focus confirmed or moved |
| 10 | **Run the integrity check** — `python tools/integrity_check.py --template <path>`; it must pass before the session is called finished | agent | `../../tools/README.md` | links resolve, nothing orphaned, every department whole, no template drift |
| 9 | **Refresh the live board** — move finished rows into "Recently done", drop anything that has fallen off the ten, re-pull the dated duties, re-stamp the date | agent | `../../CURRENT_STATUS.md` | a board the founder can trust on sight |

**Step 4 is the one most often skipped.** New evidence reopens a decision; new reasoning does not.

**Step 9 is what makes the review visible.** Everything above changes files the founder may never
open; step 9 is where that work becomes a page he actually reads. Skip it and the review still
happened — but from the outside it looks identical to not having happened. Note the board is a
**view**: if a row disagrees with its owning file, the owning file wins and the board is wrong.

## ⚠️ Always disaggregate before concluding

An average is a summary of things that may be behaving completely differently. Split by group, by
time, by route, by cohort — **then** conclude. A headline number can clear its target while
concealing two populations with opposite outcomes, and the customers who quietly leave rarely
complain first.

## Routing — findings go to whoever owns the problem

Learning feeds **every** engine, not only insights:

| What the number says | Route it to |
|---|---|
| A weak sign-up or message | `3-growth/` |
| Poor retention or a broken experience | `2-product/` |
| We are talking to the wrong people | `1-insights/` |
| The money does not work | `0-control-tower/` |

Record every routed conclusion in [../../5-backbone/registers/routing.md](../../5-backbone/registers/routing.md),
so "we learned that" and "somebody acted on it" never get confused.

## Log of reviews run

| Session ended | Trigger (session end / return from gap / threshold) | Run by | Anything found | Focus changed? |
|---|---|---|---|---|
| _(none yet)_ | | | | |
