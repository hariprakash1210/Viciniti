# 5 · Backbone — CLAUDE.md

> **📄 Purpose** — The rules for the traceability spine: how a decision earns a row, how it is watched for expiry, and how a conclusion is proved to have reached the department that owns it.
> **✅ What goes here** — `DECISION-LOG.md`, `assumptions.md`, `registers/decision_watch.md`, `registers/routing.md`, `playbooks/what_earns_a_decision.md`.
> **🚫 What does NOT go here** — the records themselves → their owning departments. This holds the **decisions** and the **links**, never a second copy of the thing decided about.
> **📌 Source of truth** — canonical for decisions and cross-record traceability.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

**Tier: engine.** But an unusual one: it produces no evidence of its own. It exists so that the
other engines' evidence can be traced end to end, and so that a decision cannot quietly outlive the
reason it was made.

**Role:** keep the chain intact — evidence → insight → problem → experiment → feature → campaign →
metric → decision — and make sure every conclusion actually reaches the department that owns it.
**Reads:** every published truth file.
**Owns / writes:** `DECISION-LOG.md` (the decisions, with why and reversal conditions), `assumptions.md` (`ASM-##` — what we are taking on trust), `registers/decision_watch.md` (whose job it is to check whether a reversal condition has fired, and when), `registers/routing.md` (proof that a conclusion was acted on), `playbooks/what_earns_a_decision.md`.

## The three failures this department exists to prevent

1. **A reversal condition nobody watches.** Writing *"we will revisit this if renewal drops below
   40%"* changes nothing unless a named person or agent checks it on a stated date. Unwatched
   reversal conditions are decoration — `registers/decision_watch.md` is what makes them real.
2. **A conclusion that goes nowhere.** `4-learning/` concludes; some other department must act. A
   weak sign-up page belongs to growth, low retention to product, the wrong audience to insights, a
   poor margin to the control tower. `registers/routing.md` records that the handoff actually
   happened — without it, "we learned that" and "we did something about it" look identical.
3. **A decision log that logs everything.** If every ordinary choice gets a row, the genuine forks
   are buried. `playbooks/what_earns_a_decision.md` is the filter: a real fork between live options,
   picked by judgement rather than a pre-agreed rule, where reversal would be expensive.

## Kept light on purpose

Plain markdown and Git first. Graduate to a small database and an immutable action log **only when
the links strain**, and only on a recorded founder decision. A heavier spine that nobody maintains
traces less than a light one that is actually kept up.

**Links live on the records themselves and point both ways** (see [../SCHEMA.md](../SCHEMA.md)).
There is deliberately no separate relationship register — a second copy of the graph only drifts
from the first.

**Never delete history** (guardrail 4). A superseded decision is marked *"Superseded by DEC-## (date)"*
in place, with the evidence that forced the change. The chain of what we used to believe is one of
the most useful things this venture will own.

**Stop and ask the founder when:** a decision is recorded or reversed; an assumption turns out to be
false and something was built on it; a reversal condition has fired; any guardrail event.
