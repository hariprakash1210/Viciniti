# TEMPLATE — which Business OS this venture runs, and how it stays current

> **📄 Purpose** — Every venture is built from the shared Business OS template. This file records **which version this venture was born from**, **which improvements it has since absorbed**, and how a change travels in either direction.
> **✅ What goes here** — the born-from stamp, the absorption log, and the standing rule about structural change.
> **🚫 What does NOT go here** — how a change is actually made and pushed → [playbooks/template_change.md](playbooks/template_change.md); what changed inside this venture → [CHANGELOG.md](CHANGELOG.md); which departments exist → [DEPARTMENTS.md](DEPARTMENTS.md).
> **🔗 Related** — [playbooks/template_change.md](playbooks/template_change.md) · [DEPARTMENTS.md](DEPARTMENTS.md) · [AGENT_FEEDBACK_LOG.md](AGENT_FEEDBACK_LOG.md) · [CHANGELOG.md](CHANGELOG.md)
> **📌 Source of truth** — canonical for this venture's template version and what it has absorbed.
> **🗓️ Last reviewed** — 2026-08-08

## The idea in one paragraph

The Business OS template is a **class**; every venture built from it is an **instance**. A car
factory has one design and many cars. When the design improves, the improvement is worth nothing
until it reaches the cars already on the road — and that is the part systems like this normally get
wrong. Ventures are copied once, the template moves on, and within a year no two ventures are the
same shape. This file is what prevents that.

## Born from

| Field | Value |
|---|---|
| Template version | `v3.0` *(born from; now current to `v3.1` — see the absorption table below)* |
| Template commit | `411f79daceb791889c2d268e4d9269858d3b6122` |
| Copied on | 2026-08-07 *(commit date; adopted here 2026-08-08)* |
| Copied by | Viciniti session agent, on the founder's instruction |

## ⚠️ This venture was ADOPTED, not born

**Viciniti is the first venture to take this template, and it did not start from it.** It arrived
with a live backend of 163 files deployed to Xano workspace 26, three weeks of build history, 47
logged assumptions and its own GitHub repository. The template was fitted **around** existing work
rather than filled in from empty.

Three consequences, recorded so nobody later mistakes them for sloppiness:

1. **The evidence chain is retrospective.** `playbooks/venture_setup.md` sanctions exactly this:
   *"If the venture reached the end of this checklist with code already written, the evidence chain
   is retrospective — mark it honestly."* It is marked, in `DEC-1` and throughout
   [2-product/PRODUCT.md](2-product/PRODUCT.md).
2. **Several birth-checklist steps were skipped or reordered** — see the setup log below.
3. **The checklist itself does not fit an adoption**, and that is a finding about the class, not
   about this venture. Logged as an `UPSTREAM` row in [AGENT_FEEDBACK_LOG.md](AGENT_FEEDBACK_LOG.md).

## Absorbed since

Every template change marked **`Propagate: yes`** must end up in this table — either applied, or
declined with a reason. A change that is neither is the drift this file exists to prevent.

| Template version | What changed | Absorbed on | Applied by | Notes / deviations |
|---|---|---|---|---|
| **v3.1** | **When files move, tell whoever links to them.** Adds a closing step to `template_change.md` and step 22 to `venture_setup.md` | 2026-08-10 | W-2 | **Absorbed, and it was written about this venture.** v3.1's own note says *"a venture adopted this structure and moved five files; seven links in the repository that tracks it sat broken for days."* This venture moved exactly five markdown files on 2026-08-08 and told nobody. Both playbooks copied in wholesale; the missing old-path → new-path table is now in [CHANGELOG.md](CHANGELOG.md) |
| `v3.0` | born from this version | 2026-08-08 | session agent | Adopted in place per `DEC-2`, not copied to a new folder |

**Declining is allowed and must be recorded.** A venture may have a genuine reason not to take a
change — but "we never got round to it" is not one, and an undocumented divergence is how an
instance quietly stops being an instance.

## Deviations from the class, recorded deliberately

| # | Deviation | Why | Raised upstream? |
|---|---|---|---|
| 1 | Folder is `PRJ-02_viciniti`, not `viciniti-os` | Adopted in place; renaming would break the existing GitHub remote and history (`DEC-2`) | Yes — part of the adoption-vs-birth finding |
| 2 | The sandbox guardrail is written in two places | Its failure mode is destroying another project's data, silently (`DEC-3`) | Yes |
| 3 | **All record files use headings and bold bullets, not the fenced blocks the `templates/` files prescribe** | The templates' fenced form **cannot be read by `tools/sheets_records.py`**, and a record file that fails to parse gets **no tabs written at all** — eight spreadsheets came out empty before this was found. `SHEETS.md`'s own worked example describes the heading form, so the `templates/` files are the ones that are wrong | **Yes** — with three suggested fixes |
| 3b | `2-product/PRODUCT.md` briefly held its features as one table (2026-08-08 → 2026-08-10) | Reverted to one record per feature on 2026-08-10 for the reason above. **The conversion was a net gain**: each feature acquired a `Solves` link to a `PH-##`, which had been impossible while `PROBLEMS.md` did not exist | — |
| 4 | The backend keeps Xano's own folder layout inside `delivery/backend/xano/` | `2-product/delivery/README.md` explicitly instructs this where external tooling owns the layout — so it is compliance, not deviation | No — the template already allows it |

