# Filings calendar — every duty with a date on it

> **📄 Purpose** — The single place where every dated obligation lives, whatever kind it is. If something has a deadline, it has a row here.
> **✅ What goes here** — one row per recurring or one-off dated duty: what, to whom, due when, who prepares it, who submits it, current state.
> **🚫 What does NOT go here** — whether an obligation applies at all → [../OBLIGATIONS.md](../OBLIGATIONS.md); the money being filed about → `../../6-money/`; portal credentials (**never**, guardrail 3).
> **🔗 Related** — [../OBLIGATIONS.md](../OBLIGATIONS.md) · [registrations.md](registrations.md) · [contracts_and_cover.md](contracts_and_cover.md) · [../playbooks/filing_run.md](../playbooks/filing_run.md) · [../../TRIGGERS.md](../../TRIGGERS.md) · [../../6-money/playbooks/monthly_close.md](../../6-money/playbooks/monthly_close.md)
> **📌 Source of truth** — canonical for what is due when. **The authority's own portal wins** on the actual due date.
> **🗓️ Last reviewed** — 2026-08-08

## ⏰ This file is the venture's only true calendar

Everywhere else in this system, work is triggered by **events, thresholds and decay** — never by a
schedule ([TRIGGERS.md](../../TRIGGERS.md)).

**This register is the exemption.** A statutory deadline does not care that it was a quiet
fortnight. So:

- Every returning agent reads this file **before anything else in this department**.
- Every row carries a **prepare-by** date as well as a due date.
- A row with no next date is broken. Fix the date, do not delete the row.

## ⚠️ This calendar is nearly empty, and that is a finding

**No recurring statutory duty can be dated yet, because the legal entity behind Viciniti is not
recorded anywhere** (gap G-2 in [../OBLIGATIONS.md](../OBLIGATIONS.md)). Without knowing what entity
operates the product, in which state, on what financial year, nobody can say what is due or when.

**This is the single cheapest thing on the whole checklist to fix now and the most expensive to fix
after a missed deadline.** → [../../INBOX.md](../../INBOX.md)

## Recurring duties

| # | What | Owed to | Frequency | Prepare by | Due | Prepared by | Submitted by | Last done | Next due | State |
|---|---|---|---|---|---|---|---|---|---|---|
| _(none datable yet — see the note above)_ | | | | | | agent (draft) | founder | | | `blocked — needs the entity` |

**Submitted by is always a human.** Agents prepare, check, remind and flag. Submitting is an
outward act to an authority — guardrail 2, with no exceptions and no autonomy level that covers it.

## One-off dated items

Registrations in progress, renewals, expiries, notice periods, thresholds with a date attached.

| # | What | Owed to / with | Due | Consequence of missing it | Owner | State |
|---|---|---|---|---|---|---|
| F-1 | **Draftbit Pro expires** | Draftbit | **2026-08-10** | Front-end authoring changes or stops. Not statutory, but it is a real dated commitment and the return-from-gap sweep should see it | founder | `not started` |
| F-2 | **Name a grievance officer** | required by the IT Rules 2021 | before the first real user | The product cannot lawfully launch. Its 24-hour and 15-day clocks are already implemented and running against nobody | founder | `not started` — 🛑 blocks launch |
| F-3 | **Get the consent notice reviewed** by someone qualified | — | before the first real user | Version `v1-2026-07` is live and was drafted by an agent from desk research | founder | `blocked — needs professional advice` |
| F-4 | **Establish which legal entity operates Viciniti** | — | before the first real user | Everything in the recurring table above is undatable until this exists | founder | `not started` |

## Duties the product carries that have clocks but no calendar row

These do not belong in the tables above — they are **per-incident** deadlines, not periodic ones —
but they are recorded here because an agent looking for "what has a deadline" must find them.

| What | Clock | Where it runs | State |
|---|---|---|---|
| Acknowledge a grievance | **24 hours** from receipt | Implemented in the backend, which stamps the deadline on every grievance | ✅ machinery live, ⚠️ **nobody is named to act on it** (F-2) |
| Resolve a grievance | **15 days** from receipt | Same | ✅ machinery live, ⚠️ same gap |
| Notify a personal-data breach | ⚠️ `unconfirmed` | A register table exists in the backend with no interface onto it | `blocked — needs professional advice` |
| Process an account-deletion request | **30 days** grace, then anonymise | Implemented and covered by a passing test | ✅ automated |

## Done — the audit trail

Never deleted. This table answers "did we actually file that, and when" without anyone having to
log into a portal.

| # | What | Period | Filed on | Reference / acknowledgement | Amount | Filed by |
|---|---|---|---|---|---|---|
| _(none yet)_ | | | | | | |

## States used above

`not started` · `in preparation` · `ready for founder` · `submitted` · `acknowledged` ·
`⚠️ overdue` · `blocked — needs professional advice`
