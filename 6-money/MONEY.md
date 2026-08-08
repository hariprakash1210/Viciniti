# MONEY — the financial position

> **📄 Purpose** — What this venture earns, what it spends, and whether those two facts point in a survivable direction.
> **✅ What goes here** — the current position, the period summary, committed future outflows, and the honest read on where the money problem (if any) actually sits.
> **🚫 What does NOT go here** — the transaction rows → [logs/ledger.md](logs/ledger.md) (contract) and the Money spreadsheet (rows); recurring tool costs → [registers/subscriptions.md](registers/subscriptions.md); per-unit margin → `../2-product/registers/unit_economics.md`; the founder's glance-view of runway → `../0-control-tower/registers/money.md`.
> **🔗 Related** — [registers/subscriptions.md](registers/subscriptions.md) · [registers/accounts.md](registers/accounts.md) · [logs/ledger.md](logs/ledger.md) · [playbooks/monthly_close.md](playbooks/monthly_close.md) · [../8-obligations/registers/filings_calendar.md](../8-obligations/registers/filings_calendar.md) · [../2-product/registers/unit_economics.md](../2-product/registers/unit_economics.md)
> **📌 Source of truth** — canonical for the venture's financial position. The **bank statement wins** on any disagreement about what actually moved.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## Three money files, three different questions

The most common failure in a small venture's books is the same number living in three places and
drifting apart. These three files never overlap:

| File | Answers | Read by |
|---|---|---|
| `0-control-tower/registers/money.md` | **"Can we survive the next N weeks, and what am I allowed to spend?"** — runway, burn, live approvals | the founder, at a glance, in the middle of a decision |
| **this file** | **"What did we actually earn and spend, and is that sustainable?"** — the books and their honest reading | the founder at close; any agent asked a financial question |
| `2-product/registers/unit_economics.md` | **"Does one unit of this make money?"** — cost vs price of a single delivery/seat/order | product and pricing decisions |

A venture can pass any one of these and fail the other two. They are checked separately, and
[playbooks/monthly_close.md](playbooks/monthly_close.md) is where they are reconciled against each other.

## Current position

| | Amount | As at | Source |
|---|---|---|---|
| Cash available to this venture | — | <YYYY-MM-DD> | bank statement |
| Committed but not yet paid | — | | [registers/subscriptions.md](registers/subscriptions.md) + open approvals |
| Received but not yet earned (prepayments) | — | | ledger |
| **Free to deploy** | — | | |

## Period summary

| Period | Money in | Money out | Net | Notes |
|---|---|---|---|---|
| _(none yet)_ | | | | |

Categories used in the ledger, so the summary can be cut consistently:
`revenue` · `cost of delivery` · `tools & subscriptions` · `people` · `marketing` · `statutory` · `equipment` · `other`.

## Committed outflows — what is already owed

Anything that will leave the account without a further decision. **This is the number that surprises
people**, because subscriptions renew whether or not anyone opened the laptop.

| What | Amount | Recurs | Next out | Cancellable by | Register |
|---|---|---|---|---|---|
| _(none yet)_ | | | | | |

## The honest read

> Replace this with the one thing a reader most needs to know about this venture's money, stated
> plainly — including when the answer is uncomfortable. Cheerful summaries of losing positions are
> the single most expensive habit in a small business.

Questions this section must answer if any of them are live:

- Is the venture profitable **after the founder's own time is priced**? If not, say so in numbers.
- Which single cost line, if it disappeared, would change the answer?
- Is any revenue counted here not yet actually received?
- Is any cost here shared with another venture, and is this venture carrying more than its share?

## Where a money problem is usually created

Rarely in this file. Almost always upstream, in a choice made quickly and never written down —
a price anchored to competitors instead of costed from delivery, a plan upgraded "for now", a
tool bought before the workflow that uses it was tested. When this file shows a problem, the
next question is always **which earlier decision produced it**, and the answer belongs in
`2-product/discovery/` or `5-backbone/DECISION-LOG.md`, not here.
