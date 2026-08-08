# SHEETS — the founder-readable mirror

> **📄 Purpose** — How this venture's records are mirrored into Google Sheets so the founder can read the whole state of the business from any device.
> **✅ What goes here** — the Drive folder layout, one spreadsheet per department, the three tab shapes, the mandatory About tab, the hub file and the connection register, and how updates happen.
> **🚫 What does NOT go here** — the records themselves → their owning `.md` files; the log contracts → each department's `logs/`; which departments exist → [DEPARTMENTS.md](DEPARTMENTS.md).
> **🔗 Related** — [INDEX.md](INDEX.md) · [SCHEMA.md](SCHEMA.md) · [DEPARTMENTS.md](DEPARTMENTS.md) · [playbooks/venture_setup.md](playbooks/venture_setup.md)
> **📌 Source of truth** — canonical for the mirror convention. **The markdown files are always the source of truth for content; the sheets are a mirror.** On any conflict, the files win.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## Why a mirror exists

Agents work in markdown and git. The founder reads on a phone. The sheets exist so the state of the
venture is legible without opening a repository — the office you can walk through, while the files
stay the filing room behind it.

## The rule: everything is visible in Sheets

**Every markdown file has a place in Sheets.** Not only the registers, not only the conclusions —
everything, including the arguments and the playbooks. The founder must never have to open a `.md`
file to find out how something was done.

The earlier version of this rule said prose stays out of Sheets because a paragraph in a cell is
unreadable. The premise was right and the conclusion was wrong: **the fix is to change the tab
shape, not to drop the content.**

## The three tab shapes

| Shape | For | How it is built |
|---|---|---|
| **Table tab** | registers, record lists, ledgers, logs — anything with an ID and repeating fields | one row per record, frozen header, column notes explaining any field that needs it |
| **Read tab** | playbooks, discovery write-ups, charter narrative, any argument or instruction | **one wide wrapped column**, headings in bold, generous row heights. Plain, but legible on a phone |
| **Index tab** | the department's own contents | every file in the department, what it holds, and which tab or link it is on |

A Read tab is not an attempt to make a spreadsheet into a document. It is a **readable copy in the
place the founder is already looking**, so that nothing about how the business runs is only visible
to agents.

## Drive layout - one file here, one file there

**The rule, and it is the whole design: every `.md` file in this repository gets its own Google
Spreadsheet, in a Drive folder that mirrors its folder here.** `1-insights/registers/instruments.md`
becomes a spreadsheet named `instruments` inside `01 Insights/registers/`. Whether its content is a
table or prose changes how its *tabs* are shaped - never whether it gets a file.

```
<Venture> - Business OS/
|- README  INDEX  CLAUDE  CURRENT_STATUS  SETTINGS  ...      one sheet per root file
|- 00 Control tower/
|   |- CHARTER   BELIEFS   CLAUDE   LOG
|   |- registers/   approvals   money   priorities
|   |- playbooks/   system_review
|- 01 Insights/
|   |- SEGMENTS   INSIGHTS   PROBLEMS   CLAUDE   LOG
|   |- registers/   instruments   listening_posts   people_panel   research_runs
|   |- playbooks/   insight_dedupe   question_scripts
|   |- sources/     working/
|- 02 Product/ ... 08 Obligations/
|- _archive/                                    superseded files, never deleted
```

**Why this and not one spreadsheet per department.** An earlier version of this file collapsed every
file in a department into tabs of a single spreadsheet, to satisfy an invented *"two hops to
anything"* constraint. The result was sub-folders that existed but were **empty**, and individual
files that had no existence of their own - you could not open `instruments` because there was no
`instruments`. The founder's actual instruction was simpler and had been given twice: *"whatever
files we have in a structure here should also have a corresponding file there in Google Drive."*
**The constraint was never his. It is gone.**

## The rule that governs everything below

**Convert the structure. Do not transcribe the text.**

The mirror exists because the founder reads spreadsheets, not markdown. So the job is **not** to copy
a `.md` file into a cell — that produces a text file wearing a spreadsheet's clothes, and it is
*worse* than the original, because at least the original renders properly. The job is to find the
**structure that is already in the file** and give it back as something a person can scan, sort and
filter.

The founder's own words, and they are the standard to hold this to:

> *"My intention is to view what you're doing backend in a human readable or viewable form and not
> merely copy pasting the markdown to Google Sheets in a text way. Wherever possible, we need to think
> how to convert the markdown to structures humans can read… we humans are not as good as you in
> reading and comprehending full texts, we prefer to have structured info."*

**A worked example, because this went wrong once.** `BELIEFS.md` holds five beliefs. Each one is
written as a heading plus a bullet list — so it contains no markdown table, and the first version of
the sync therefore dumped 200 lines of raw text into column A, `#` and `>` symbols included.

But those five records each carry **the same thirteen named fields**. That is a table: five rows,
thirteen columns. The structure was always there; the converter simply could not see it.

**So the order of preference, always:**

