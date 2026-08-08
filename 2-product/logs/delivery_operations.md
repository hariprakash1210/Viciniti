# Operations logs — the contract for raw operating data

> **📄 Purpose** — Define the venture's operational logs: what is captured, by whom, where the rows live, and **who reads them and when**.
> **✅ What goes here** — one entry per log: its columns, who or what writes it, the spreadsheet it lives in, the review cadence, and the named reader.
> **🚫 What does NOT go here** — **the rows themselves** (they belong in the operations spreadsheet, not in markdown); what a log revealed → `../../1-insights/INSIGHTS.md`.
> **🔗 Related** — [releases.md](releases.md) · [../../SHEETS.md](../../SHEETS.md) · [../../0-control-tower/playbooks/system_review.md](../../0-control-tower/playbooks/system_review.md)
> **📌 Source of truth** — canonical for what instrumentation exists. The spreadsheet is truth for the rows.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## Why raw rows do not live in this repo

An operating log grows by dozens or hundreds of rows a week. Kept in markdown it would drown the
handful of beliefs and insights that carry the venture's thinking. So: **raw rows live in the
operations spreadsheet; this file holds the contract.** The conclusion drawn from them lives in
`INSIGHTS.md`, with a link back to the rows that produced it.

## Why instrumentation is not optional

Averages hide their own exceptions. A headline number can clear its target while concealing two
groups behaving completely differently — and the customers who quietly leave usually never complain
first. **Silent churn is invisible without a log.** The dull row-by-row record is what turns "it
worked, mostly" into "it worked for these, and failed for those, and here is why."

## Logs in use

| # | Log | Columns captured | Written by | Lives in (spreadsheet + tab) | Read on | Named reader | Feeds |
|---|---|---|---|---|---|---|---|
| _(none yet)_ | | | | | session end / N unread rows | | |

**"Read on" takes an event or a threshold, never a weekday** — `session end` · `when N unread rows
accumulate` · `on return from a gap`. A busy day produces several reads; a quiet fortnight produces
none, then one on return. See [../../TRIGGERS.md](../../TRIGGERS.md).

**A log with no named reader is storage, not instrumentation.** Raw data is not evidence until
somebody reads it and writes up what they found.
