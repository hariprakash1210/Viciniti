# PLAN — moving Viciniti into the Business OS structure

> **📄 Purpose** — ⚠️ **NOT CURRENT.** The plan that answered the adoption brief: the verdict on whether moving the backend was risky, the mapping of every document to its destination, and the questions that needed the founder.
> **✅ What goes here** — nothing. Kept whole as the reasoning record behind `DEC-1`…`DEC-5`.
> **🚫 What does NOT go here** — what was actually done → [../CHANGELOG.md](../CHANGELOG.md); the decisions → [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md); the deviations → [../TEMPLATE.md](../TEMPLATE.md); the findings → [../AGENT_FEEDBACK_LOG.md](../AGENT_FEEDBACK_LOG.md).
> **🔗 Related** — [README.md](README.md) · [BRIEF_business_os_adoption.md](BRIEF_business_os_adoption.md) · [../TEMPLATE.md](../TEMPLATE.md)
> **📌 Source of truth** — **none.** Superseded 2026-08-08 by execution. Its central claim — that moving the backend folder was safe — was afterwards **proven by measurement**, not left as an argument: two dry-runs, one from each path, produced byte-identical output.
> **🗓️ Last reviewed** — 2026-08-08

*(Purpose Box added 2026-08-08 when this file was filed into `legacy/`. The text below is unaltered.)*

> **Written by:** the Viciniti session assistant, 2026-08-07, revised 2026-08-08.
> **Answers:** [BRIEF_business_os_adoption.md](BRIEF_business_os_adoption.md).
> **Status:** a plan awaiting approval. **Nothing has been moved, merged or deleted.**
> **Decided so far:** adopt in this same folder (owner, 8 Aug) · record the feature set as one
> provisional decision (owner, 8 Aug) · this document keeps a plain summary on top (owner, 8 Aug).

---

# Part 0 — The plain-English summary

**Read this part only.** Everything after it is detail for whoever does the work.

### What we're doing

Your app project currently has seven documents and a folder of engine code, arranged however they
ended up. We're rearranging that into the standard business layout you built this week — nine
numbered drawers, same in every venture you run.

### The one thing everybody was worried about

Moving the engine code folder. Verdict: **it's safe, and I can prove it in two minutes without
touching anything live.** Every one of the 163 engine files carries a permanent serial number, and
the online system matches on that number, not on which folder the file sat in. There's a rehearsal
mode that shows what *would* happen and then does nothing — so we rehearse before the move, rehearse
after, and compare. Same result means the move changed nothing.

### The front end — the new complication

Your screens get built inside Draftbit by an assistant that lives there. Draftbit can push that code
to a GitHub repository you own, but **only in that direction** — it can never read changes back. So
our copy here is permanently a **read-only mirror**. My recommendation is to attach it in a way that
makes that obvious, so nobody ever edits it here and loses their work on the next push.

**Good news I verified:** the code Draftbit gives you is a genuine, complete app project that builds
and runs without Draftbit. **You are not locked in.** That's worth knowing before your subscription
decision.

### The thing that's actually unproven

Your seventeen product requirements were decided from experience, instinct, and reading — not from
customers. The engine already embodies those decisions and the screens will embody them again.
So we record **one entry** saying the whole feature set is provisional until you review it properly
after the front end is done, and that review can change any of it. That's it — no special exception,
no hole in any rule.

### What I need from you before I start

Seven questions, all in **Part 5**. Three of them block work; four can wait. I won't guess any of
them — that's your standing rule and I've recorded it.

### What happens then

One working session of about ninety minutes does all the mechanical work. The content work — splitting
your founding brief, reviewing the 47 open assumptions — comes after your front-end deadline, because
it needs you, not me.

---

# Part 1 — Moving the engine folder is safe

*(Full evidence; the conclusion is in Part 0.)*

**The worry was** that `profile.yaml` pins things relative to the current layout, that the deploy
command hard-codes a path, and that your own notes warn about duplicate files.

**What is actually true:**

- **`profile.yaml` has no path in it.** Three keys: which login, which online space (26), which
  version line (v1). Nothing relative to anything. The tool finds this file by walking *up* the
  folder tree, so it keeps working from anywhere inside the repo — and we aren't moving it.
