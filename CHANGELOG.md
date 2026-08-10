# CHANGELOG — dated, newest first

> **📄 Purpose** — The venture-wide history of what changed.
> **✅ What goes here** — one dated line per notable change, newest first.
> **🚫 What does NOT go here** — per-workspace detail → each workspace's `LOG.md`.
> **📌 Source of truth** — canonical for the repo's change history.
> **🗓️ Last reviewed** — 2026-08-08

## This venture's history

### 2026-08-10 — The Google Sheets mirror, and two faults it exposed

**The mirror now exists:** `Viciniti - Business OS` in Drive, **114 spreadsheets**, one per markdown
file, in a folder tree shaped like the repo. Built with `tools/sheets_sync.py`.

**Fault 1 — the template's record templates produce files its own converter cannot read, silently.**
`templates/belief.md`, `decision.md`, `segment.md` and `problem.md` all prescribe a **fenced code
block**; `tools/sheets_records.py` only reads **headings with bold bullet fields.** And because a
record file *skips* the generic writer, an unreadable file produces **no tabs at all.** Eight
spreadsheets came out empty, including `BELIEFS` and `DECISION-LOG`. Fixed here by reformatting
`BELIEFS`, `SEGMENTS`, `PROBLEMS` and `DECISION-LOG` to headings and bullets — **no content changed** —
and raised upstream with three suggested fixes.

**Fault 2 — `sheets_sync.py --dry-run` is broken for any venture whose mirror does not yet exist.**
In preview mode it fabricates folder ids (`"DRY:" + name`) and then queries Drive with them. Real runs
are unaffected. Invisible on an existing mirror, which is why every *new* venture will hit it.

**Absorbed template `v3.1`** — *"when files move, tell whoever links to them."* Both playbooks copied
in. **v3.1 was written about this venture**: its note describes a venture that adopted the structure,
moved five files, and left seven links broken elsewhere for days. This venture moved exactly five
markdown files on 2026-08-08 and told nobody.

#### ⚠️ Files that MOVED on 2026-08-08 — hand this to whoever maintains links into this repo

*(Step 22 of `venture_setup.md`, added by v3.1. It was missed at the time.)*

| Old path | New path |
|---|---|
| `RESEARCH.md` | `1-insights/sources/RESEARCH.md` |
| `BUILD_LOG.md` | `2-product/LOG.md` |
| `DESIGN.md` | `2-product/delivery/architecture/DESIGN.md` |
| `ASSUMPTIONS.md` | `5-backbone/assumptions.md` |
| `BRD.md` | `legacy/BRD.md` |
| `backend/xano/**` *(163 files)* | `2-product/delivery/backend/xano/**` |

**Everything else kept its path.** `README.md`, `CLAUDE.md` and `profile.yaml` did not move —
`profile.yaml` must stay at the root because the Xano CLI finds it by walking up the tree.

### 2026-08-09 — The strategy day: beliefs corrected, thesis researched, product reasoned from scratch

**No code changed. The largest change to the venture's thinking since it started.**

**The founder corrected his own beliefs.** `P2` stopped being a list of places (street, nagar, sector)
and became a **test** — *the smallest area with enough daily-need businesses and enough active people
to stand on its own.* `P8` retired into it. And he stated **`P10`**, the mechanism, which had never
been written down anywhere: sharing runs on a **dial from 0 to 10**, the job is to *raise* it, and
where a community lands is cultural.

**Research run RR-2 — 22 findings**, the first research aimed at testing the thesis rather than
deciding what to build. Three change the product: **verification does not produce engagement**
(Nextdoor: 105M verified, 21M weekly active) · **closeness, not audience size or verification, drives
sharing** · **design intervention beat identity verification** (profiling down 75% where real names
had failed). The strongest contradiction: **Google Neighbourly had ~10M downloads in India and was
shut anyway.**

**The locality simulation** — the venture reasoned out from scratch, ignoring what was built, at the
founder's request. One 700-household catchment, four named residents, one week walked with and
without the product. It produced:

- **`1-insights/SEGMENTS.md`** — SEG-1…SEG-4, with the uncomfortable table showing that **those who
  hold local knowledge have no need for the product and those who need it have nothing to give**
- **`1-insights/PROBLEMS.md`** — PH-1…PH-5, all product-free, all `hypothesised`
- **`0-control-tower/BELIEFS.md` P11 — the connector paradox**, found by simulation, in no founding
  document, and on current thinking **the largest single risk to the venture**
- **`2-product/registers/unit_economics.md`** — the **locality**, not the feature, established as the
  unit of economics. ₹150k–300k per mature locality per year; 35–120 localities for ₹1 crore; **cost
  side not modelled, which is the biggest gap in the file**
