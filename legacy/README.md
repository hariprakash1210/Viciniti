# legacy/ — superseded material, kept not deleted

> **📄 Purpose** — Where superseded documents go. Nothing here is current; nothing here is ever deleted (guardrail 4).
> **✅ What goes here** — documents whose content has been redistributed into the live structure, kept whole so the original wording and reasoning survive.
> **🚫 What does NOT go here** — anything current → its owning department; a decision → [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md).
> **🔗 Related** — [../CHANGELOG.md](../CHANGELOG.md) · [../INDEX.md](../INDEX.md)
> **📌 Source of truth** — **none.** Everything here is superseded by definition. If a file here disagrees with a live file, the live file wins.
> **🗓️ Last reviewed** — 2026-08-08

## ⚠️ NOT CURRENT — read the live files instead

| File | What it was | Where its content lives now | Superseded on |
|---|---|---|---|
| [BRD.md](BRD.md) | **The founding brief.** The single document Viciniti was built from: what was known, the build directive, the founding interview and the founder's answers, seventeen numbered requirements, and the verbatim brief he supplied | §5 verbatim brief and the interview answers → [../0-control-tower/CHARTER.md](../0-control-tower/CHARTER.md) · the hunches → [../0-control-tower/BELIEFS.md](../0-control-tower/BELIEFS.md) (P1–P9) · §3 requirements R1–R17 → [../2-product/PRODUCT.md](../2-product/PRODUCT.md) (FEAT-1…FEAT-17) · §1a the build directive → `DEC-6` in [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md) | 2026-08-08 |
| [BRIEF_business_os_adoption.md](BRIEF_business_os_adoption.md) | **The request.** Written by a Central Governance session on the founder's instruction, asking this repository's agent for a plan to adopt the Business OS — and explicitly inviting it to argue back | Superseded by the adoption itself → [../CHANGELOG.md](../CHANGELOG.md) and [../TEMPLATE.md](../TEMPLATE.md) | 2026-08-08 |
| [PLAN_business_os_adoption.md](PLAN_business_os_adoption.md) | **The answer.** The agent's plan, including its verdict that the feared risk in moving the backend folder did not exist, and the full mapping of every document to its destination | Superseded by execution → [../CHANGELOG.md](../CHANGELOG.md) · the decisions it proposed are now `DEC-1`…`DEC-5` in [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md) · the findings are `UPSTREAM` rows in [../AGENT_FEEDBACK_LOG.md](../AGENT_FEEDBACK_LOG.md) | 2026-08-08 |

## ⚠️ The founding brief contains things the founder does not recognise

Found on 2026-08-09, when he read his own founding document back for the first time since July.

**`BRD.md` §5 is not his writing.** It is *another agent's summary of him*, which he pasted in with
the words *"essentially what I communicated with it."* It is therefore already one step away from his
own words — and it has been treated as the source of truth ever since, including by the build.

Reviewing it, he did not recognise three of the seven revenue items listed there:

| Item in the brief | His response, 2026-08-09 |
|---|---|
| *"Paid provider verification"* | *"I can't recall if I said something like that"* |
| *"Business-management subscriptions"*, listed separately from provider subscriptions | *"Aren't provider subscriptions tied to giving them business tools in exchange? I can't recall"* |
| *"Paid tools for resident associations or community organisations"* | *"When did I mention about paid tools for resident association?"* |

**None of the three were ever built** — checked directly against the backend on 2026-08-09. Nothing
charges for verification; nothing exists for resident associations at all. So no work was wasted. But
they sat in the founding document looking like intentions for a month.

**Treat every line of §5 as `attributed, unconfirmed` rather than founder-stated** until he has read
it through. Where §5 and something he has said directly ever disagree, **what he said directly wins.**

## Why the original is kept whole

Guardrail 4 — never delete history. But there is a better reason than compliance.

**The redistribution is an interpretation.** Splitting one document into a charter, nine beliefs and
seventeen features means an agent decided which sentence was a vision, which was a guess, and which
was a requirement. Those calls can be wrong. Keeping the original intact means the founder — or any
later reader — can check the split against what was actually written, rather than having to trust it.

That check is genuinely outstanding: the beliefs extracted from this document are queued in
[../INBOX.md](../INBOX.md) for his confirmation.
