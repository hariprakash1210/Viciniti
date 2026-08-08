# Playbook — a filing run

> **📄 Purpose** — How a dated duty gets from "due soon" to "acknowledged", without the founder having to hold any of it in their head.
> **✅ What goes here** — the steps, the human gates, and the return-from-a-gap version.
> **🚫 What does NOT go here** — the duties themselves → [../registers/filings_calendar.md](../registers/filings_calendar.md); the numbers being filed → `../../6-money/`.
> **🔗 Related** — [../registers/filings_calendar.md](../registers/filings_calendar.md) · [../../6-money/playbooks/monthly_close.md](../../6-money/playbooks/monthly_close.md) · [../../TRIGGERS.md](../../TRIGGERS.md)
> **📌 Source of truth** — canonical for how a filing is run.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## The shape of it

An agent does everything except the two acts that must be human: **deciding** and **submitting**.

| Step | Who | What happens |
|---|---|---|
| 1 · Notice | agent | The calendar sweep finds a row whose **prepare-by** date has arrived — not its due date. The gap between the two is deliberate: it is the room to discover a problem. |
| 2 · Assemble | agent | Pull the period's figures from `../../6-money/`. The close must have run first — filing from an unreconciled ledger files the wrong number. |
| 3 · Check | agent | Does the total match the books? Is anything still `unconfirmed`? Is any figure a guess? **Anything uncertain stops here and becomes a question, not an assumption.** |
| 4 · Draft | agent | Prepare the return or submission in full and show it to the founder with the figures traced back to their source rows. |
| 5 · Decide | **founder** | Approve, correct, or send to a professional. Human gate. |
| 6 · Submit | **founder** | Outward contact with an authority — guardrail 2. Agents never submit, at any autonomy level. |
| 7 · Record | agent | Reference number and acknowledgement into the *Done* table. **Set the next due date in the same breath** — a recurring row with no next date is a missed filing waiting to happen. |
| 8 · Pay | **founder** | Any amount payable is a normal approval-gated outflow, and gets its ledger row like any other. |

## Step 3 in more detail, because it is where the value is

The agent's real job here is not arithmetic — it is **catching the things that are quietly wrong**:

- a figure that does not reconcile to the bank statement,
- a claim resting on an invoice that has no `doc_link`,
- a tax treatment marked `unconfirmed` being carried into a filing as though it were settled,
- a period boundary problem — an amount landing in the wrong period because `date` and `doc_date` differ,
- a shared cost claimed in full by one venture.

Every one of these is cheap to fix before submission and expensive afterwards.

## Coming back after a gap

If sessions stopped for a while — which is expected and normal here — the first pass through this
department is not "what is due next". It is:

1. **What was missed?** Every recurring row whose next-due date has passed with no *Done* entry.
2. **Mark each honestly as `⚠️ overdue`.** Do not quietly re-date it forward; that erases the fact
   that it was missed, which is exactly the fact the founder needs.
3. **Order by consequence, not by date.** Something with a per-day penalty outranks something older
   with none.
4. **Escalate the lot to [../../INBOX.md](../../INBOX.md) in one item**, with the likely exposure
   stated plainly, rather than as a trickle of separate reminders.
5. **Then** deal with what is upcoming.

## The rule that overrides everything else here

**Never guess.** If the correct treatment is unclear, the answer is a question to the founder and,
where it matters, to a qualified professional — not the agent's best reconstruction. A filing made
confidently on a fabricated position is the worst outcome available in this department, and it is
worse than being late.