- **`2-product/discovery/locality_simulation.md`** — the full argument

**The framing that changed the product's shape:** the feed and the directory are **not two products
and neither is a byproduct.** The directory is the **value engine** (high worth, once a month); the
feed is the **frequency engine** (the only reason to open it on a day nothing is broken).

**Found by reading the code:** `BUG-1` — a paying provider receives **nothing**; the directory never
reads the subscription field. And the evidence says **business tools are the wrong second product** —
every incumbent sells leads, none sells software.

**Four strategic forks opened and none closed** — queued in `INBOX.md`, deliberately not written as
decisions.

### 2026-08-08 — Adopted the Business OS template `v3.0`, in place

The whole repository was restructured from a flat set of seven documents into the nine-department
Business OS shape. **Viciniti is the first venture to adopt this template**, and it did so as an
*adoption* rather than a birth — see [TEMPLATE.md](TEMPLATE.md).

**Structure**
- The template's nine departments, governance files, playbooks, templates and tools copied in.
- `backend/xano/` → **`2-product/delivery/backend/xano/`**, moved whole, all 163 files, tracked by git
  as renames so the history survives. **Proven inert:** a dry-run push from the old path and one from
  the new path produced byte-identical output. Recorded as `DEC-2`.
- Root now holds only governance files, plus `profile.yaml`, which must stay at the root because the
  Xano tool finds it by walking up the directory tree.

**Content redistributed** — every fact moved to exactly one home
- `BRD.md` → split into [0-control-tower/CHARTER.md](0-control-tower/CHARTER.md) (the founding idea,
  verbatim), [0-control-tower/BELIEFS.md](0-control-tower/BELIEFS.md) (P1–P9), and
  [2-product/PRODUCT.md](2-product/PRODUCT.md) (FEAT-1…FEAT-17). The original is kept whole in
  [legacy/BRD.md](legacy/BRD.md) — never deleted (guardrail 4).
- `ASSUMPTIONS.md` → [5-backbone/assumptions.md](5-backbone/assumptions.md), all 47 rows byte-exact.
- `BUILD_LOG.md` → [2-product/LOG.md](2-product/LOG.md), intact; the July deploy events extracted
  forward into [2-product/logs/releases.md](2-product/logs/releases.md).
- `DESIGN.md` and the front-end brief → `2-product/delivery/architecture/`.
- `RESEARCH.md` → `1-insights/sources/`. ⏸ **Not yet converted into insight records** — that needs an
  answer the founder has not given.

**Rules**
- [CLAUDE.md](CLAUDE.md) merged: the template's guardrails plus **guardrail 6** (never touch the Xano
  sandbox) and **guardrail 7** (never assume — ask). Carries a sentinel comment so an overwrite by
  tooling is detectable.
- [README.md](README.md) rewritten as the plain-language front door, keeping the durable copy of the
  sandbox rule (`DEC-3`) and the founder's standing rules for how to talk to him.

**Recorded**
- Six decisions, `DEC-1`…`DEC-6`, with reversal triggers and a watcher for each.
- `DEC-1` is the important one: **the entire v1 feature set is provisional**, chosen on the founder's
  instinct rather than evidence, and any part of it that the post-front-end review contradicts changes.
- Registers populated with verified facts only. **Every unknown is marked `unconfirmed` or `⚠️ ask`
  rather than estimated** — eleven of them are queued in [INBOX.md](INBOX.md).
- Four findings logged in [AGENT_FEEDBACK_LOG.md](AGENT_FEEDBACK_LOG.md), three of them `UPSTREAM`.
  The main one: **the setup playbook is a birth checklist and cannot describe an adoption.**

**Found while doing it, and worth more than the restructure:** the live backend has **no localities**,
so no user can complete signup. The front end is untestable end to end until that is fixed.

### 2026-08-08 — First front end generated

Draftbit app `baf77054fa` created and a first version built from
[2-product/delivery/architecture/FRONTEND_BRIEF.md](2-product/delivery/architecture/FRONTEND_BRIEF.md) —
a complete API contract compiled from the backend source, including every response shape, because
Xano's published schema declares all responses as empty objects.

### 2026-07-14 — v1 backend built, deployed and tested

38 tables, 95 endpoints, 24 functions, 3 scheduled tasks. Deployed to Xano workspace 26 on branch
`v1`; 3 of 3 workflow test suites passed; verified live over public HTTP. Full narrative in
[2-product/LOG.md](2-product/LOG.md).

### 2026-07-14 — Own git repository and remote

This folder became its own repository with a private GitHub remote, and the parent Central Governance
repository stopped tracking its contents.

### 2026-07-07 — Concept named

"Viciniti", reviving the founder's earlier "Vicinity" idea.