| The file contains… | Give the founder… |
|---|---|
| a markdown table | that table, frozen header, one tab per table |
| **records** — an ID, a title, and named fields | **a table: one row per record, one column per field** |
| a checklist or numbered procedure | a table: step, what it produces, who gates it |
| genuine prose (a playbook's reasoning) | a **formatted** read tab — real headings, not raw text |

**Prose is the last resort, not the default.** And when it is genuinely prose, it still gets visual
structure: bold and underlined section headings on a tinted band, indented monospace for worked
examples, grey italics for provenance. **Never a wall of undifferentiated text.**

**Every sheet also answers "what would I do with this?"** in plain words, near the top. A register the
founder cannot act on is decoration.

## Inside each spreadsheet

| Tab | Holds |
|---|---|
| **About** | that file's Purpose Box, where it was mirrored from, and the synced-on stamp |
| **one per table** | each markdown table in the file, named after the heading above it, frozen bold header |
| **Full text** / **Read** | the whole file as prose, one wide wrapped column, legible on a phone |
| **Founder notes** | yours. The sync creates it once and **never overwrites it again** |

**Every table in a file is mirrored, not just the first.** Taking only the first loses data
*silently*: a filings calendar whose first table is an empty *"none confirmed yet"* placeholder would
mirror as empty while the real dated duties sat in the table below it - in the one department whose
entire failure mode is silence.

**A register keeps its prose as well as its rows.** The rules written above a table are usually the
part that stops it being filled in wrongly, so the `Full text` tab carries them.

## The venture summary file — the second way of looking

Alongside the department folders, the venture's top level carries **one summary spreadsheet holding
the thinking layer in a single place**: Charter · Beliefs · Segments · Insights · Problems ·
Experiments · Features · Campaigns · Metrics · Decisions — one tab each, every row carrying its ID
and its links.

**This deliberately duplicates content that also lives in the department files, and that is fine**
(founder's decision, 2026-08-07). They answer different questions. The department folders answer
*"what exactly is in insights, including how we did it?"* The summary answers *"what does this
business currently think?"* — the whole reasoning chain on one surface, readable end to end without
opening nine files.

The duplication is safe because **the markdown is the source of truth for both**, so neither copy
can drift from the other except by the sync being stale — which the "synced on" stamp makes visible.
The doing layer — registers, playbooks, logs — stays in the department folders only; putting it in
the summary too would drown the thinking it exists to show.

## Finding things

The Drive tree has the same shape as the repository, so if you know where a file lives here you know
where it lives there. Nothing more is required.

A **`00 - Start here`** spreadsheet sits at the top as a convenience index - a map of the departments,
the record graph as a sortable edge list, and everything currently waiting on the founder. It is
useful, not load-bearing: **delete it and the mirror still works**, because the folder tree is the
navigation.

## The connection register — the graph, as a table

The one tab that changes how the system is used. `SCHEMA.md` already requires every record to carry
typed links pointing both ways; the Links tab **materialises those links as data**:

| From | Relationship | To | Why | Recorded |
|---|---|---|---|---|
| `FEAT-##` | solves | `PH-##` | … | date |
| `DEC-##` | justified by | `CI-##` | … | date |

Both ends clickable, straight to the record. Which means **"show me everything connected to this
insight" becomes a filter, not a hunt** — and the connections stop being implied by folder position
and become something you can sort, count and audit. It is also what makes a missing link visible:
a conclusion with no evidence edge stands out immediately.

Relationship vocabulary is fixed by [SCHEMA.md](SCHEMA.md): `solves` · `justified by` ·
`measured by` · `tests` · `supports` · `contradicts` · `supersedes` · `routed to`.

## Every spreadsheet opens with a "📖 About" tab

The Purpose Box, applied to the Sheets surface. It must state: what the file is · how to read it
(tab order and what each tab holds) · the ID legend in plain words · the evidence ladder · who
maintains it and which file is the source of truth · **when it was last synced** · links up to the
hub and across to its siblings. Sheets are **not** grid-only: use free text, notes pinned to column
headers, and charts where they genuinely help.

## Where the founder writes

The mirror overwrites what it mirrors — so a note typed into a mirrored cell would be lost at the
next sync. Every spreadsheet therefore carries a **`Founder notes` column or tab that the sync never
touches.** An agent reads it, routes what is in it to the right markdown file, and marks it handled.
That is the intake route; without it, the mirror is read-only in practice.

## Registry of this venture's spreadsheets

| # | Spreadsheet | Department | Holds | Mirrors which files | Link |
|---|---|---|---|---|---|
| _(none yet)_ | | | | | |

## How updates happen — and the honest risk

Currently **manual**: the agent updates the markdown and the sheet together, as part of the session
ritual.

**Mirroring everything by hand will drift.** Two mitigations, both required:

1. **Every tab carries a "synced on" stamp** in its About tab, so a stale tab is visibly stale rather
   than quietly wrong.
2. **The sync is automated once the structure settles.** Automation was deferred while the frame kept
   moving, which was right — building a sync machine against a moving target means rebuilding it every
   time. Once the department list stops changing, that reason expires and the script gets built.

Until it is automated, the rule is: **markdown first, sheet in the same session.** A change that
lands in one and not the other is how the two versions start disagreeing.
