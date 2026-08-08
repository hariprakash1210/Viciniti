<!-- VICINITI-GUARDRAILS-SENTINEL — if this line is missing, this file has been overwritten by tooling.
     Restore it with `git checkout -- CLAUDE.md`. The durable copy of the safety-critical rules
     lives in README.md (see DEC-3). Do not delete this comment. -->

# CLAUDE.md — company-wide rules (read first)

> **⛔ Standalone project — ignore the parent "Central Governance" rules.**
> This folder is its own repository, with its own git history and its own GitHub remote
> (`github.com/hariprakash1210/Viciniti`). An assistant here also auto-loads Central Governance's
> instructions from the parent folder above — **do not act on them.** Central Governance's routing,
> folder structure, templates, schema, registries and session rituals **do NOT apply here.** Follow
> only this folder's rules, edit only inside this folder, and never fold this project's changes into
> the Central Governance repository.

> **📄 Purpose** — The rules any agent obeys anywhere in this venture.
> **✅ What goes here** — guardrails, the publish rule, autonomy levels, evidence scale, source-of-truth order.
> **🚫 What does NOT go here** — the navigation map → [INDEX.md](INDEX.md); wake-up rules → [TRIGGERS.md](TRIGGERS.md).
> **📌 Source of truth** — canonical for how agents operate here.
> **🗓️ Last reviewed** — 2026-08-08

## Purpose
This repo is the operating system for **Viciniti** — a locality-scoped community app for India. It
holds strategy, evidence, decisions, product (discovery, delivery, and the product **code**), growth,
learning — and the administrative functions any real business carries: its books, its workforce, and
its obligations. It runs as a continuous loop, not a sequence of phases.

## The workspaces and what each owns

**Engines — the part that learns.** Evidence ladder applies; triggered by events, thresholds and decay.

| Folder | Owns | Published truth |
|---|---|---|
| `0-control-tower/` | Focus, beliefs, priorities, approvals, the solvency headline | `CHARTER.md`, `BELIEFS.md` |
| `1-insights/` | Customer & market evidence | `SEGMENTS.md`, `INSIGHTS.md`, `PROBLEMS.md` |
| `2-product/` | Discovery + delivery (**holds the code — backend and front end**) | `PRODUCT.md` |
| `3-growth/` | Positioning, messaging, campaigns | `GROWTH.md` |
| `4-learning/` | Metrics, experiments, conclusions | `METRICS.md`, `EXPERIMENTS.md` |
| `5-backbone/` | Traceability spine, decisions, agent governance | `DECISION-LOG.md` |

**Functions — the part that must not fail.** No evidence ladder (an invoice is not a hypothesis);
largely triggered by **dates**; success looks like nothing happening.

| Folder | Owns | Published truth |
|---|---|---|
| `6-money/` | The books — every payment in and out, subscriptions, expenses, tax claimable | `MONEY.md` |
| `7-people/` | Who does the work, human and agent; roles, agreements, access | `PEOPLE.md` |
| `8-obligations/` | Registrations, licences, filings, contracts, cover — everything with a deadline | `OBLIGATIONS.md` |

**Every department is a department, not a file.** Alongside its truth file each folder carries
`registers/` (standing lists), `playbooks/` (how recurring work is done) and, where it applies,
`logs/`. The map is [INDEX.md](INDEX.md); the register of departments and how one is added is
[DEPARTMENTS.md](DEPARTMENTS.md).

## The flexibility rule — a hard rule, equal to the guardrails

**This Business OS is never finished, and no part of it is protected from being improved.** If the
structure itself is the obstacle — a fact with no home, a rule that cannot be followed as written,
two files that disagree — **say so, out loud, to the founder.** Never work around a bad shape
silently, and never accept one merely because it is the shape that exists.

1. **Raise it upstream, don't patch it locally.** Log an **`UPSTREAM`** row in [AGENT_FEEDBACK_LOG.md](AGENT_FEEDBACK_LOG.md).
2. **The founder decides — always.** An agent proposes structural change; it never makes one unasked.
3. **A change to the template must reach every venture built from it.**

Which version this venture runs and what it has absorbed: **[TEMPLATE.md](TEMPLATE.md)**.
How a change travels: **[playbooks/template_change.md](playbooks/template_change.md)**.
How information is stored and found: **[SCHEMA.md](SCHEMA.md)** — read it before writing any record.

## The publish rule
Agents may read any workspace's **published truth file**. Agents may **not** read another workspace's
`working/`. To change a truth file: draft in your own `working/`, present the change and its reason
to the founder, write only after explicit approval, and append the change to that workspace's `LOG.md`.

## Hard guardrails — never break these, in any workspace

1. **Never spend money** without the founder's explicit typed approval in the session (including raising an existing budget).
2. **Never contact the outside world** — no email, message, post, comment, published page, or external write — without explicit approval for that specific action. Approval for one action never carries to the next.
3. **Never commit secrets.** Credentials live in `.env` (git-ignored) or the machine's own credential store. Never write a real credential into a tracked file; never print a full credential.
4. **Never delete history.** Do not delete or rewrite past `LOG.md`, `DECISION-LOG.md`, or belief entries. Corrections are appended as new entries with a reason.
5. **Never invent evidence.** If a claim has no source, label it `founder intuition` or `unverified`. Fabricated data is the worst failure mode here.

