# INDEX — the receptionist (the map)

> **📄 Purpose** — The navigation map: where every fact lives, the reading order, the labels, and the legend. (`CLAUDE.md` holds the rules; this holds the map.)
> **✅ What goes here** — the where-to-put-what table, label registry, status legend, reading order, glossary.
> **🚫 What does NOT go here** — the rules → [CLAUDE.md](CLAUDE.md); the facts themselves → their owning files.
> **📌 Source of truth** — canonical for routing inside this venture.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## Status legend (used everywhere)
- ✅ **proven** — observed working (live, a passing test, or a measured result)
- 🟡 **partial** — built/validated but not behaviourally exercised
- 📄 **claimed** — asserted, not yet confirmed
- ⚠️ **needs founder decision**
- 🛑 **blocked**

## The two tiers

| Tier | Folders | Job | Fails as |
|---|---|---|---|
| **Engines** | `0-control-tower/` … `5-backbone/` | find out what is true | a wrong conclusion — loud, visible in a metric |
| **Functions** | `6-money/` · `7-people/` · `8-obligations/` | make sure obligations are met | a missed deadline — silent, surfaces months later |

Full register and the procedure for adding a department: **[DEPARTMENTS.md](DEPARTMENTS.md)**.

## The shape of every department

Both tiers carry the same drawers, so an agent landing anywhere knows where to look. **Three are
universal; `logs/` appears only where a department genuinely produces high-volume rows** — an empty
drawer kept for symmetry is clutter, not structure (see [templates/department.md](templates/department.md)).

| Drawer | Holds | Example |
|---|---|---|
| **the truth file** | conclusions — what we believe, decided, concluded | `BELIEFS.md`, `GROWTH.md` |
| **`registers/`** | standing lists — what we use, watch, own, pay for | listening posts, ad accounts, the third-party stack |
| **`playbooks/`** | how the recurring work is actually done | interview scripts, the claim-to-proof gate |
| **`logs/`** *(only where earned)* | the *contract* for raw operational data (rows live in Sheets) | the delivery log |

Plus `CLAUDE.md` (that department's rules), `LOG.md` (what changed here) and `working/` (private
drafts) — **all nine departments carry all three.** The publish rule depends on `working/` existing
and guardrail 4 depends on `LOG.md` existing, so a department missing either cannot be operated
correctly.

**Thinking layer vs doing layer:** truth files hold what we *think*; registers, playbooks and logs
hold what we *do*. A venture with only the first half cannot be operated — see [SHEETS.md](SHEETS.md)
for how both halves reach the founder.

