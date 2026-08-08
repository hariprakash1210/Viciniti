# Template — a new department

> **📄 Purpose** — The skeleton for a department that does not exist yet, so a new one can be stood up correctly in one session.
> **✅ What goes here** — the file list, the stub contents, and the wiring checklist.
> **🚫 What does NOT go here** — whether a new department is justified → [../DEPARTMENTS.md](../DEPARTMENTS.md); where facts go → [../INDEX.md](../INDEX.md).
> **🔗 Related** — [../DEPARTMENTS.md](../DEPARTMENTS.md) · [purpose_box.md](purpose_box.md) · [../INDEX.md](../INDEX.md) · [../SHEETS.md](../SHEETS.md)
> **📌 Source of truth** — canonical for the shape of a department.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

**Read [../DEPARTMENTS.md](../DEPARTMENTS.md) first.** A department is created only after the founder
has approved it. Do not stand one up because the structure looks incomplete without it.

## The files

```
<n>-<name>/
├── CLAUDE.md          — what this department is for, what it reads, what it owns, when to stop and ask
├── <TRUTH>.md         — the published conclusion this department is responsible for
├── LOG.md             — append-only history of changes to the truth file
├── registers/         — standing lists: what we use, hold, watch, owe
├── playbooks/         — how the recurring work here is actually done
├── logs/              — the contract for raw operational rows (rows live in Sheets) — only if it has any
└── working/           — private drafts; never read by another department
```

Create `logs/` **only if the department genuinely produces high-volume rows.** An empty drawer that
exists "for symmetry" is the kind of clutter that makes a repo harder to read, not easier.

## Which tier

State it in the department's `CLAUDE.md`, in one line, because it changes how everything inside is judged:

- **Engine** — it learns. The evidence ladder applies; conclusions need evidence; work is triggered
  by events, thresholds and decay.
- **Function** — it must not fail. The evidence ladder does not apply (an invoice is not a
  hypothesis); work is largely triggered by dates; success looks like nothing happening.

## Stub contents

Every file opens with a Purpose Box — see [purpose_box.md](purpose_box.md). Registers open with an
empty table whose **columns are already decided**; an empty table with the right columns is useful,
an empty file is not. Where a column will hold a legal, tax or financial position, include an
explicit `unconfirmed` default rather than leaving it blank.

## The wiring checklist — all four, or the department is invisible

- [ ] A row in [../DEPARTMENTS.md](../DEPARTMENTS.md) with its number, tier, what it owns, and its status.
- [ ] Rows in [../INDEX.md](../INDEX.md)'s *where-to-put-what* table — **one row per kind of thing it now owns.** This is what lets an agent route to it without reading the repo.
- [ ] A row in [../CLAUDE.md](../CLAUDE.md)'s workspaces table.
- [ ] A Drive folder and a spreadsheet, registered in [../SHEETS.md](../SHEETS.md).

Then log it as a `DEC-##` in `5-backbone/DECISION-LOG.md`, including **the condition under which
this department would be retired** — the same standard every other decision here is held to.

## The most common mistake

Creating the folder and skipping the `INDEX.md` rows. **A department nobody can route to is worse
than no department**: content lands in it once, and every future agent files the same kind of thing
somewhere else because the map never told them otherwise.