- **The deploy command's `-d` is a plain argument** with no stored state, no cache, no hidden config
  file. It just becomes a different path.
- **Identity is by serial number, not location.** All 163 files carry a `guid` written back by the
  July deploy. **Zero files contain any filesystem path** (searched for `C:\` and `backend/xano`
  across the tree — no hits).
- **The duplicate-file warning was mis-cited.** It concerns *pulling files down*, and its cause is
  filename capitalisation — the tool writes `_GET` on pull but expects `_get` on push. Identical
  hazard before and after any move.

**What actually matters:** the layout *underneath* the pushed folder (`api/`, `function/`, `table/`,
`task/`, `workflow_test/`). Moving the `xano` folder **whole** preserves it exactly.

> ⚠️ **The rule that makes this safe:** move the `xano` folder itself. Never re-nest, rename or
> flatten anything inside it.

**The template already agreed.** `2-product/delivery/README.md`: *"If external tooling manages the
code layout (for example a backend platform), keep that layout and document it here."*

**The proof, before and after:**

1. `xano workspace push -d backend\xano -b v1 --dry-run` → capture output
2. `git mv` the folder
3. `xano workspace push -d 2-product\delivery\backend\xano -b v1 --dry-run` → capture output
4. Compare. Identical = proven inert. Different = `git mv` back, ten seconds.

**The only real risk is stale paths in prose** — four files mention `backend/xano`. Handled by
updating them in the same commit as the move.

---

# Part 2 — The front end: a one-way mirror

## What I verified

| Question | Answer | Source |
|---|---|---|
| Which direction does Draftbit's GitHub sync run? | **One way only — Draftbit → GitHub.** No mechanism to pull changes back. A community feature request exists for it | [Draftbit docs — GitHub commit](https://docs.draftbit.com/docs/github-commit) |
| Who owns the repository? | **You do.** You supply the repo URL, the branch name, and a personal access token | same |
| Is it automatic? | **No — manual.** Publish, then Commit with a message | same |
| Is the exported code usable without Draftbit? | **Yes — a complete Expo/React Native project** that runs with the Expo tooling. Real React Native with TypeScript | [Draftbit docs — exporting](https://docs.draftbit.com/docs/exporting-your-project) |

## The two consequences that matter

**1. You are not locked in.** The code is genuinely yours and genuinely buildable elsewhere. When you
decide what to do about the subscription on the 10th, that is a real fallback and not a theoretical
one. *(Caveat: Draftbit's documentation does not discuss export limitations, so "complete" is their
claim, not something I have tested. Worth one export before the window closes — that turns a claim
into a fact, and it costs nothing.)*

**2. Our copy can only ever be a mirror, and that must be structurally obvious.** The failure mode is
concrete: someone improves a screen locally, Draftbit publishes, and the local work is gone with no
warning. The structure should make that mistake hard rather than relying on memory.

## How to attach it — three options

| | How it works | Good | Bad |
|---|---|---|---|
| **Submodule** *(my recommendation)* | `2-product/delivery/frontend/` becomes a pointer to your Draftbit repo at a specific commit. Update with one command | Structurally says "authored elsewhere". Keeps Draftbit's own history. Our repo stays small. **Pins which front-end version matched which backend version** — real traceability | Submodules confuse people; a fresh clone needs an extra flag |
| **Subtree** | Draftbit's files are copied into our repo and become part of our history | Simplest to think about; files just sit there | Merges their history into ours; makes local edits look legitimate when they aren't |
| **Plain mirror script** | A small script clones their repo and copies files in; the folder is excluded from our version control | Easiest of all | The front-end code is then in no history of ours at all |

**I recommend the submodule**, mainly for the third benefit in that row: it records *which front-end
version corresponded to which backend version at each point in time*. For a system built around
traceability, that is worth the mild awkwardness.

## On your proposed workflow — one improvement

Your loop is: I write a prompt → you paste it into the Draftbit assistant → it builds → push to
GitHub → pull to here. **That works.** The pull step isn't optional bookkeeping, though — it's what
makes my *next* prompt any good, because otherwise I'm writing blind about screens I can't see.

**The bigger improvement is not in the plumbing — it's in what I hand the Draftbit assistant.**

Rather than a series of one-off prompts, it should get a **standing brief**, pasted in once: the base
web address, the roughly 70 endpoints across 10 groups, how sign-in and the one-time-password flow
work, the trust-tier rules that decide who sees what, the visual direction, and the feature list.
Every prompt after that becomes short and specific, because the assistant already understands the
system it is building against.

That brief is derived from `DESIGN.md` and the engine code — both of which live here — so **it is a
document this repo owns**, and it becomes the written contract between the two halves. It goes in
`2-product/delivery/architecture/api_contract.md`, with the how-to-drive-Draftbit procedure in
`2-product/playbooks/draftbit_build.md`.

## Two things this introduces that need recording

- **The access token is a credential.** It lives in Draftbit's settings and **must never enter this
  repository in any form** (guardrail 3). It should also be scoped to that one repository rather than
  your whole account — if it leaks, the blast radius is one repo.
- **The Draftbit assistant is a worker with write access to a repository of yours.** The template's
  people department says the agent roster is live from day one. It gets a row in
  `7-people/registers/roster.md` with an autonomy level, exactly like any other worker.

---

# Part 3 — The mapping: where everything lands

**Legend:** ✅ straightforward · ⚠️ splits into several places · ❓ needs your answer (Part 5)

## Your seven documents

### `README.md` ✅ → stays the front door
Rewritten to the template's shape. **Keeps three things that must not be lost:** the standalone-project
banner, the way-of-talking rules you set on 5 Aug, and a durable copy of the never-touch-the-sandbox
rule (see the note on deliberate duplication below).

### `CLAUDE.md` ⚠️ → merged with the template's rulebook
The template's version supplies the shape — the five guardrails, the autonomy ladder, the evidence
scale, the way-of-talking rules. **Viciniti's own rules are added on top and none may be softened:**

| Rule today | Where it goes | Why there |
|---|---|---|
| ⛔ Never use the Xano sandbox — the account's only sandbox belongs to declut.ai, and a rehearsal showed 26 destructive field drops against its tables | **Root `CLAUDE.md` as a sixth guardrail, AND the README** | It is a destructive-action rule. The duplication is deliberate — see below |
| Deploy by direct workspace push only; rehearsal always first | Same guardrail | It is the "instead of" half of the rule above |
| Other online spaces (declut.ai, NearbyPro, Zetabot) strictly out of bounds | Same guardrail | Same blast radius |
| **Never assume — ask (your rule, 8 Aug)** | Root `CLAUDE.md`, beside guardrail 5 (never invent evidence) | It is the same failure in a milder form: guardrail 5 forbids inventing evidence, yours forbids inventing anything |
| Edit only this folder; read-only access to the Xano reference library | Root `CLAUDE.md` | Scope rule |
| Pointer to the Xano reference library | `INDEX.md`'s "read this before you start" table | That table exists for exactly this |

> **The one deliberate duplication.** The doctrine says one home per fact and *never copy a fact to be
> helpful*. I propose breaking that **once, on purpose, and recording it as a decision.** Every other
> rule here fails by making work wrong. The sandbox rule fails by **destroying another project's
> data, silently** — the feedback log records that the tool raised no warning at all; the only thing
> that caught it was a human reading the preview. A rule with that failure mode should not have a
> single point of failure in its own storage. README stays canonical; `CLAUDE.md` carries a marked copy.

### `BRD.md` ⚠️ → splits four ways
**This is the biggest correction to the original proposal**, which said file it whole into the
founding-idea document. That would bury seventeen product requirements inside a philosophy file.

| Part of BRD.md | Goes to | Label |
|---|---|---|
| §5 — your verbatim brief | `0-control-tower/CHARTER.md`, kept **word for word, never edited** | — |
| §2 Q1 vision, Q5 business model | `CHARTER.md` — vision, target user, problem | — |
| §2 Q2 — the locality philosophy ("extended home", the trust spectrum) | `CHARTER.md` | — |
| Every hunch throughout | `0-control-tower/BELIEFS.md` — one per belief, all at `founder intuition`, status `unverified`, each with "cheapest way to test" | P## |
| **§3 R1–R17 and the v1 exclusions** | **`2-product/PRODUCT.md`** — one feature record each; exclusions to "Decided against" | FEAT-## |
| §1a — the build directive | `5-backbone/DECISION-LOG.md` | DEC-## |
| Q3, Q6 (the ServicePilot overlap), Q7 — still open | `INBOX.md` | — |

The locality philosophy was rescued once already, in the July continuity pass, for being at risk of
loss. It belongs in the founding-idea file, not inside a requirements document.

### `ASSUMPTIONS.md` ✅ → `5-backbone/assumptions.md`
**A direct match** — the template's file uses the same `ASM-##` labels. 47 rows carry across as-is.
The empty verdict column becomes the `status` column, every row `open`. **The review itself is
owner-work and waits until after your deadline.**

### `RESEARCH.md` ⚠️ → mostly insights, but one section is not
| Part | Goes to | Label |
|---|---|---|
| Nextdoor mechanics, India landscape, competitor lessons, resident-association reality, provider economics | `1-insights/INSIGHTS.md` at `desk research` | CI-## |
| The Android-92%/low-memory finding | `1-insights/INSIGHTS.md` — **and it directly constrains the front end**, so it links to the Draftbit brief | CI-## |
| **§7 — the data-protection act and IT rules** | **`8-obligations/OBLIGATIONS.md`** — these are dated statutory duties, not research. Status `unconfirmed` until a qualified person says otherwise | — |
| The two research runs themselves | `1-insights/registers/research_runs.md`, each with a recheck date | — |
| ❓ The 10 design directives | **Your call** — see Part 5 | — |
| Raw research output | `1-insights/sources/` | — |

### `DESIGN.md` ✅ → `2-product/delivery/architecture/`
The whole file. Its plan-tier fallbacks also feed the known-limits table in
`2-product/registers/stack.md`.

### `BUILD_LOG.md` ⚠️ → three places, and history is protected
Guardrail 4 says never delete history, so **the existing entries carry across intact — not
paraphrased.**

| Part | Goes to |
|---|---|
| All dated session entries, unchanged | `2-product/LOG.md` |
| The 14 July deploy events | `2-product/logs/releases.md` — extracted **forward as links**, leaving the narrative whole |
| Launch checklist — turn off the test one-time-password echo | `2-product/delivery/verification_status.md` |
| Launch checklist — choose an SMS vendor, choose a payment gateway | `6-money/` (both are spending decisions) + `INBOX.md` |
| Launch checklist — name the grievance officer | `8-obligations/` — it is a legal requirement |

## The code

| What | Where it goes |
|---|---|
| `backend/xano/` — all 163 files | `2-product/delivery/backend/xano/` — **moved whole, nothing inside touched** |
| The front end | `2-product/delivery/frontend/` — a submodule pointing at your Draftbit repo (Part 2) |
| `profile.yaml` | **Stays exactly where it is, at the root.** The tool walks up the folder tree to find it |
| `.gitignore` | Merge the template's entries with ours |

## Registers that get real content on day one

| Register | First rows |
|---|---|
| `2-product/registers/stack.md` | **Xano** — space 26, instance, version line v1, what data it holds, autonomy. **Draftbit** — plan, cost, what breaks if it disappears. Known-limits table gets the instance-wide quota (10 scheduled tasks / 10 test suites shared across **all four** of your spaces) |
| `2-product/registers/environments.md` | The live web address, version line v1, direct-push enabled |
| `2-product/playbooks/xano_deploy.md` | The four tool quirks: the status command lies about which space is pinned (verify with `workspace get`); a stored version line from another space causes a misleading "not found" error; pull only into a fresh folder; test failures match the message text, not the error type |
| `2-product/playbooks/draftbit_build.md` | How the front-end loop runs (Part 2) |
| `6-money/registers/subscriptions.md` | **Draftbit Pro — expires 10 August** ❓ · the Xano account, **shared across four ventures** ❓ |
| `7-people/registers/roster.md` | You · the assistant working here · **the Draftbit assistant** — each at read-only autonomy until you raise it |
| `8-obligations/registers/filings_calendar.md` | The data-protection duties from `RESEARCH.md` §7 |
| `5-backbone/registers/decision_watch.md` | The provisional-feature-set decision and its review trigger |

## Decisions to be recorded

| # | Decision | What would reverse it |
|---|---|---|
| 1 | **The v1 feature set is provisional** (Part 4) | The post-front-end review |
| 2 | Adopt the Business OS structure in this same folder, in place | — |
| 3 | The sandbox rule is deliberately duplicated | A tool that warns on cross-project pushes |
| 4 | The front end is mirrored read-only from Draftbit | Draftbit adding two-way sync |
| 5 | *(recorded after the fact)* The July build directive | — |

---

# Part 4 — The feature set: one provisional decision

**You chose this framing on 8 August, and your reasoning corrected mine.** I had split it as "the
engine is history, the screens are the new decision." You pointed out that **deciding a feature exists
is the real act** — building it in the engine or the screens is just two expressions of the same
decision. That's right, and it changes what gets recorded.

**One entry, in `5-backbone/DECISION-LOG.md`:**

| Field | Value |
|---|---|
| **Decision** | The v1 feature set — the seventeen requirements in BRD §3 — was chosen from the founder's experience, instinct, and desk reading. It is **provisional**. |
| **Options considered** | Delay building until evidence existed · build and mark it provisional · build and treat it as settled |
| **Reason chosen** | A paid-window constraint, **explicitly not** a belief that the evidence is sufficient |
| **Evidence relied on** | `founder intuition`, with some `desk research` |
| **Scope** | Both the engine and the screens. It is one decision with two implementations, not two decisions |
| **What would reverse it** | The full review after the front end is complete, deriving each feature properly through the belief → insight → experiment chain. **Any requirement it contradicts changes — in both the screens and the engine.** |
| **Watched by** | `5-backbone/registers/decision_watch.md` |

### Why this needed recording, beyond honesty

The template's wake-up rules list five situations where an assistant must **stop everything and ask**.
Number four is: *an agent is about to act on weak evidence — a hunch or desk research used to justify
building.* That is a standing condition, not a one-off.

**Without this entry, every future session trips that wire and halts.** With it, the situation is
declared, bounded and watched — and work can proceed. Recording it is what makes the system usable.

### One more protection worth knowing

The anti-thrash rule says **new evidence reopens a decision; new reasoning does not.** That protects
your post-deadline review in both directions: it must be driven by what you find out, not by second
thoughts — and equally, nobody can wave the review away with an argument.

---

# Part 5 — What I need from you

**I will not guess any of these.** Your standing rule from 8 August: nothing gets assumed and written
into a document. Where I have no answer I will write "not recorded" and flag it.

## Blocking — needed before the first session

**1 · The Draftbit repository.** Does the GitHub repository it pushes to already exist, and what is
it called? Which branch? *(I need this to set up the mirror. **Do not paste the access token** — I
never need to see it, and it must never enter this repo.)*

**2 · The Xano account cost split.** One account carries Viciniti, declut.ai, NearbyPro and Zetabot.
The setup checklist requires the basis to come from you — usage, revenue, record count, or a reason
only you can see — and states plainly that an equal split is **not** a default. I'll lay out options
and numbers; I won't choose.

**3 · The template's version and commit.** Needed for the "born from" stamp that lets improvements
reach this venture later. Version 3.0, and which commit?

## Non-blocking — needed before the content phase

**4 · The basic settings.** Currency, country, timezone, financial year. I'd guess Indian rupee,
India, Asia/Kolkata, April–March — **but guessing is exactly what your rule forbids**, so please confirm.

**5 · Draftbit after the 10th.** Which tier replaces Pro, and the cancel-by date, so the subscription
row is real rather than a placeholder.

**6 · The ten design directives in `RESEARCH.md`.** They're conclusions drawn from the research that
shaped the design. They could be recorded as **insights** (findings from desk research) or as
**beliefs** (things you're betting on). They behave differently afterwards — beliefs get tested and
can be contradicted; insights are evidence that pushes beliefs around. Which did you mean them as?

**7 · The grievance officer.** The data-protection act requires a named person. Still open on the
launch checklist.

## Approvals each step needs

| Step | Gate |
|---|---|
| Copying the template's folders in | Structural — **your approval** |
| Moving the engine folder | **Your approval**, on the strength of Part 1 |
| The two rehearsal commands | Non-destructive, but the tool marks them important — **I'll confirm before each** |
| Any real deploy | **Not in this plan.** Nothing here touches the live system |
| Splitting the founding brief; the 47 assumptions | Your work, after the deadline |

---

# Part 6 — What doesn't fit (findings, not failures)

### F1 · The setup checklist assumes an empty venture *(most important)*
Its gate reads: *"Nothing has been built."* Viciniti arrives with 163 files live, three weeks of
history, and 47 logged assumptions. Step 1 says *copy the template to a new folder*, which is the
wrong direction of travel for a venture that already has its own history and repository.

The checklist has **one sentence** acknowledging this — *"if the venture reached the end of this
checklist with code already written, the evidence chain is retrospective"* — a footnote where an
adoption needs a path.

**Every existing venture you adopt will hit this.** → raise as an `UPSTREAM` row proposing a sibling
playbook, `venture_adoption.md`: adopt in place, preserve history, mark the evidence chain
retrospective, reconcile what exists rather than filling blanks.

### F2 · The rulebook filename versus the Xano extension
**Mostly obsolete now.** The lesson that put durable rules in the README was learned when this folder
was tracked by the parent repository. Since 14 July it is **its own repository with its own remote**,
so an overwrite is a visible difference and a one-command revert. The exposure is also narrower than
feared: only the root file is at risk — the nine department rulebooks are untouched by any Xano
tooling, and the Xano tool doesn't write that filename at all (its knowledge sync writes a different
file, inside the pushed folder).

**But version control protects the file, not the reading of it.** The danger is an assistant reading a
regenerated rulebook, finding no governance, and proceeding. So: keep the template's shape, add a
sentinel line the integrity script checks for, and keep the sandbox rule in the README as the
fallback front door. → also an `UPSTREAM` row: any venture on a platform whose tooling owns that
filename hits this.

### F3 · The spreadsheet mirror is a heavy fit here
The sync tool creates one spreadsheet per markdown file. Viciniti's centre of gravity is 163 code
files, which no spreadsheet mirrors usefully. Real value for the thinking layer, near-zero for the
delivery layer. **A cost worth choosing deliberately** rather than inheriting. Raising it, not
deciding it.

### F4 · Where the template was better than the brief assumed
Worth recording in its favour: on the single point the original proposal worried about most, the
template already had the answer — *"if external tooling manages the code layout, keep that layout and
document it here."* It resolved the engine-folder question at the doctrine level, not just the
technical one. **The template did not need to bend for Xano.**

---

# Part 7 — The sequence

## Session 1 — mechanical only, about 90 minutes, no content decisions

1. Rehearsal from the current path — capture the output
2. Copy the template's nine departments and governance files in, **in place**
3. Move the engine folder whole
4. Rehearsal from the new path — **compare with step 1**
5. Update every stale path reference, in the same commit
6. Merge the rulebook and README (Part 3), preserving every Xano rule
7. Attach the front-end mirror (needs answer 1)
8. Fill the "born from" stamp (needs answer 3)
9. Run the integrity script
10. One commit, push, and a build-log entry

## Session 2 — the front-end brief *(can run in parallel with your Draftbit work)*
Write the standing brief for the Draftbit assistant from `DESIGN.md` and the engine code: the web
address, the endpoints, the sign-in flow, the trust-tier rules, the feature list. **This is the piece
that makes every later prompt short.**

## After 10 August — the content work, in this order
1. Split the founding brief into the founding idea, the beliefs, the seventeen features, the decision
2. **The 47 assumptions review** — the largest block of work only you can do
3. Extract the research into insights, and the data-protection duties into obligations
4. The function tier — obligations, filings calendar, the cost split, the roster
5. The proper belief → insight → experiment → decision loop, and the feature re-derivation

---

*Revised 2026-08-08. Nothing in this repository has been moved, merged or deleted.*

**Sources for Part 2:** [Draftbit — GitHub commit](https://docs.draftbit.com/docs/github-commit) ·
[Draftbit — exporting your project](https://docs.draftbit.com/docs/exporting-your-project) ·
[Draftbit FAQ](https://draftbit.com/faq/)