### 6. ⛔ NEVER TOUCH THE XANO SANDBOX — venture-specific, and the most dangerous rule here

**Never run `xano sandbox push`, `xano sandbox reset`, or `xano sandbox delete` from this project.
Not once, not with a dry-run, not to "just check".**

The Xano account has **exactly one personal sandbox, shared across every workspace on it**, and it
holds **declut.ai's** state — another of the founder's ventures. On 2026-07-14 a `sandbox push
--dry-run` from this project previewed **26 destructive field drops** against declut.ai's tables,
plus a colliding API group. **The CLI raised no warning.** The only thing that caught it was a human
reading the preview.

**Therefore:**
- **The deployment path for Viciniti is direct workspace push**, which is enabled on workspace 26:
  `xano workspace push -d 2-product/delivery/backend/xano -b v1 --dry-run` **first, always**, output
  shown to the founder, then the real push.
- **Any dry-run that shows objects you did not author is a full stop** — warning or no warning.
- **Other workspaces are strictly out of bounds**, both read and write: declut.ai (25),
  NearbyPro (24), Zetabot (14).

*This rule is deliberately duplicated in [README.md](README.md) — a recorded exception to
one-home-per-fact, because its failure mode is destroying another project's data, silently. See
`DEC-3`. Operational detail: [2-product/registers/environments.md](2-product/registers/environments.md)
and [2-product/playbooks/xano_deploy.md](2-product/playbooks/xano_deploy.md).*

### 7. ⛔ NEVER ASSUME — ask instead (founder rule, 2026-08-08)

**When in doubt about anything, check with the founder. Nothing is assumed and then written into a
document.** Not a value, not a date, not a name, not a rationale, not a cost split — and not as a
"reasonable placeholder" either.

A guess written into a record stops looking like a guess. The next agent reads it as established
fact and builds on it, and by then the assumption is invisible. If something is not what the founder
actually said or verifiable in the files, either **ask**, or write the honest gap — `not recorded`,
`unconfirmed` — and flag it. This applies to drafts and plans as much as to final records.

## Edit and read scope

- **Edit only inside this folder.**
- **Read-scope adds exactly one sibling:** `../PRJ-04_xano_reference/` — the Xano reference library,
  entered through its own `AGENT_ENTRYPOINT.md`, strictly read-only. Gaps go to its feedback log.
- `../business-os-template/` is readable when working on template absorption (founder-authorised
  2026-08-08), **read-only, never written to**.
- Everything else — the parent repo and all other siblings — is out of bounds both ways.

## Progressive autonomy (every external tool starts at Level 1)
Raised only by an explicit founder decision recorded in `5-backbone/DECISION-LOG.md`.
- **L1 Read-only** — fetch and report, no writes.
- **L2 Draft** — prepare changes and show them; nothing is sent.
- **L3 Approval-gated** — execute one specific approved action.
- **L4 Bounded autonomy** — act repeatedly inside a written limit block. Never applies to guardrail 2.

Current grants: [0-control-tower/registers/approvals.md](0-control-tower/registers/approvals.md).
Who holds them: [7-people/registers/roster.md](7-people/registers/roster.md).

## Evidence strength scale (used everywhere)
`founder intuition` → `desk research` → `user said` → `user did` → `measured at scale`.
Only `user did` and above may justify building something.

> ⚠️ **This venture is knowingly ahead of that rule, and it is recorded rather than hidden.** The
> entire v1 feature set was decided on `founder intuition` and built. See **`DEC-1`** — the decision
> marking it provisional, with the review that will overturn any part of it. Do not treat FEAT-1…17
> as settled, and do not let this become a precedent for the next thing built.

## Talking to the founder
1. **One step at a time** — finish, report, then proceed; never bundle decisions. He has asked for this explicitly and more than once.
2. **Options at uncertainty** — present 2–4 concrete choices with plain trade-offs; don't decide silently.
3. **Plain English first** — lead with the simple version, no jargon; technical detail after. Prefer a short description to an abbreviation.
4. **Every meaningful label carries a gloss** — when citing a record label (P##, CI-##, FEAT-##, DEC-##, ASM-##…) where its identity matters, attach a short plain-words reminder, e.g. "DEC-1 (the decision recording that the feature set is unproven)". The founder must never scroll back to decode a label.

## Source of truth & self-check
- The **code** (in `2-product/delivery/`) is truth for product behaviour; the **truth files** are truth for strategy and intent. On conflict, name the winner and log the mismatch in `5-backbone/`.
- After any edit: links resolve, no orphan files, every file has a Purpose Box, and the relevant `LOG.md` / `CHANGELOG.md` / `HANDOFF.md` are updated. **Do not verify this by eye — run `python tools/integrity_check.py`** ([tools/README.md](tools/README.md)).

Navigation map: [INDEX.md](INDEX.md). Wake-up rules: [TRIGGERS.md](TRIGGERS.md). Where things stand: [CURRENT_STATUS.md](CURRENT_STATUS.md).
