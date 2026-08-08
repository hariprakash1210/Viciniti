# Playbook — merging repeat findings instead of multiplying them

> **📄 Purpose** — Keep the insight list meaningful as evidence accumulates.
> **✅ What goes here** — the rule for when a new finding becomes a new `CI-##` versus strengthening an existing one; how tallies are recorded.
> **🚫 What does NOT go here** — the insights themselves → [../INSIGHTS.md](../INSIGHTS.md).
> **🔗 Related** — [../INSIGHTS.md](../INSIGHTS.md) · [question_scripts.md](question_scripts.md)
> **📌 Source of truth** — canonical for insight hygiene.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## The rule

The tenth person saying the same thing is **not** `CI-40`. It is `CI-3` with its tally moved
from 9 to 10, and its evidence strength possibly raised.

**Create a new insight when** the finding names a *different* behaviour, a different cause, or a
different segment — or when it **contradicts** an existing one. Contradictions always get their own
row; never quietly fold a hostile finding into a supportive one.

**Strengthen an existing insight when** the finding says the same thing in different words. Add to
its count, append the new source, and update its evidence-strength label if the new evidence sits
higher on the ladder (for example: several people *said* it, and now one has *done* it).

**Never overwrite.** Corrections are new versions with a reason, keeping the earlier wording visible.
An insight that quietly changed shape hides the fact that we learned something.

## Merge log

| Date | New finding | Merged into | Or new insight because… |
|---|---|---|---|
| _(none yet)_ | | | |
