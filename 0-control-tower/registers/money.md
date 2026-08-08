# Money — the glance view: can we survive, and what may I spend?

> **📄 Purpose** — The founder's one-screen answer in the middle of a decision: how much runway is left, and what an agent is currently allowed to spend.
> **✅ What goes here** — cash, burn, runway, the current spend cap, and the total already committed.
> **🚫 What does NOT go here** — **the books** → `../../6-money/MONEY.md`; individual transactions → `../../6-money/logs/ledger.md`; the list of recurring costs → `../../6-money/registers/subscriptions.md`; per-unit cost-vs-price → `../../2-product/registers/unit_economics.md`.
> **🔗 Related** — [approvals.md](approvals.md) · [../../6-money/MONEY.md](../../6-money/MONEY.md) · [../../6-money/registers/subscriptions.md](../../6-money/registers/subscriptions.md) · [../../2-product/registers/unit_economics.md](../../2-product/registers/unit_economics.md)
> **📌 Source of truth** — canonical for **runway and the current spend cap**. Everything else about money is canonical in `6-money/`. The bank/card statement wins on any conflict.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

**Guardrail 1 stands above everything here:** an agent never spends money — including raising an
existing budget — without the founder's explicit approval in the session. This file records what
*was* approved; it never authorises anything by itself.

## Why this file is short, and stays short

This is the **boardroom view**, not the accounts department. `6-money/` holds the books; this holds
the two numbers a decision actually needs. Keeping them separate is what stops the same figure
existing in three places and drifting apart — the most common bookkeeping failure in a small venture.

**The three money files and their three questions** are set out in
[../../6-money/MONEY.md](../../6-money/MONEY.md). They are reconciled against each other at every
close, in [../../6-money/playbooks/monthly_close.md](../../6-money/playbooks/monthly_close.md) step 5.

## Position

| Measure | Value | As of | Source |
|---|---|---|---|
| Cash available | _not yet defined_ | | bank statement |
| Committed but not yet paid | | | `6-money/registers/subscriptions.md` + open approvals |
| Monthly burn | | | `6-money/MONEY.md` period summary |
| Runway (months) | | | computed, never estimated |
| **Current spend cap per action** | | | set by the founder |

**Runway is computed, not felt.** If the inputs are not current enough to compute it, say so here
rather than carrying forward a stale number — a runway figure nobody trusts is worse than a blank.

## Approved one-off spends

What the founder authorised. Whether it was actually spent is a ledger question, not this file's.

| Date | What | Amount | Approved by | Against which decision | Spent? (ledger ref) |
|---|---|---|---|---|---|
| _(none yet)_ | | | | | |

## Recurring commitments

Moved. They live in **[../../6-money/registers/subscriptions.md](../../6-money/registers/subscriptions.md)**,
with renewal dates, cancellation deadlines, shared-cost splits and tax treatment. Only their **total**
appears above, as *committed but not yet paid*.
