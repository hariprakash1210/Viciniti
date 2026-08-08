# DEPARTMENTS — what exists, and how a new one is born

> **📄 Purpose** — The register of every department in this venture, and the procedure by which a new one comes into existence. This is the door in the "never restructure" wall.
> **✅ What goes here** — one row per department (number, tier, what it owns, status, truth file, spreadsheet); the birth procedure; the retirement procedure.
> **🚫 What does NOT go here** — where individual *facts* go → [INDEX.md](INDEX.md); the rules agents obey → [CLAUDE.md](CLAUDE.md); how records link → [SCHEMA.md](SCHEMA.md).
> **🔗 Related** — [INDEX.md](INDEX.md) · [CLAUDE.md](CLAUDE.md) · [SHEETS.md](SHEETS.md) · [playbooks/venture_setup.md](playbooks/venture_setup.md) · [templates/department.md](templates/department.md)
> **📌 Source of truth** — canonical for which departments exist and what each owns.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## The two tiers, and why the distinction matters

A business is not one kind of thing. It has a part that **learns** and a part that **must not fail**,
and they need opposite handling.

| | **Engines** (0–5) | **Functions** (6+) |
|---|---|---|
| Job | find out what is true | make sure obligations are met |
| Runs on | evidence, experiments, hypotheses | dates, receipts, contracts, records |
| A good outcome | a belief changes | nothing happens |
| Failure looks like | a wrong conclusion — loud, visible in a metric | a missed filing — silent, surfaces months later with a penalty |
| Triggered by | work: an event, a threshold, a decay | mostly **calendar** — the one exemption [TRIGGERS.md](TRIGGERS.md) already carves out |
| Evidence ladder applies? | yes — nothing is built on `founder intuition` | no — an invoice is not a hypothesis |

Both tiers use the same drawers, so an agent landing anywhere knows where to look: a **truth file**,
`registers/`, `playbooks/` — plus `logs/` **only where the department genuinely produces high-volume
rows** (an empty drawer kept for symmetry is clutter). Every department also carries `CLAUDE.md`,
`LOG.md` and `working/`, without exception — the publish rule needs `working/` and guardrail 4 needs
`LOG.md`, so a department missing either cannot be operated correctly. The tiers differ in what
fills the drawers, not in shape.

**Why functions matter *more* in an agent-run company.** In an ordinary business, the accountant
remembers the filing date; nobody writes it down, it lives in a human head. Here there are no such
heads. An agent remembers nothing between sessions except what is written down with a trigger
attached. The administrative tier is therefore not the boring part that agents make easier — it is
the part they make **riskier**, and writing it down is the only compensation.

## The register

| # | Department | Tier | Owns | Truth file | Status |
|---|---|---|---|---|---|
| 0 | `0-control-tower/` | engine | Focus, beliefs, priorities, approvals, the solvency headline | `CHARTER.md`, `BELIEFS.md` | active |
| 1 | `1-insights/` | engine | Customer & market evidence | `SEGMENTS.md`, `INSIGHTS.md`, `PROBLEMS.md` | active |
| 2 | `2-product/` | engine | Discovery + delivery (holds the code) | `PRODUCT.md` | active |
| 3 | `3-growth/` | engine | Positioning, messaging, campaigns | `GROWTH.md` | active |
| 4 | `4-learning/` | engine | Metrics, experiments, conclusions, agent performance | `METRICS.md`, `EXPERIMENTS.md` | active |
| 5 | `5-backbone/` | engine | Traceability spine, decisions, agent governance | `DECISION-LOG.md` | active |
| 6 | `6-money/` | function | The books — every payment in and out, subscriptions, expenses, tax claimable | `MONEY.md` | active |
| 7 | `7-people/` | function | Who does the work — human and agent; roles, agreements, onboarding | `PEOPLE.md` | active — the **agent** roster is live from day one, whether or not anyone is ever hired |
| 8 | `8-obligations/` | function | What the venture is on the hook for — registrations, licences, filings, insurance, contracts | `OBLIGATIONS.md` | active |

**Status meanings:** `active` — in use · `placeholder` — the folder and files exist with their
purpose stated, waiting for real content · `not needed yet` — declared here, not yet created ·
`retired` — moved to `legacy/`, never deleted.

## Two departments that deliberately do not exist

| Tempting department | Why it is not one | Where its content lives instead |
|---|---|---|
| **Vendors / tools** | The engine that *uses* a tool should own it — that is where its autonomy level, its config and its failure modes belong. A central tools department would duplicate three existing registers. | `2-product/registers/stack.md` · `3-growth/registers/ad_accounts.md` · `4-learning/registers/analytics_stack.md`. Only the **cost** view is centralised, in [6-money/registers/subscriptions.md](6-money/registers/subscriptions.md), which points at those registers rather than restating them. |
| **Legal** | Almost everything called "legal" is either an obligation with a date (a filing, a licence) or a contract with a counterparty. Both already have homes. | `8-obligations/` |

If a genuine need appears that neither covers, that is exactly what the procedure below is for.

## How a new department is born

Do not invent one because it sounds complete. A department earns existence when **a recurring need
appears that has no home and does not belong in any existing one.** One-off content goes to
[INBOX.md](INBOX.md); a recurring need with no owner becomes a department.

1. **Notice and name it.** An agent that repeatedly has nowhere to file something logs a `PLACEMENT`
   row in [AGENT_FEEDBACK_LOG.md](AGENT_FEEDBACK_LOG.md). Two or more rows on the same theme is the signal.
2. **Get the founder's approval.** Structure is a human gate. Never create a department unasked.
3. **Copy the skeleton** from [templates/department.md](templates/department.md) — the four drawers,
   a `CLAUDE.md`, a `LOG.md`, and an empty `working/`.
4. **Wire it into the map** — four edits, all required, or the department is invisible:
   - a row in this file,
   - rows in [INDEX.md](INDEX.md)'s *where-to-put-what* table for each thing it now owns,
   - a row in [CLAUDE.md](CLAUDE.md)'s workspaces table,
   - a Drive folder and a spreadsheet, registered in [SHEETS.md](SHEETS.md).
5. **Log it as a decision** — a `DEC-##` row in `5-backbone/DECISION-LOG.md` with the need that
   justified it and the condition under which it would be retired.

**Step 4 is the one that gets skipped and it is the one that matters.** A folder nobody can route to
is worse than no folder: content lands in it once and is never found again.

## How a department is retired

Same gate, reverse order: founder approval → move the folder to `legacy/` with a `NOT CURRENT`
marker at the top of every file → strike its rows from this file, `INDEX.md`, `CLAUDE.md` and
`SHEETS.md` → log the `DEC-##`. **Nothing is deleted** (guardrail 4). A retired department that
turns out to have been retired too early can be walked straight back out of `legacy/`.

## The rule this file replaces

"Never restructure" used to mean *never*, with no exit — which made the structure unable to grow
with the business. It now means: **never restructure silently.** The procedure above is the
sanctioned route, and it is open whenever the founder says so.
