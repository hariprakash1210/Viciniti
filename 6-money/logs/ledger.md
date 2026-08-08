# Ledger — the contract for every money row

> **📄 Purpose** — Define what is captured for every payment that moves, so the rows are consistent enough to add up. **The rows themselves live in the Money spreadsheet, not here.**
> **✅ What goes here** — the column contract, the capture rules, who writes rows and when, and the retention rule.
> **🚫 What does NOT go here** — the rows (Sheets) · the summarised position → [../MONEY.md](../MONEY.md) · recurring charges → [../registers/subscriptions.md](../registers/subscriptions.md).
> **🔗 Related** — [../MONEY.md](../MONEY.md) · [../playbooks/monthly_close.md](../playbooks/monthly_close.md) · [../../SHEETS.md](../../SHEETS.md) · [../../8-obligations/registers/filings_calendar.md](../../8-obligations/registers/filings_calendar.md)
> **📌 Source of truth** — canonical for the *shape* of ledger data. The **bank statement** is truth for whether a row is real.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## Why a contract and not just a spreadsheet

A ledger whose columns drift cannot be summed. Six months of rows where "date" sometimes means the
invoice date and sometimes the date the money left will not reconcile against a bank statement, and
the effort to repair it is larger than the effort to have been consistent. This file fixes the
meaning of each column **once**.

## The columns

| Column | Meaning | Rule |
|---|---|---|
| `txn_id` | unique row reference | never reused, never renumbered |
| `date` | **the date the money actually moved**, not the invoice date | if they differ, invoice date goes in `doc_date` |
| `direction` | `in` / `out` | — |
| `amount` | gross amount including tax | tax is broken out separately, never netted off here |
| `currency` | as charged | foreign charges keep their original currency; the converted amount goes in `amount_home` |
| `amount_home` | amount in home currency as it hit the account | taken from the statement, not calculated from a rate |
| `category` | one of the fixed set below | never invent a category mid-stream — add it here first |
| `counterparty` | who paid or was paid | consistent spelling; the same vendor must not appear three ways |
| `description` | what it was for, in plain words | a reader in a year must understand it without asking |
| `account` | which rail it moved through | matches a row in [../registers/accounts.md](../registers/accounts.md) |
| `doc_date` | invoice/receipt date if different from `date` | |
| `doc_ref` | invoice or receipt number | |
| `doc_link` | where the receipt file is | **captured at the time of the expense** — see the capture rule |
| `tax_amount` | tax charged on this transaction | |
| `tax_claimable` | `yes` / `no` / `unconfirmed` | default to `unconfirmed`; never guess a tax position |
| `venture_share` | `100%` or the split applied | for costs shared with another venture |
| `approval_ref` | which approval permitted this outflow | every `out` row needs one — no approval, no payment |
| `linked_to` | related record (`FEAT-##`, `CAM-##`, `DEC-##`…) | optional but valuable — this is what makes "what did that experiment cost" answerable |

**Fixed category set:** `revenue` · `cost of delivery` · `tools & subscriptions` · `people` ·
`marketing` · `statutory` · `equipment` · `other`. Extending the set is an edit to this file first.

## The capture rule that matters most

**Attach the receipt at the moment of the expense.** Reconstructing receipts at filing time is where
they go missing, and a claim without a document is not a claim. A row entered without `doc_link`
is incomplete and is flagged at close — not silently accepted.

## Who writes rows, and when

| Row | Written by | When |
|---|---|---|
| An outgoing payment | the agent that prepared it | immediately after the founder confirms it was sent |
| Incoming revenue | agent | when it appears on the statement, not when it was invoiced |
| A subscription charge | agent | on the renewal date from [../registers/subscriptions.md](../registers/subscriptions.md) |
| A correction | agent | **as a new reversing row**, never by editing the original (guardrail 4) |

## Retention

Rows are never deleted. Statutory record-keeping periods are longer than any tidying instinct, and a
deleted row is indistinguishable from a transaction that never happened.
