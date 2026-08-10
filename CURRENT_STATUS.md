# CURRENT STATUS — the live board

> **📄 Purpose** — One screen answering *"what is going on right now, and what has just been done?"* — the page the founder opens first and the page an agent refreshes last.
> **✅ What goes here** — one row per thing actually in flight, and a short bounded list of what was recently finished.
> **🚫 What does NOT go here** — the single strategic focus → [0-control-tower/registers/priorities.md](0-control-tower/registers/priorities.md); anything awaiting the founder's decision → [INBOX.md](INBOX.md); where the last session stopped → [HANDOFF.md](HANDOFF.md); the permanent history → [CHANGELOG.md](CHANGELOG.md).
> **🔗 Related** — [HANDOFF.md](HANDOFF.md) · [INBOX.md](INBOX.md) · [INDEX.md](INDEX.md) · [TRIGGERS.md](TRIGGERS.md)
> **📌 Source of truth** — **none. This is a VIEW.** Every row summarises a fact that lives somewhere else, and on any disagreement **the owning file wins.**
> **🗓️ Last reviewed** — 2026-08-08

**Refreshed:** `2026-08-10` · **by:** `W-2 (repository agent)`

## The read — five lines, no scrolling

| | | Where it lives |
|---|---|---|
| **Current focus** | ⚠️ *Drafted, awaiting the founder* — does the trust ladder actually work? **The research now suggests a sharper version: does closeness, rather than verification, move people to share?** | [priorities.md](0-control-tower/registers/priorities.md) |
| **Blocked on** | 🛑 **No locality exists**, and no platform administrator exists to create one. Nothing past the second screen has ever been exercised | [verification_status.md](2-product/delivery/verification_status.md) |
| **Waiting on the founder** | **14 items** — 2 blocking the product, 3 strategic forks still open (the connector's incentive · months 1–12 funding · the locality cost model), the rest facts only he holds | [INBOX.md](INBOX.md) |
| **Next dated duty** | **2026-08-10 — Draftbit Pro expires (TOMORROW)** | [filings_calendar.md](8-obligations/registers/filings_calendar.md) |
| **Money position** | ⚠️ *Not recorded.* No subscription figure supplied and none estimated. **Revenue side now modelled** at ₹150k–300k per mature locality/yr; **cost side not modelled at all** | [unit_economics.md](2-product/registers/unit_economics.md) |

## ⚠️ The two things a returning session most needs to know

**1. The mechanism changed on 2026-08-09.** Verification injects *identity*; the evidence
(`CI-2`) says what moves sharing is **closeness**. The product must show proximity, tenure,
commonality and familiarity — **every field already exists in the backend and none is displayed.**
This is the highest-leverage change available and it is presentation-only.

**2. `P11`, the connector paradox, is new and is the hardest problem here.** The person holding the
local knowledge has the least need for the product; the person who needs it has nothing to give.
It appears in no founding document, and the obvious fix — paying connectors — would destroy the moat.

## In flight

**Status:** 🔲 open · 🔄 in progress · ⏸ waiting on someone · 🛑 blocked
**Priority:** Critical · Important · Later

| Item | Department | Status | Priority | Next action | Owner | Where it lives |
|---|---|---|---|---|---|---|
| **Create localities so signup can complete** | 2-product | 🛑 blocked | **Critical** | Add 2–3 rows to the `locality` table in the Xano dashboard. Needs the founder — it writes to live data, and there is no platform-admin account yet | founder | [INBOX.md](INBOX.md) |
| **The field afternoon** — count home earners, ask 5 connectors, ask 10 tradespeople in the candidate locality | 1-insights | 🛑 blocked | **Critical** | First step of `DEC-7` (the Meena-first decision), and the first real user contact of the venture. ⚠️ Blocked on **naming the pilot locality** — open since the founding interview | founder | `DEC-7` |
| Refine the front end in Draftbit | 2-product | 🔄 in progress | **Critical** | Founder's own work, inside Draftbit. The paid window closes on the 10th | founder | [PRODUCT.md](2-product/PRODUCT.md) |
| Decide what happens to Draftbit after the 10th | 6-money | ⏸ waiting | **Critical** | Choose the replacement tier. The exported code is a complete standalone project, so this is not a lock-in | founder | [subscriptions.md](6-money/registers/subscriptions.md) |
| Choose an SMS provider | 2-product | 🔲 open | Important | A spending decision. Nothing real can launch without it | founder | [stack.md](2-product/registers/stack.md) |
| Name a grievance officer | 8-obligations | 🔲 open | Important | Legally required. The 24-hour and 15-day clocks are already implemented and running against nobody | founder | [filings_calendar.md](8-obligations/registers/filings_calendar.md) |
| Split the shared Xano cost across four ventures | 6-money | ⏸ waiting | Important | Founder chooses the basis. An agent may not — and an equal split is not a default | founder | [subscriptions.md](6-money/registers/subscriptions.md) |
| Mirror the front end into this repo | 2-product | ⏸ waiting | Later | Needs a Draftbit GitHub repository, which does not exist yet | founder | `DEC-4` |
| Convert the research into insight records | 1-insights | ⏸ waiting | Later | Blocked on one question: were the ten design directives findings, or bets? | founder | [INBOX.md](INBOX.md) |
| Review the 47 logged assumptions | 5-backbone | ⏸ waiting | Later | Parked until after the front end. Every verdict column is still empty | founder | [assumptions.md](5-backbone/assumptions.md) |

**"In flight" is broader than "the focus."** There is exactly one strategic focus at a time; several
things are always *moving*.

## Dated duties inside the next window

The only part of this board that fails **silently**.

| Duty | Due | Prepare by | Status | Where it lives |
|---|---|---|---|---|
| Draftbit Pro expires | **2026-08-10** | now | 🔲 not started | [filings_calendar.md](8-obligations/registers/filings_calendar.md) |
| Name a grievance officer | before the first real user | now | 🔲 not started | [filings_calendar.md](8-obligations/registers/filings_calendar.md) |
| Establish which legal entity operates Viciniti | before the first real user | now | 🔲 not started | [filings_calendar.md](8-obligations/registers/filings_calendar.md) |
| Get the consent notice reviewed by someone qualified | before the first real user | — | 🛑 needs professional advice | [OBLIGATIONS.md](8-obligations/OBLIGATIONS.md) |

**No recurring statutory duty can be dated at all**, because the legal entity is not recorded. That
is a gap, not an absence of duties.

## Recently done

| Done | What | Department | Where it landed |
|---|---|---|---|
| 2026-08-10 | **`DEC-7` — the cold-start strategy chosen**: Meena-first; tradespeople sold to only at ~40% density | 5-backbone | [DECISION-LOG.md](5-backbone/DECISION-LOG.md) |
| 2026-08-10 | **The Google Sheets mirror built** — 114 spreadsheets, one per file; record files render as real tables (59 IDs, 134 linked cells); two template faults found and raised upstream; template v3.1 absorbed | all | [CHANGELOG.md](CHANGELOG.md) |
| 2026-08-09 | **The locality simulation** — the venture reasoned out from scratch. Produced 4 segments, 5 problem hypotheses, the value-engine/frequency-engine framing, the per-locality economics, and **P11** | 1-insights, 2-product | [locality_simulation.md](2-product/discovery/locality_simulation.md) |
| 2026-08-09 | **Desk research pass RR-2** — 22 findings. Three change the product; two are the strongest contradictions on record | 1-insights | [INSIGHTS.md](1-insights/INSIGHTS.md) |
| 2026-08-09 | **Belief review with the founder** — P2 rewritten as a test, P8 retired into it, **P10 stated and then corrected into a 0–10 dial**, evidence attached to all | 0-control-tower | [BELIEFS.md](0-control-tower/BELIEFS.md) |
| 2026-08-09 | **`BUG-1` confirmed by reading the code** — a paying provider receives nothing | 2-product | [bugs_and_tech_debt.md](2-product/delivery/bugs_and_tech_debt.md) |
| 2026-08-08 | **Adopted the Business OS template v3.0 in place.** Backend moved and proven inert by identical dry-runs; the founding brief split into charter, beliefs and features; six decisions recorded; four findings raised upstream | all | [CHANGELOG.md](CHANGELOG.md) |
| 2026-08-08 | First front end generated in Draftbit from a complete API contract | 2-product | [releases.md](2-product/logs/releases.md) |
| 2026-08-08 | Verified the backend is live and healthy — and **found it has no localities** | 2-product | [verification_status.md](2-product/delivery/verification_status.md) |
| 2026-07-14 | v1 backend built, deployed to workspace 26, 3 of 3 test suites passing | 2-product | [releases.md](2-product/logs/releases.md) |
