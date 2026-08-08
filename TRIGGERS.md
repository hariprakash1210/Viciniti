# TRIGGERS — when the system wakes up

> **📄 Purpose** — When agents act, queue, or interrupt. Driven by **what happened** and **what has expired** — never by a weekday.
> **✅ What goes here** — the trigger kinds, the three interrupt levels, session bookends, the return-from-gap sweep, re-ranking, anti-thrash rules.
> **🚫 What does NOT go here** — the guardrails → [CLAUDE.md](CLAUDE.md); the review checklist itself → [0-control-tower/playbooks/system_review.md](0-control-tower/playbooks/system_review.md).
> **📌 Source of truth** — canonical for cadence. **Any file specifying a routine rhythm in weekdays or calendar intervals is wrong and must be corrected against this file.**
> **🗓️ Last reviewed** — <YYYY-MM-DD>

This system is **not calendar-driven**. The founder may work twenty times in a day, then not for
two weeks. A fixed weekly job would fire uselessly through the quiet fortnight and far too rarely
through the busy day. Cadence is measured in **work and in expiry**, never in weekdays.

## The three kinds of trigger

| Kind | Fires when | Example | What it covers |
|---|---|---|---|
| **Event** | something happens | an experiment concludes; a belief is contradicted; a release ships | busy periods — fires as often as work occurs |
| **Threshold** | enough has accumulated | N new log rows; N new insights; a spend total crossed | volume, regardless of elapsed time |
| **Decay** | a written expiry has passed — **checked on return, not on a schedule** | a research recheck date; a reversal condition; a belief untested since its last change | quiet periods, when nothing on our side fires |

**The heartbeat is the session, not the week.** Twenty sessions in a day means twenty checks; a
fortnight of silence means none — and then exactly one catch-up sweep when you return.

## Decay is written at creation, never chased later

Every conclusion carries its own expiry conditions **on the day it is made**, while the reasoning is
fresh: research runs carry a *recheck-after* date and *reopen triggers*; decisions carry *reversal
conditions*; beliefs carry an evidence-strength label that ages. Nothing needs a recurring job to
watch them — the return sweep reads them all at once.

## Level 1 — Auto-log (proceed, no interruption)
Routine activity (a source saved, metrics refreshed, a draft written, research summarised). Append a
line to that workspace's `LOG.md` and continue.

## Level 2 — Queue for review (waits in INBOX.md)
Needs founder approval but nothing is urgent. Append an entry to root `INBOX.md` and move on.
Queue-level events: a new insight proposed; a spec drafted; supporting evidence for a belief; a
campaign/message drafted; an experiment concluded with a routine result; any proposed change to a
truth file. `INBOX.md` is the single place the founder returns to. Nothing is lost; nothing nags.

## Level 3 — Interrupt now (stop work and ask). Only these:
1. Any **guardrail** event (spending, outside contact, publishing, or an autonomy-level raise).
2. A **belief the current focus depends on is contradicted** — the most important trigger; building on a cracked foundation is the most expensive failure.
3. **Two workspaces propose conflicting directions.**
4. An agent is about to **act on weak evidence** (`founder intuition` / `desk research` used to justify building or spending).
5. An agent **cannot proceed without inventing an assumption.**

Outside these five, agents must not interrupt.

## Session bookends

- **On opening:** read [CURRENT_STATUS.md](CURRENT_STATUS.md) **first** — it is the one-screen brief, and it is usually the only file needed to answer "where are we?". Then: what changed since last session, what waits in `INBOX.md`, the current focus, any Level-3 item raised while away. If nothing changed, say so in one line. **Check the board's refresh stamp** — if it is older than the last `LOG.md` entry anywhere, the board is stale and should be rebuilt before it is trusted.
- **On finishing:** run [0-control-tower/playbooks/system_review.md](0-control-tower/playbooks/system_review.md), log what changed, confirm or update the focus, run **`python tools/integrity_check.py`** (it must pass), and **refresh [CURRENT_STATUS.md](CURRENT_STATUS.md) with a new date stamp** — moving finished rows into "Recently done" rather than leaving them in flight.

## Returning after a gap — the catch-up sweep

Run **once** on the first session back after a stretch of no work. Not once per week missed — once.

1. **What came due?** — **do this one first.** Every dated row in
   [8-obligations/registers/filings_calendar.md](8-obligations/registers/filings_calendar.md) and
   every renewal in [6-money/registers/subscriptions.md](6-money/registers/subscriptions.md).
   This is first because it is the only step where the gap itself caused the damage: a missed filing
   or a trial that converted cost real money while nobody was looking, and no amount of good thinking
   later undoes it. Mark what was missed **honestly as `⚠️ overdue`** — never quietly re-date it forward.
2. **What expired?** Research runs past their recheck date; decisions whose reversal conditions may have fired; beliefs untested since they last changed.
3. **What moved outside?** Check the world-event triggers on the listening posts — a competitor launch, a platform rule change, a market shift. These fire without us doing anything, which is exactly why the gap is when they get missed.
4. **What accumulated?** Operational log rows nobody has read yet.
5. **Report it as one list**, then let the founder choose what to act on. Do not silently start work.
6. **Rebuild [CURRENT_STATUS.md](CURRENT_STATUS.md) from what you found.** The return sweep is exactly when the board is most out of date, and a stale board read as current is how a gap's damage gets missed twice.

## Genuine calendar items are different — and they live in the function tier

Legal filings, tax returns, subscription renewals, licence expiries, contract notice periods and
payment due dates are **deadlines with real-world consequences**, not maintenance rhythms. A
statutory deadline does not care that it was a quiet fortnight.

This is the **only** legitimate use of calendar dates in the system, and it maps exactly onto the
function tier ([DEPARTMENTS.md](DEPARTMENTS.md)):

| Kind of date | Lives in |
|---|---|
| Filings, returns, licence and registration expiries | [8-obligations/registers/filings_calendar.md](8-obligations/registers/filings_calendar.md) |
| Contract end dates and notice deadlines | [8-obligations/registers/contracts_and_cover.md](8-obligations/registers/contracts_and_cover.md) → mirrored into the calendar |
| Subscription renewals and trial conversion dates | [6-money/registers/subscriptions.md](6-money/registers/subscriptions.md) |
| The close that feeds the filings | [6-money/playbooks/monthly_close.md](6-money/playbooks/monthly_close.md) |

**Engines still never run on a calendar.** If a file in `0-control-tower/` … `5-backbone/` specifies
a weekly or monthly rhythm, that file is wrong and gets corrected against this one. The exemption is
for duties owed to the outside world, not for reviews we owe ourselves.

## Re-ranking beliefs (event-driven)
Re-rank when: a belief's status changes; an experiment concludes; a new belief outranks the current
focus in risk; or the current focus is completed. Twice in a day or once in two months are both correct.

## Anti-thrash rules (mandatory)
1. **New evidence reopens a decision; new reasoning does not.**
2. A belief's status changes **only when evidence strength increases** (a `user did` finding is not overturned by opinion or desk research).
3. **One primary focus at a time.** New opportunities are added to `BELIEFS.md` as unverified; they do not displace the focus unless the founder decides so in `DECISION-LOG.md`.
4. **Inconclusive is a valid result.** Say a sample is too small rather than manufacture a conclusion.
