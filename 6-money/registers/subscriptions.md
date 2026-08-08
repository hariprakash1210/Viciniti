# Subscriptions & recurring costs

> **📄 Purpose** — Every cost that recurs without anyone deciding again — the money that leaves whether or not a session happened this week.
> **✅ What goes here** — one row per recurring charge: what it is, the plan, the amount, the cycle, the next charge date, who it is billed to, whether it is shared with other ventures, its tax treatment, and how to cancel.
> **🚫 What does NOT go here** — credentials of any kind (guardrail 3); what a tool is *used for* and its autonomy level → the engine that owns it; one-off purchases → [../logs/ledger.md](../logs/ledger.md); filing deadlines → [../../8-obligations/registers/filings_calendar.md](../../8-obligations/registers/filings_calendar.md).
> **🔗 Related** — [../MONEY.md](../MONEY.md) · [accounts.md](accounts.md) · [../../2-product/registers/stack.md](../../2-product/registers/stack.md) · [../../3-growth/registers/ad_accounts.md](../../3-growth/registers/ad_accounts.md) · [../../4-learning/registers/analytics_stack.md](../../4-learning/registers/analytics_stack.md)
> **📌 Source of truth** — canonical for **what each tool costs and when it renews**. The engine registers remain canonical for what each tool *does*. The vendor's billing page wins on the live amount.
> **🗓️ Last reviewed** — 2026-08-08

**On splitting a shared cost:** an agent **never decides the split**. It may lay out the usage and
the options; the founder chooses the basis and it is written down beside the number. **An equal split
is not a default** — the fair basis might be usage, revenue, record count, or a judgement only the
founder can make. A split nobody can explain is a number that will be argued with later.

**Why this is centralised when the tools themselves are not.** The engine that uses a tool owns its
configuration, its autonomy level and its failure modes — that knowledge belongs next to the work.
But cost has to be seen in one place, or nobody ever notices that the total has quietly doubled.

**Why the *shared* column exists.** A subscription used by more than one venture is not this
venture's cost. Charging it entirely here makes this venture look worse than it is and the other one
better — and every margin number downstream inherits the error.

> ⚠️ **Every amount in this register is `unconfirmed`.** The agent has not been told any figure and
> will not estimate one — a guessed number stops looking like a guess the moment it is written down.
> These need ten minutes with the two billing pages. → [../../INBOX.md](../../INBOX.md)

## Active subscriptions

| # | Service | Plan | Amount | Cycle | Next charge | Billed to | Shared? | Tax treatment | Owning register | Cancel by |
|---|---|---|---|---|---|---|---|---|---|---|
| S-1 | **Draftbit** | Pro | ⚠️ `unconfirmed` | ⚠️ `unconfirmed` | **2026-08-10 — expires** | the founder | ⚠️ **ask** — is Draftbit used by any other venture? | `unconfirmed` | [../../2-product/registers/stack.md](../../2-product/registers/stack.md) | ⚠️ `unconfirmed` — **and the date is imminent** |
| S-2 | **Xano** | Essential-level *(assumed, never verified)* | ⚠️ `unconfirmed` | ⚠️ `unconfirmed` | ⚠️ `unconfirmed` | the founder | ⛔ **SHARED — split not decided.** One account serves Viciniti (ws 26), declut.ai (25), NearbyPro (24) and Zetabot (14) | `unconfirmed` | [../../2-product/registers/stack.md](../../2-product/registers/stack.md) | ⚠️ `unconfirmed` |
| S-3 | **GitHub** | ⚠️ `unconfirmed` | ⚠️ `unconfirmed` | ⚠️ `unconfirmed` | ⚠️ `unconfirmed` | the founder | likely shared across all ventures | `unconfirmed` | [../../2-product/registers/stack.md](../../2-product/registers/stack.md) | — |
| S-4 | **AI provider** — routed through the founder's organisation subscription, used by the Draftbit build agent | ⚠️ `unconfirmed` | ⚠️ `unconfirmed` | ⚠️ `unconfirmed` | ⚠️ `unconfirmed` | the founder | almost certainly shared | `unconfirmed` | — | — |

### ⛔ S-2 — the Xano split is a founder decision and it is blocking

`playbooks/venture_setup.md` step 18 is explicit: where a tool is shared, an agent may lay out the
options and the numbers but **never chooses**, and **an equal split is not a default**. The fair
basis might be:

- **Even** — a quarter each. Simple; ignores that the four ventures use wildly different amounts
- **By usage** — Viciniti holds 38 tables and 95 endpoints, and its instance-wide task and test
  quota consumption is measurable
- **By revenue** — nothing earns yet, so this defers the question rather than answering it
- **By record count** — measurable once there are real users; meaningless today
- **Something only the founder can see** — a reason none of the above captures

**Until he chooses, every margin figure this venture produces is wrong, and nobody would know.**
→ [../../INBOX.md](../../INBOX.md)

## Trials and free tiers with a paid cliff

The most avoidable charge in any venture. Every trial gets a row **on the day it starts**.

| # | Service | Started | Free until | What it becomes | Decision due by | Status |
|---|---|---|---|---|---|---|
| _(none recorded)_ | | | | | | |

## Cancelled / lapsed

Kept, never deleted (guardrail 4) — because "we tried that and dropped it" is information, and
because a cancellation that did not actually stop the billing is a real and common failure.

| # | Service | Cancelled on | Last charge | Cancellation confirmed? | Why dropped |
|---|---|---|---|---|---|
| _(none yet)_ | | | | | |
