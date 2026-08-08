# Money accounts & payment rails

> **📄 Purpose** — Where this venture's money physically sits and moves — so that "which account did that come from" always has an answer.
> **✅ What goes here** — one row per bank account, payment gateway, wallet or card used by the venture: what it is for, who operates it, and its identifying last-four or reference.
> **🚫 What does NOT go here** — **any credential, full card number, CVV, PIN, net-banking password or API key (guardrail 3, absolute)**; the transactions themselves → [../logs/ledger.md](../logs/ledger.md); recurring charges → [subscriptions.md](subscriptions.md).
> **🔗 Related** — [../MONEY.md](../MONEY.md) · [subscriptions.md](subscriptions.md) · [../../0-control-tower/registers/approvals.md](../../0-control-tower/registers/approvals.md)
> **📌 Source of truth** — canonical for which rails exist. The bank/provider wins on balances.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## ⛔ What this file must never contain

Record **where a credential lives and who holds it — never the credential itself.** That means:
no full card numbers, no CVVs, no expiry+number pairs, no payment PIN, no banking or gateway
password, no API secret key, no OTP or recovery code. A masked reference (last four digits only) purely to
identify *which* card a charge hit is acceptable and is all that is ever needed here.

If an agent is asked to record a credential, the correct response is to decline and note in
[../../INBOX.md](../../INBOX.md) that a credential needs a home outside the repository.

## Accounts

| # | Account / rail | Type | Used for | Operated by | Reference | Autonomy | Status |
|---|---|---|---|---|---|---|---|
| _(none yet)_ | | | | | | L1 | — |

**Autonomy** on a money rail is a special case: it never exceeds **L2 (draft)** for anything that
moves money. An agent may prepare a payment and show it; a human presses send. Guardrail 1 has no
L4 form.

## Who can move money

| Action | Who may do it | Gate |
|---|---|---|
| Prepare a payment / invoice | agent | none — drafting is free |
| Send a payment | founder only | explicit typed approval, per payment |
| Add a rail or account | founder only | explicit approval; log a `DEC-##` |
| Raise a spend cap | founder only | explicit approval; logged in `approvals.md` |
