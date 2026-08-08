# Playbook — what earns a row in the decision log

> **📄 Purpose** — Keep the decision log meaningful by admitting only genuine forks.
> **✅ What goes here** — the test for whether something is a decision; the common false positives; how rules and decisions differ.
> **🚫 What does NOT go here** — the decisions → `../DECISION-LOG.md`.
> **🔗 Related** — [../DECISION-LOG.md](../DECISION-LOG.md) · [../registers/decision_watch.md](../registers/decision_watch.md)
> **📌 Source of truth** — canonical for decision-log hygiene.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## The test — all three must be true

1. **There were live alternatives.** Real options existed, and a different one could reasonably have been chosen.
2. **Judgement picked, not a rule.** If a pre-agreed rule produced the answer automatically, that is arithmetic, not a decision.
3. **Reversing it is expensive.** Time, money, customer goodwill, or credibility.

## Not decisions (the common false positives)

| Looks like a decision | Actually |
|---|---|
| Writing down a belief | recording |
| Running an experiment that was already queued | the process working |
| A feature launching because its pre-agreed rule fired | arithmetic |
| Choosing wording for a message | craft — belongs with the asset |
| Anything reversible in an afternoon | just work |

## Rules versus decisions

A **rule** is written before the outcome is known — *"if renewal is 60% or better, expand"* — and it
fires by itself, which is precisely what stops hope from re-interpreting the result afterwards.

A **decision** is needed where the rule runs out. The rule may say *expand*; it says nothing about
*at what size*, and that gap is where judgement enters and a row is earned.

**As the venture matures, promote recurring decisions into rules.** Every fork you find yourself
re-deciding is a rule waiting to be written — and a rule is one less thing for hope to argue with.

## Decide with the evidence you have, when waiting costs more

Certainty is rarely available. Two things make an early decision safe: **write down what would
reverse it**, and **prefer the cheaply-reversible direction** when the risks are lopsided. Scaling
back a cautious choice costs a little growth; unwinding an over-confident one can cost customers you
cannot approach twice.
