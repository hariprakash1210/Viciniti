# tools/ — the mechanical checks

> **📄 Purpose** — Checks that a machine can run reliably and a person cannot: link integrity, routing coverage, department shape, and whether this venture has drifted from the template it claims to run.
> **✅ What goes here** — small, dependency-free scripts that verify the repo's own rules. Nothing that makes a judgement.
> **🚫 What does NOT go here** — anything that decides something → an agent and the founder; the rules themselves → [../CLAUDE.md](../CLAUDE.md); the map → [../INDEX.md](../INDEX.md); product code → `2-product/delivery/`.
> **🔗 Related** — [../INDEX.md](../INDEX.md) · [../SCHEMA.md](../SCHEMA.md) · [../0-control-tower/playbooks/system_review.md](../0-control-tower/playbooks/system_review.md) · [../playbooks/template_change.md](../playbooks/template_change.md)
> **📌 Source of truth** — canonical for how the repo verifies itself.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## Why a script and not a checklist

Every rule these checks enforce was already written down, and every one of them was **already being
broken** when someone went looking:

- 26 files unreachable from `INDEX.md` — in a template nobody had used yet.
- Two links pointing at files that had been renamed months earlier.
- A department missing the `working/` folder the publish rule depends on.
- A venture two template versions behind, after **two migrations that both reported success.**

None of that was carelessness. It is what happens when the only thing standing between a rule and
its violation is somebody remembering to look. **A rule with no check is a preference.**

## Running it

```
python tools/integrity_check.py
python tools/integrity_check.py --template ../business-os-template
```

Exit code is `0` when everything passes and `1` otherwise, so it can gate a commit. No installation
and no dependencies — standard library only.

| Check | Asks | Fails when |
|---|---|---|
| **LINKS** | does every relative link resolve? | a file was renamed and something still points at the old name |
| **REACHABLE** | can every `.md` be reached from `INDEX.md`, by link **or** by a backtick path? | a file exists that nobody can route to — worse than no file, because content lands in it once and is never found again |
| **PURPOSE** | does every file open with a Purpose Box? | a reader has to read the whole file to learn whether their answer is in it. `templates/` is exempt — a blank form is not a record-bearing file |
| **DRAWERS** | does every department carry `CLAUDE.md`, `LOG.md`, `working/`, `registers/`, `playbooks/`? | a department cannot be operated: the publish rule needs `working/`, guardrail 4 needs `LOG.md` |
| **CURRENCY** | has this venture absorbed every template change marked `Propagate: yes` since its born-from version? | the venture is running a stale shape and nobody knows |

**CURRENCY only runs when you pass `--template`**, because a venture usually lives somewhere the
template does not. It reads this venture's `TEMPLATE.md` for the born-from version and the absorption
table, then reads the template's `CHANGELOG.md` forward from there.

## When to run it

- **At session close**, as the last step of [system_review.md](../0-control-tower/playbooks/system_review.md).
- **After absorbing a template change** — the migration is not finished until this passes.
- **On the first session back after a gap**, alongside the return-from-gap sweep.

## `sheets_sync.py` — the Drive and Sheets mirror

```
python tools/sheets_sync.py --venture "<Name>" --folder <driveFolderId> --stamp <YYYY-MM-DD>
python tools/sheets_sync.py --venture "<Name>" --folder <id> --stamp <date> --only-folders --dry-run
```

It **reads the repo tree and generates**, rather than hard-coding tabs. That is the whole design
decision: the flexibility rule means the department list is expected to change, and a sync that
hand-maps each tab has to be rewritten every time it does.

It produces the layout in [../SHEETS.md](../SHEETS.md): the numbered department folders **with their
`registers/`, `playbooks/` and `logs/` as real subfolders**, one spreadsheet per department, and the
`00 - Start here` hub. Tabs are chosen by **shape, not by name** — a file containing a markdown table
becomes a table tab with a frozen header; anything else becomes a **read** tab, one wide wrapped
column, legible on a phone. Every spreadsheet opens with an About tab and ends with a **Founder
notes** tab the sync never overwrites.

**It is idempotent.** It matches by name, so re-running updates in place rather than duplicating.
Run it with `--dry-run` first when in doubt.

**Auth** is the laptop's own Google sign-in (`gcloud auth login --enable-gdrive-access`). Tokens last
about an hour, so a long session re-mints. No key is ever stored in the repository.

### Keeping it in sync automatically

The sync is **incremental by default**: it hashes every file, compares against
`.sheets_sync_state.json`, and rewrites only what changed. A one-file edit takes about **5 seconds**;
a full rebuild takes ten minutes. That difference is what makes automation possible at all.

```
python tools/sheets_sync.py --venture "<Name>" --folder <id> --install-hook
```

That writes a **git `post-commit` hook**. From then on, every commit mirrors the files that commit
touched, **in the background** - it never delays the commit, and it never blocks on the network.
Output goes to `.sheets_sync.log`; both that and the state file are added to `.gitignore`
automatically, because they are machine-local bookkeeping.

| Flag | For |
|---|---|
| *(none)* | sync what changed since the last run |
| `--check` | report what is out of date and exit; **non-zero exit** if anything is, so it can gate |
| `--full` | rewrite everything, ignoring the state file |
| `--adopt` | record an already-correct mirror as current, **without re-uploading it** |
| `--dry-run` | show the plan, write nothing |
| `--only <folder>` | limit to one department |

**`--adopt` is the one that saves an afternoon.** If a mirror was built by hand, or a state file was
lost, adopting matches each file to its existing spreadsheet by path and writes the state - turning a
ten-minute re-upload into a few seconds.

**What automation does not remove.** The hook fires on commit, so **work that is never committed is
never mirrored**. And it needs a valid Google sign-in on that machine; if the credential expires the
sync fails and says so in the log, but nothing else will tell you. Run `--check` during the session
review - it is the cheap way to notice.

**Nothing is ever deleted.** If a file disappears from the repo, its spreadsheet is **left in place**
and reported, for you to move to `_archive/` (guardrail 4).

**Known limits, worth knowing before you trust it:**
- Read tabs truncate at 400 lines, with a visible marker. The markdown stays the source of truth.
- The hub's **Links** tab is built by pattern-matching, so an unusually-written link is missed. It is
  a strong aid, **not** a proof of completeness.
- Every table in a file is mirrored, each under its own heading — taking only the first would lose
  data silently, which is how a filings calendar could mirror as empty while real deadlines sat below.

## What it deliberately does not do

It does not check whether anything is **true** — only whether the structure holds. A belief with no
evidence, a metric nobody watches, a decision whose reversal condition has quietly fired: those need
judgement, and they belong to the system review and to the founder. **This tool proves the filing
cabinet is intact. It says nothing about what is written on the pages.**