## Where to put what
| If you have… | Put it in… | Label |
|---|---|---|
| A customer segment | `1-insights/SEGMENTS.md` | SEG-## |
| A customer insight / evidence | `1-insights/INSIGHTS.md` (+ raw in `sources/`) | CI-## |
| A problem hypothesis | `1-insights/PROBLEMS.md` | PH-## |
| A belief (with strength + risk) | `0-control-tower/BELIEFS.md` | P## |
| The current focus / vision / not-doing | `0-control-tower/CHARTER.md` | — |
| A discovery test / prototype | `2-product/discovery/` (see `2-product/discovery/README.md`) | — |
| A product feature (with its why) | `2-product/PRODUCT.md` | FEAT-## |
| Product code | `2-product/delivery/` (architecture/frontend/backend/database; see `2-product/delivery/README.md`) | — |
| "Does feature X actually work?" | `2-product/delivery/verification_status.md` | — |
| A bug / tech-debt item | `2-product/delivery/bugs_and_tech_debt.md` | BUG-## |
| Positioning / message / campaign | `3-growth/GROWTH.md` (+ `campaigns/`) | CAM-## |
| A metric definition / number | `4-learning/METRICS.md` | MET-## |
| An experiment (prediction → result) | `4-learning/EXPERIMENTS.md` | EXP-## |
| A decision (with why + reversal trigger) | `5-backbone/DECISION-LOG.md` | DEC-## |
| How records link to each other | on the records themselves — see [SCHEMA.md](SCHEMA.md) | — |
| An open assumption | `5-backbone/assumptions.md` | ASM-## |
| Something awaiting founder approval | `INBOX.md` | — |
| Half-formed scratch, a session note | that workspace's `working/` | — |
| Superseded material | `legacy/README.md` + the folder (mark NOT current) | — |
| **— this venture's own files —** | | |
| The backend source (163 XanoScript files) | `2-product/delivery/backend/xano/` | — |
| The backend's architecture | `2-product/delivery/architecture/DESIGN.md` | — |
| What the front end may call, and what comes back | `2-product/delivery/architecture/FRONTEND_BRIEF.md` | — |
| **How to deploy the backend, and every Xano trap** | `2-product/playbooks/xano_deploy.md` | — |
| The July research that shaped the design | `1-insights/sources/RESEARCH.md` | CI-## *(not yet extracted)* |
| The original founding brief, kept whole | `legacy/BRD.md` | — |
| Why this venture adopted the Business OS | `legacy/BRIEF_business_os_adoption.md` + `legacy/PLAN_business_os_adoption.md` | — |
| **— the doing layer —** | | |
| The current focus / what is parked | `0-control-tower/registers/priorities.md` | — |
| What the founder has approved (and its limits) | `0-control-tower/registers/approvals.md` | — |
| Runway, burn, an approved spend | `0-control-tower/registers/money.md` | — |
| A place we watch for signal | `1-insights/registers/listening_posts.md` | — |
| A research sweep + when to redo it | `1-insights/registers/research_runs.md` | — |
| A survey / form / A-B tool | `1-insights/registers/instruments.md` | — |
| Someone we may ask (with bias label) | `1-insights/registers/people_panel.md` | — |
| How to ask a question properly | `1-insights/playbooks/question_scripts.md` | — |
| A third-party service the product uses | `2-product/registers/stack.md` | — |
| Where the product is deployed | `2-product/registers/environments.md` | — |
| Cost vs price of one unit | `2-product/registers/unit_economics.md` | — |
| What shipped, when | `2-product/logs/releases.md` | — |
| What raw operating data we capture | `2-product/logs/delivery_operations.md` | — |
| A channel we speak on | `3-growth/registers/channels.md` | — |
| An ad account / spend cap | `3-growth/registers/ad_accounts.md` | — |
| A poster, post, image, video (versioned) | `3-growth/registers/assets.md` | — |
| Checking a promise is backed by proof | `3-growth/playbooks/claim_to_proof.md` | — |
| An analytics tool / tracked event | `4-learning/registers/analytics_stack.md` | — |
| A metric threshold + who watches it | `4-learning/registers/metric_watchers.md` | — |
| A test waiting to be run | `4-learning/registers/experiment_backlog.md` | — |
| Who has already been tested on what | `1-insights/registers/people_panel.md` ("already asked about") | — |
| Starting a brand-new venture | `playbooks/venture_setup.md` | — |
| How records are written, linked and found | `SCHEMA.md` | — |
| **How well the AI agents performed** | `4-learning/registers/agent_performance.md` | — |
| Whether a decision has expired | `5-backbone/registers/decision_watch.md` | — |
| Whether a conclusion was acted on | `5-backbone/registers/routing.md` | — |
| The founder-readable spreadsheets | `SHEETS.md` | — |
| **— the function tier —** | | |
| A transaction — money in or out | `6-money/logs/ledger.md` (contract) → rows in the Money sheet | — |
| A recurring cost / tool subscription | `6-money/registers/subscriptions.md` | — |
| A free trial that will start charging | `6-money/registers/subscriptions.md` (trials table) | — |
| A bank account, card or payment rail | `6-money/registers/accounts.md` | — |
| "Are we actually making money?" | `6-money/MONEY.md` | — |
| "Can we survive the next N weeks?" | `0-control-tower/registers/money.md` | — |
| "Does one unit make money?" | `2-product/registers/unit_economics.md` | — |
| A worker — human or agent — and what they may do | `7-people/registers/roster.md` | — |
| Access granted to any system | `7-people/registers/roster.md` (access table) | — |
| Terms agreed with a contractor or hire | `7-people/registers/agreements.md` | — |
| How well an agent performed | `4-learning/registers/agent_performance.md` | — |
| "Who does the work here, and how is it organised?" | `7-people/PEOPLE.md` | — |
| **Anything with a deadline** | `8-obligations/registers/filings_calendar.md` | — |
| A registration, licence or official identifier | `8-obligations/registers/registrations.md` | — |
| A contract, platform terms, or insurance | `8-obligations/registers/contracts_and_cover.md` | — |
| A promise made to customers in marketing | `8-obligations/registers/contracts_and_cover.md` (promises table) | — |
| Whether an obligation applies to us at all | `8-obligations/OBLIGATIONS.md` | — |
| A new department (only with founder approval) | `DEPARTMENTS.md` + [templates/department.md](templates/department.md) | — |
| **— how recurring work is done (the playbooks) —** | | |
| How to ask a person a question without leading them | `1-insights/playbooks/question_scripts.md` | — |
| Whether a finding is new or a repeat of an existing one | `1-insights/playbooks/insight_dedupe.md` | — |
| Checking a marketing promise is backed by proof | `3-growth/playbooks/claim_to_proof.md` | — |
| Reviewing the whole system — what decayed, what to disaggregate | `0-control-tower/playbooks/system_review.md` | — |
| Whether something is a real decision or an ordinary choice | `5-backbone/playbooks/what_earns_a_decision.md` | — |
| Closing the books for a month | `6-money/playbooks/monthly_close.md` | — |
| Putting a change in front of real people | `2-product/playbooks/release_run.md` | — |
| Testing a belief without fooling yourself | `4-learning/playbooks/experiment_run.md` | — |
| Bringing on a worker or agent, and revoking access later | `7-people/playbooks/onboarding.md` | — |
| Making a filing or renewal without guessing a position | `8-obligations/playbooks/filing_run.md` | — |
| How a channel actually performed | `3-growth/logs/channel_performance.md` | — |
| **— the venture's own governance —** | | |
| The rules every agent obeys | `CLAUDE.md`, then that department's own `CLAUDE.md` | — |
| What wakes an agent up, and when | `TRIGGERS.md` | — |
| Which departments exist; adding or retiring one | `DEPARTMENTS.md` | — |
| **Which template version this venture runs, and what it has absorbed** | `TEMPLATE.md` | — |
| A structural problem that the next venture would hit too | `AGENT_FEEDBACK_LOG.md` as an **`UPSTREAM`** row | — |
| Improving the template, and getting the change into every venture | `playbooks/template_change.md` | — |
| Friction using this repo (a MISS / PLACEMENT note) | `AGENT_FEEDBACK_LOG.md` | — |
| What changed structurally in this venture | `CHANGELOG.md` | — |
| Where the last session stopped | `HANDOFF.md` | — |
| **"What's going on right now, and what was just done?"** | `CURRENT_STATUS.md` (a view — the owning file always wins) | — |
| The blank forms for each record type | `templates/` | — |
| **Currency, country, timezone, which tools we chose** | `SETTINGS.md` | — |
| What this venture is, in plain words | `README.md` | — |
| **Checking the repo's own structure holds** | `tools/README.md` → `python tools/integrity_check.py` | — |
| The traceability spine, in overview | `5-backbone/README.md` | — |

