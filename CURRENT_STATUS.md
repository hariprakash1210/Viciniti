# CURRENT STATUS — the live board

> **📄 Purpose** — One screen answering *"what is going on right now, and what has just been done?"* — the page the founder opens first and the page an agent refreshes last.
> **✅ What goes here** — one row per thing actually in flight, and a short bounded list of what was recently finished.
> **🚫 What does NOT go here** — the single strategic focus → [0-control-tower/registers/priorities.md](0-control-tower/registers/priorities.md); anything awaiting the founder's decision → [INBOX.md](INBOX.md); where the last session stopped → [HANDOFF.md](HANDOFF.md); the permanent history → [CHANGELOG.md](CHANGELOG.md).
> **🔗 Related** — [HANDOFF.md](HANDOFF.md) · [INBOX.md](INBOX.md) · [INDEX.md](INDEX.md) · [TRIGGERS.md](TRIGGERS.md)
> **📌 Source of truth** — **none. This is a VIEW.** Every row summarises a fact that lives somewhere else, and on any disagreement **the owning file wins.**
> **🗓️ Last reviewed** — 2026-08-08

**Refreshed:** `2026-08-08` · **by:** `W-2 (repository agent)`

## The read — five lines, no scrolling

| | | Where it lives |
|---|---|---|
| **Current focus** | ⚠️ *Drafted, awaiting the founder* — does the trust ladder actually work? | [priorities.md](0-control-tower/registers/priorities.md) |
| **Blocked on** | 🛑 **No locality exists.** Nobody can finish signing up, so the app cannot be tested end to end | [verification_status.md](2-product/delivery/verification_status.md) |
| **Waiting on the founder** | **11 items** — 2 blocking, 7 questions only he can answer, plus smaller ones | [INBOX.md](INBOX.md) |
| **Next dated duty** | **2026-08-10 — Draftbit Pro expires** (2 days) | [filings_calendar.md](8-obligations/registers/filings_calendar.md) |
| **Money position** | ⚠️ *Not recorded.* No figure for any subscription has been supplied, and none was estimated | [subscriptions.md](6-money/registers/subscriptions.md) |

## In flight

**Status:** 🔲 open · 🔄 in progress · ⏸ waiting on someone · 🛑 blocked
**Priority:** Critical · Important · Later

| Item | Department | Status | Priority | Next action | Owner | Where it lives |
|---|---|---|---|---|---|---|
| **Create localities so signup can complete** | 2-product | 🛑 blocked | **Critical** | Add 2–3 rows to the `locality` table in the Xano dashboard. Needs the founder — it writes to live data, and there is no platform-admin account yet | founder | [INBOX.md](INBOX.md) |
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
| 2026-08-08 | **Adopted the Business OS template v3.0 in place.** Backend moved and proven inert by identical dry-runs; the founding brief split into charter, beliefs and features; six decisions recorded; four findings raised upstream | all | [CHANGELOG.md](CHANGELOG.md) |
| 2026-08-08 | First front end generated in Draftbit from a complete API contract | 2-product | [releases.md](2-product/logs/releases.md) |
| 2026-08-08 | Verified the backend is live and healthy — and **found it has no localities** | 2-product | [verification_status.md](2-product/delivery/verification_status.md) |
| 2026-07-14 | v1 backend built, deployed to workspace 26, 3 of 3 test suites passing | 2-product | [releases.md](2-product/logs/releases.md) |
