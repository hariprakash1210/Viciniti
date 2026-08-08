# 6 · Money — CLAUDE.md

> **📄 Purpose** — Keep the books: what came in, what went out, what is committed, and what is claimable back.
> **✅ What goes here** — `MONEY.md`, `registers/`, `logs/`, `playbooks/`.
> **🚫 What does NOT go here** — the solvency headline the founder reads at a glance → `0-control-tower/registers/money.md`; cost-vs-price of one unit → `2-product/registers/unit_economics.md`; a tool's config and autonomy → the engine that uses it.
> **📌 Source of truth** — canonical for every payment in and out. (Currency and financial year: [../SETTINGS.md](../SETTINGS.md).)
> **🗓️ Last reviewed** — <YYYY-MM-DD>

**Tier: function.** This department does not learn — it records. Nothing here is a hypothesis and
the evidence ladder does not apply to it: an invoice is either real or it is not.

**Role:** hold the books, so that "are we making money" has an answer that does not depend on memory.
**Reads:** `0-control-tower/registers/approvals.md`, `2-product/registers/unit_economics.md`, every engine's tool registers.
**Owns / writes:** `MONEY.md`, `registers/subscriptions.md`, `registers/accounts.md`, `logs/ledger.md`, `playbooks/monthly_close.md`.

**How it works:** every outgoing payment is traceable to an approval and an invoice; every recurring
cost has a renewal date and an owner; tax claimable is captured **at the moment of the expense**, not
reconstructed at filing time, because reconstruction is where receipts go missing.

**Stop and ask the founder when:** any spend, any new subscription, any plan upgrade, any change to a
spend cap, any payment instruction — all of it is guardrail 1, without exception and without
"it's only small".

**Never in this folder:** card numbers, CVVs, banking passwords, payment PINs, API keys, or any other
credential (guardrail 3). Record *where* a credential lives and who holds it — never its value.
A masked last-four for identifying which card an expense hit is fine; the full number is not.