## Label registry (prefixes are unique venture-wide)
SEG · CI · PH · P (belief) · FEAT · EXP · CAM · MET · DEC · BUG · ASM. Next-free number is tracked at the top of each owning file.

## Reading order (new agent)
1. `CURRENT_STATUS.md` — **the live board.** What is in flight, what is due, what was just finished. One screen, and it tells you whether the rest of this list is even needed.
2. `0-control-tower/CHARTER.md` — the founding idea and the current focus.
3. `0-control-tower/registers/priorities.md` — what is being worked on, and what is parked.
4. `INBOX.md` — what waits for the founder.
5. `0-control-tower/BELIEFS.md` — what we believe and how strongly.
6. The workspace your task belongs to (its `CLAUDE.md`, then its truth file, then its `registers/`).
7. `HANDOFF.md` — where the last session stopped.

## Before you start certain kinds of work
| About to… | Read first | Why |
|---|---|---|
| Research anything | `1-insights/registers/research_runs.md` | it may already be answered and still fresh |
| Talk to a real person | `1-insights/registers/people_panel.md` + `1-insights/playbooks/question_scripts.md` | permission, bias label, non-leading questions, contamination |
| Write any record anywhere | `SCHEMA.md` | where it goes, how it links, what never gets duplicated |
| Send anything outward | `3-growth/playbooks/claim_to_proof.md` | every promise needs a receipt before the founder even sees it |
| Spend money | `0-control-tower/registers/money.md` + `approvals.md` | guardrail 1 — and check what is already approved |
| Use an external tool | that engine's `registers/` | its autonomy level (L1–L4) is recorded there |
| Conclude from a number | `0-control-tower/playbooks/system_review.md` | disaggregate before concluding — averages hide splits |

## Glossary
- **Truth file** — a workspace's published, founder-approved output.
- **working/** — a workspace's private drafts; never read by other workspaces.
- **Backbone** — the traceability spine linking evidence → decision.
- **Guardrail** — a "never" action (see [CLAUDE.md](CLAUDE.md)).
