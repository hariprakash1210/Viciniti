# Playbook — changing the Business OS itself, and getting the change to every venture

> **📄 Purpose** — The procedure for improving the shared template (the class) and propagating that improvement into every venture built from it (the instances), in both directions.
> **✅ What goes here** — the upstream route, the downstream route, what makes a change propagatable, and the migration discipline.
> **🚫 What does NOT go here** — this venture's template version and absorption record → [../TEMPLATE.md](../TEMPLATE.md); adding a department *inside* a venture → [../DEPARTMENTS.md](../DEPARTMENTS.md); starting a venture → [venture_setup.md](venture_setup.md).
> **🔗 Related** — [../TEMPLATE.md](../TEMPLATE.md) · [../DEPARTMENTS.md](../DEPARTMENTS.md) · [../AGENT_FEEDBACK_LOG.md](../AGENT_FEEDBACK_LOG.md) · [../CHANGELOG.md](../CHANGELOG.md)
> **📌 Source of truth** — canonical for how the class changes and how instances follow.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## Two directions, and they are not symmetrical

**Upstream** — a venture discovers that the structure is wrong. Cheap, frequent, and the main source
of real improvements: the friction is only visible to someone doing actual work.

**Downstream** — the template changes and every venture must catch up. Rarer, more expensive, and
the direction that gets skipped. **A template improvement that never reaches the ventures is not an
improvement; it is a divergence.**

---

## Upstream — a venture raises a structural problem

Trigger: you are working in a venture and the *structure itself* is the obstacle. A fact with no
home. A rule that cannot be followed as written. Two files that disagree. A register doing a job it
was not shaped for. A step in a playbook that does not survive contact with real work.

1. **Check it is structural, not local.** Ask: *would the next venture hit this too?* If yes, it
   belongs to the class. If it is genuinely about this business only, it is not an upstream item —
   handle it here and log it normally.
2. **Log an `UPSTREAM` row** in [../AGENT_FEEDBACK_LOG.md](../AGENT_FEEDBACK_LOG.md): what you were
   trying to do, what the structure did instead, and what shape would have worked. **Describe the
   problem before proposing the fix** — a well-described problem often has a better answer than the
   first one that comes to mind.
3. **Do not fix it locally.** This is the rule that keeps instances comparable. A quiet local repair
   is how two ventures stop having the same shape, and nobody notices until an agent trained on one
   gets lost in the other. Work around it for now and say you did.
4. **Tell the founder.** Structure is a human gate. Nothing moves without it.
5. **If accepted**, the change is made in the **template repository**, not here — then it comes back
   to this venture through the downstream route below, like every other venture.

**Two `UPSTREAM` rows on the same theme is a strong signal.** One agent hitting something may have
misread the map; two hitting the same thing means the map is wrong.

---

## Downstream — a template change reaches the ventures

### In the template repository

1. **Make the change**, with the founder's approval.
2. **Write the `CHANGELOG.md` entry** with **three required lines**:
   - **`Propagate:`** `yes` or `no`.
   - **`Affects:`** which files or folders a venture must touch.
   - **`Migration:`** what an existing venture actually has to *do* — in steps, not in description.
     If a change needs no action beyond copying a file, say that; if it needs content moved, say
     where from and where to.

   **⚠️ A migration that says "merge, don't replace" MUST name the specific lines that change.**
   Naming only the file is not enough. "Merge `INDEX.md`" tells whoever applies it to add what they
   notice — and afterwards, a fully merged file and a half-merged one look identical. This is not
   hypothetical: it is exactly how one venture kept three stale lines in `INDEX.md` and an entire
   outdated birth checklist through **two migrations that both reported success**. Write *"replace
   the four-drawers paragraph"*, not *"merge the file"*.
3. **Bump the version.** Structure added or removed, or a rule changed → minor bump (`v2.0` → `v2.1`).
   A reshaping that existing ventures cannot absorb mechanically → major bump (`v2.x` → `v3.0`), and
   the migration note carries the weight.

### What is `Propagate: yes` and what is not

| Propagate | Examples |
|---|---|
| **yes** | a new department; a new register or playbook; a rule or guardrail changed; a file renamed or moved; a routing table corrected; a contradiction resolved |
| **no** | fixing a typo; the template's own build history; anything under `legacy/`; wording that changes no instruction |

**When unsure, mark it `yes`.** A venture absorbing a change it did not strictly need costs a minute.
A venture missing one it did need is invisible until it matters.

### In each venture

4. **Read the template's `CHANGELOG.md` from this venture's born-from version forward** (it is in
   [../TEMPLATE.md](../TEMPLATE.md)) and collect every entry marked `Propagate: yes`.
5. **Apply each migration**, oldest first. Order matters — a later change often assumes an earlier
   one has landed.
6. **Never let a template change overwrite venture content.** The template supplies *shape*; the
   venture owns its *facts*. A new register arrives empty. A corrected rulebook keeps any venture-
   specific lines that were deliberately added. **If a migration would delete real content, stop and
   ask the founder** — this is the one step where an automated sync could destroy work.
7. **Record it in [../TEMPLATE.md](../TEMPLATE.md)'s absorption table** — including anything declined,
   with the reason.
8. **Re-run the integrity check** (links resolve, no orphans, every file reachable from `INDEX.md`)
   and log the absorption in [../CHANGELOG.md](../CHANGELOG.md).

---

## When to run the downstream sweep

**Not on a calendar.** Two triggers, both work-driven:

- **The template changed** and the founder wants it out. Sweep every venture then.
- **A venture is being picked back up after a gap.** Check its born-from version against the
  template before doing anything else — an agent that starts work on a stale instance may be
  following instructions the class has since corrected.

**A venture that has not been checked in a long time is not necessarily behind** — but nobody knows,
which is the same problem. The absorption table's last row is the only honest answer.

---

## ⚠️ When files MOVE, tell whoever links to them

**A restructure inside this repository breaks links outside it, and nothing here can see that.**

This venture's integrity check walks *this* repository. It cannot know that a registry, a status
board or a handoff somewhere else points at a path that just changed. **Those links break silently
and stay broken until somebody happens to look.**

It has already happened once: a venture adopted this structure and moved five files. **Seven links in
the repository that tracks it sat broken for days.** They were found by luck, not by any check.

**So: any change that moves or renames a file ends with one more step — say what moved.**

| Moved | To |
|---|---|
| `OLD/path.md` | `NEW/path.md` |

Hand that table to whoever maintains links into this repository — the founder will know who. It costs
a minute at the moment the knowledge exists, and it is the only cheap time to do it: afterwards, the
information lives only in `git log`.

**This applies to the whole first adoption**, not just later changes. Adopting this structure moves
almost everything, so the list will be long and it matters most.

## The rule this playbook exists to enforce

**The Business OS is never finished.** No part of it is protected from improvement, and "that is how
the template does it" is not a reason to keep a shape that does not work. What *is* protected is the
requirement that improvements be **deliberate, approved, and propagated** — because an unrecorded
divergence is worse than the flaw it was meant to fix.
