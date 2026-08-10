# Playbook — starting a new venture from this template

> **📄 Purpose** — The one-time birth checklist: everything that must exist before a venture starts working, done in order, nothing remembered.
> **✅ What goes here** — the setup steps, what each produces, and which are founder-gated.
> **🚫 What does NOT go here** — the ongoing rhythm → `0-control-tower/playbooks/system_review.md`; the mirror convention → [../SHEETS.md](../SHEETS.md).
> **🔗 Related** — [../SHEETS.md](../SHEETS.md) · [../SCHEMA.md](../SCHEMA.md) · [../INDEX.md](../INDEX.md)
> **📌 Source of truth** — canonical for how a venture is born.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

**Why a checklist:** nothing in this repository creates itself. The spreadsheets, the git remote,
the registry row — each is a step somebody must take, and a venture that skips one usually discovers
it months later, at the worst moment.

## The steps, in order

| # | Step | Produces | Gate |
|---|---|---|---|
| 1 | Copy this template folder to `<venture>-os` | the working repo | — |
| 1b | **Fill `SETTINGS.md`** — currency, country, timezone, financial year. Five minutes now; a hunt through a dozen files later | nothing downstream has to guess where this business is | **founder answers** |
| 1a | **Fill `TEMPLATE.md`'s "Born from" table** — template version, commit hash, date, who. Then delete the template's own build history from `CHANGELOG.md` (everything below the DELETE line) | this venture knows which version it is an instance of, and can be brought up to date later | — |
| 2 | `git init`, first commit, create its **own private GitHub repo**, push | independent history | founder creates the remote |
| 3 | Make sure the parent repo ignores this folder | no accidental double-tracking | — |
| 4 | Add a row to the **founder's venture registry** | the venture is discoverable from the top | — |
| 5 | **Fill `CHARTER.md`'s founding idea — in the founder's own words, verbatim** | the sentence everything else tests | **founder speaks it** |
| 6 | Break that idea into separate beliefs in `BELIEFS.md`, all at `founder intuition` | the guesses, each falsifiable | founder confirms |
| 7 | Set the single current focus in `registers/priorities.md` | one question at a time | founder chooses |
| 8 | **Build the Drive mirror** — `python tools/sheets_sync.py --venture "<Name>" --folder <driveFolderId> --stamp <date>`. It creates the folder tree **and one spreadsheet per markdown file**, mirroring the repo exactly | one file here = one file there | — |
| 9 | *(optional)* Create the `00 - Start here` index — Map, Links, Open, Numbers | a convenience index; the folder tree is the real navigation | — |
| 9a | **Create the venture summary spreadsheet** — the thinking layer on one surface: Charter · Beliefs · Segments · Insights · Problems · Experiments · Features · Campaigns · Metrics · Decisions | the whole reasoning chain readable end to end | — |
| 10 | Check the mirror: every folder here has the same files there | nothing is invisible | — |
| 11 | **Create the operations spreadsheet** (when the first log exists) — About tab, one tab per log, a rollup tab | raw data with a home | — |
| 12 | Register them all in [../SHEETS.md](../SHEETS.md) with their links | the mirror is discoverable | — |
| 13 | Name the **system reviewer** (who runs the review at session end) and the first listening posts, each with its world-event triggers | the loop has a reader | founder confirms |
| 14 | Record the venture's autonomy starting point in `registers/approvals.md` (everything begins at L1) | agents know their limits | founder grants |
| **— the function tier: do these on day one, not when they bite —** | | | |
| 15 | **Confirm which obligations apply** and fill `8-obligations/OBLIGATIONS.md`; anything unverified stays `unconfirmed` | no silent statutory surprises | **founder + a professional where it matters** |
| 16 | **Seed `8-obligations/registers/filings_calendar.md`** with every dated duty, each with a prepare-by date | the only real calendar in the system | founder confirms |
| 17 | **Open `6-money/registers/subscriptions.md`** with every recurring cost, its renewal date, its cancel-by date, and whether it is **shared with another venture** | costs cannot drift unseen; margins stay honest | — |
| 18 | **If any tool is shared with another venture, ask the founder how to split it** — an agent may lay out the options and the numbers behind each, but **never chooses**. There is no default and **an equal split is not a default**: the fair basis may be usage, revenue, record count, or a reason only the founder can see. Record the answer *and the basis* on both sides. If nothing is shared, write that — it is a real answer | this venture's numbers are its own, on a basis someone can explain | **founder decides — always ask** |
| 19 | **Open `7-people/registers/roster.md`** with the founder and every agent, each at L1 | everyone's limits are written before they act | founder confirms |
| 20 | Write the first `HANDOFF.md` entry | the next session can resume | — |
| 21 | **Fill in `CURRENT_STATUS.md`** — the focus line, anything already in flight, the dated duties from step 16, and a date stamp | the founder has one page that answers "where are we?" from day one | — |
| 22 | **If this venture was adopted from an existing repo, hand the founder a list of every file that MOVED** — old path → new path | links from outside this repo can be repointed before they rot. Nothing inside here can detect them | — |

## Why steps 15–19 are on the birth checklist and not "later"

Every one of them is cheap on day one and expensive afterwards.

- A **filing calendar** built at the start costs an hour; reconstructed after a missed deadline it
  costs the penalty as well.
- A **cancel-by date** noted at signup is visible on the page in front of you; found again six months
  later it is buried in a help centre, usually after the renewal has already charged.
- A **shared-cost split** agreed now keeps this venture's margins honest from the first month. Agreed
  later, every margin figure produced in between was wrong and nobody knew.
- **Autonomy limits** written before an agent acts are a design; written afterwards they are a reaction.

The function tier is also the part with no natural reminder. The engines announce themselves — an
experiment concludes, a metric moves. **Obligations are silent until they are late.**

## What must be true before any building starts

- The founding idea is written verbatim and **is not** treated as evidence.
- Every belief the first build would depend on is listed, with an honest strength label.
- At least one belief has a **cheapest way to test** written next to it.
- The current focus names **one** question.
- Nothing has been built. *(If the venture reached the end of this checklist with code already written, the evidence chain is retrospective — mark it honestly.)*

## Naming

Repo folder `<venture>-os` · spreadsheets `<Venture> - Venture records` and
`<Venture> - <Department> - <Purpose>` (see [../SHEETS.md](../SHEETS.md)).

## Setup log

| Step | Done on | By | Notes |
|---|---|---|---|
| _(none yet)_ | | | |
