# Playbook — the close

> **📄 Purpose** — The routine that turns a pile of transactions into a position you can trust, and catches the errors that only show up when things are compared against each other.
> **✅ What goes here** — the steps, in order, with what each one is actually looking for.
> **🚫 What does NOT go here** — the numbers → [../MONEY.md](../MONEY.md); filing the return itself → [../../8-obligations/playbooks/filing_run.md](../../8-obligations/playbooks/filing_run.md).
> **🔗 Related** — [../MONEY.md](../MONEY.md) · [../logs/ledger.md](../logs/ledger.md) · [../registers/subscriptions.md](../registers/subscriptions.md) · [../../0-control-tower/playbooks/system_review.md](../../0-control-tower/playbooks/system_review.md)
> **📌 Source of truth** — canonical for how the close is run.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## When this runs

**This is one of the genuine calendar items** that [TRIGGERS.md](../../TRIGGERS.md) exempts from the
work-driven rule. Money moves on the calendar whether or not anyone opened the laptop, and a
statutory deadline does not care that it was a quiet fortnight.

Run it **once a period, before the filing deadlines it feeds**, and **on return from any gap longer
than one period** — in which case run it once per missed period rather than lumping them together,
or the drift that caused the problem stays invisible.

## The steps

**1 · Reconcile against the statement.**
Every ledger row against the bank/gateway statement, both directions. Two failure modes, and the
second is the dangerous one: a row in the ledger that is not on the statement (probably never
actually sent), and **a line on the statement that is not in the ledger** (money left and nobody
recorded why).

**2 · Chase the missing documents.**
Every `out` row with an empty `doc_link`. List them. A claim without a receipt is not a claim, and
the receipt is easiest to find this week and hardest in nine months.

**3 · Check the subscriptions register against reality.**
Every row in [../registers/subscriptions.md](../registers/subscriptions.md): did it charge what it
said, on the date it said? Three things to catch —
- a **plan that upgraded itself** or a price that rose quietly,
- a **trial that converted** without a decision being made,
- a **cancellation that did not stop the billing** (common enough to be worth checking every time).

**4 · Check the shared-cost splits.**
Any row marked `shared` or `company`: is the split still the right one? A tool bought for one
venture and now used by two is silently distorting both sets of numbers until this is corrected.

**5 · Reconcile the three money files against each other.**
This is the step that exists only because they are separate, and it is the one that catches real errors:
- Does the cash figure in `../MONEY.md` match `0-control-tower/registers/money.md`'s runway view?
- Does every outflow trace to an approval in `0-control-tower/registers/approvals.md`?
- Does the period's delivery cost divided by units served still match the per-unit figure in
  `../../2-product/registers/unit_economics.md`? **If the real cost has drifted above the assumed
  one, the pricing decision built on it is now wrong** — and that is a finding for
  `5-backbone/`, not a rounding difference.

**6 · Compute the tax position.**
Tax collected, tax paid, tax claimable. Anything still marked `unconfirmed` gets listed for the
accountant rather than assumed either way. **Never resolve an unconfirmed tax treatment by
guessing** — an incorrect claim is worse than a missed one.

**7 · Write the honest read.**
Update the *honest read* section of [../MONEY.md](../MONEY.md). If the position worsened, say so in
the first sentence. The purpose of a close is to make bad news arrive early, while it is still cheap.

**8 · Feed the calendar.**
Anything this close surfaced with a date attached — a filing due, a renewal to decide, a contract
ending — goes into [../../8-obligations/registers/filings_calendar.md](../../8-obligations/registers/filings_calendar.md)
now, while it is in hand.

## What "done" means

The period has a row in `../MONEY.md`'s period summary, every unreconciled item is either resolved or
listed as an open item in [../../INBOX.md](../../INBOX.md), and no step above was skipped silently.
**A close that quietly omits step 1 or step 5 is not a close** — it is a summary of whatever was
convenient to add up.