## The standing rule — structure is always improvable

**The Business OS is never finished, and no part of it is protected from being improved.** If
working inside a venture reveals that the structure itself is the obstacle — a fact with no home, a
step that cannot be followed, a register that does the wrong job — **say so.** Do not work around it
silently and do not accept a bad shape because it is the shape that exists.

1. **Raise it, don't patch it locally.** Log an **`UPSTREAM`** row in [AGENT_FEEDBACK_LOG.md](AGENT_FEEDBACK_LOG.md).
2. **The founder decides.** An agent proposes; it never changes the class, and never changes this venture's shape unasked.
3. **A change to the class must reach every instance.** Not done when the template is updated — done when every venture has absorbed it or recorded why it did not.

The full procedure, both directions, is [playbooks/template_change.md](playbooks/template_change.md).

## Setup log

Against `playbooks/venture_setup.md`. **Steps marked ⏸ are genuinely outstanding**, not quietly dropped.

| Step | Done on | By | Notes |
|---|---|---|---|
| 1 · copy the template | 2026-08-08 | agent | Adopted in place, not copied to `<venture>-os` (`DEC-2`) |
| 1a · born-from stamp | 2026-08-08 | agent | This file; template build history removed from `CHANGELOG.md` |
| 1b · fill `SETTINGS.md` | ⏸ **partial** | agent | Country and timezone derived from the product itself; **currency, financial year and payment rails need the founder** |
| 2 · own git + remote | 2026-07-14 | founder | Already done — `github.com/hariprakash1210/Viciniti` |
| 3 · parent repo ignores this folder | 2026-07-14 | prior session | Already done |
| 4 · row in the venture registry | 2026-07-14 | prior session | Already done, parent-side |
| 5 · charter founding idea, verbatim | 2026-08-08 | agent | [0-control-tower/CHARTER.md](0-control-tower/CHARTER.md), from the 2026-07-14 brief |
| 6 · beliefs at founder intuition | 2026-08-08 | agent | P1–P9. **Founder confirmation outstanding** |
| 7 · single current focus | ⏸ | — | Drafted in CHARTER, **awaiting the founder** |
| 8 · Drive mirror | ⏸ | — | Not run. Cost/benefit questioned — see `AGENT_FEEDBACK_LOG.md` |
| 9, 9a, 10, 11, 12 · spreadsheets | ⏸ | — | Depend on step 8 |
| 13 · system reviewer + listening posts | ⏸ | — | **Awaiting the founder** |
| 14 · autonomy starting point | 2026-08-08 | agent | [0-control-tower/registers/approvals.md](0-control-tower/registers/approvals.md) |
| 15 · confirm obligations | 2026-08-08 | agent | [8-obligations/OBLIGATIONS.md](8-obligations/OBLIGATIONS.md) — all rows `unconfirmed`, correctly |
| 16 · filings calendar | ⏸ **partial** | agent | Seeded from the data-protection duties; **needs a professional's confirmation** |
| 17 · subscriptions register | 2026-08-08 | agent | Draftbit and Xano recorded |
| 18 · shared-cost split | ⏸ | — | **Founder decides — always ask.** Xano is shared across four ventures |
| 19 · people roster | 2026-08-08 | agent | Founder, this agent, the Draftbit agent — all at L1 |
| 20 · first HANDOFF entry | 2026-08-08 | agent | [HANDOFF.md](HANDOFF.md) |
| 21 · fill `CURRENT_STATUS.md` | 2026-08-08 | agent | [CURRENT_STATUS.md](CURRENT_STATUS.md) |
| 22 · hand over the moved-file list | 2026-08-10 | agent | **Was missed on 2026-08-08 and caused the breakage that produced template `v3.1`.** The old-path → new-path table is now in [CHANGELOG.md](CHANGELOG.md) — ⚠️ **still needs handing to whoever maintains the Central Governance links** |

## Why this matters more as things grow

With one venture, drift is invisible and harmless. With several, it is the difference between one
system the founder understands and several similar-looking systems nobody does — and it is the point
at which an agent moving between ventures can no longer trust what it knows about where things live.
The cost of the discipline is a table; the cost of skipping it compounds.
