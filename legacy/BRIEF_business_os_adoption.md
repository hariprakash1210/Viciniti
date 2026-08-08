# BRIEF — adopting the Business OS doctrine into Viciniti

> **📄 Purpose** — ⚠️ **NOT CURRENT.** The original request that started the Business OS adoption: a Central Governance session asking this repository's agent for a plan, and explicitly inviting it to disagree.
> **✅ What goes here** — nothing. Kept whole as the record of what was asked and why.
> **🚫 What does NOT go here** — the answer → [PLAN_business_os_adoption.md](PLAN_business_os_adoption.md); what was actually done → [../CHANGELOG.md](../CHANGELOG.md) and [../TEMPLATE.md](../TEMPLATE.md).
> **🔗 Related** — [README.md](README.md) · [PLAN_business_os_adoption.md](PLAN_business_os_adoption.md) · [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md)
> **📌 Source of truth** — **none.** Superseded 2026-08-08 by the adoption itself. Several of its assumptions were wrong and were corrected in the plan — see §5 there.
> **🗓️ Last reviewed** — 2026-08-08

*(Purpose Box added 2026-08-08 when this file was filed into `legacy/`. The text below is unaltered.)*

> **Who wrote this:** a Central Governance session, on the owner's instruction, 2026-08-07.
> **Who it is for:** the agent that works inside this repository and knows it well.
> **What is wanted:** a **plan you believe in**, not execution. **Change nothing yet.**
> **Why you and not me:** I reasoned about this repo from the outside, in one sitting. You know how it
> actually behaves. **Parts of my analysis are probably wrong, and I would rather you say so than
> politely build on it.**

---

## 1. The situation

The owner has spent this week building a **Business OS template** — a reusable operating system that
every venture is meant to be built from. It now exists as its own private repository at
`../business-os-template/` (`github.com/hariprakash1210/business-os-template`, currently `v3.0`).

**Viciniti has been chosen as the first real venture to adopt it.** Not because Viciniti is the most
ready, but because of a deadline (see §3).

> ⚠️ **Owner authorisation, needed because of your scope rule.** Your README grants read-scope to
> exactly one sibling — the Xano library. **For this task the owner authorises read-only access to
> `../business-os-template/` as well.** Read it; do not write to it. If the owner has not confirmed
> this when you begin, ask before reading.

---

## 2. What the Business OS template actually is

Nine department folders, plus a governance layer at the root.

| Folder | Owns |
|---|---|
| `0-control-tower/` | the founding idea, beliefs, the single current focus, approvals, a money glance |
| `1-insights/` | who the customer is, what they said and did, the problem being solved |
| `2-product/` | what to build and why — **and the product code itself, in `2-product/delivery/`** |
| `3-growth/` | positioning, messaging, channels, campaigns |
| `4-learning/` | metrics, experiments, conclusions |
| `5-backbone/` | decisions, assumptions, what watches whether a decision has expired |
| `6-money/` `7-people/` `8-obligations/` | the administrative tier — books, workforce, anything with a deadline |

Every department carries `CLAUDE.md` (its own rules), `LOG.md`, `working/` (private drafts),
`registers/` (standing lists) and `playbooks/` (how recurring work is done).

**The doctrine that matters for your plan:**

- **One home per fact.** Every fact lives in exactly one file; everywhere else links to it.
- **An evidence ladder:** `founder intuition → desk research → user said → user did → measured at scale`.
  Every claim carries its label. **A rule says only `user did` and above may justify building
  something** — §4 explains why we are knowingly breaking that one.
- **Five hard guardrails:** never spend money, never contact the outside world, never commit secrets,
  never delete history, never invent evidence — each without explicit owner approval for that
  specific act.
- **Class and instance.** The template is the class; each venture is an instance. A file called
  `TEMPLATE.md` in the venture records which template version it was born from and every improvement
  it has since absorbed, so a fix to the class can reach every instance. **This is the part the owner
  cares most about long-term.**
- **The flexibility rule.** The template is never finished. If its shape is wrong for real work, an
  agent is expected to say so out loud and it gets fixed upstream — never patched silently in one
  venture.

---

## 3. The constraint that shapes everything

**The owner's Draftbit Pro subscription expires on 10 August — three days from now.** He intends to
use every one of those days building the iOS and Android front end.

**Therefore: nothing in this adoption may risk the working build or deploy path.** Tidiness loses to
shipping this week, every time. If your plan puts a single build-day at risk, it is the wrong plan.

He will keep a Draftbit tier afterwards, so this is not the last chance to touch the front end — but
it is the cheapest window and he wants it.

---

## 4. His intended approach, in three layers — and the rule he is knowingly breaking

He was explicit about this, and it is deliberate rather than sloppy.

**Layer 1 — build now, on hunches, labelled honestly.** He has experience, prior learnings and a
thesis, but *not* a structured belief → insight → experiment → decision chain. He wants the product
engine to run **ahead of the evidence**, with every hunch recorded as a belief at `founder intuition`
and marked *to be verified properly later*.

**Layer 2 — research in parallel, while building.** Not formal experiments: gathering what is findable
on Reddit, X, Instagram, YouTube, blogs — anything that supports, contradicts, or adds to those
beliefs. If something contradicts the build and there is time, the build changes.

**Layer 3 — the real method, later.** After 10 August, the proper structured loop. **If that work says
the product must change, it changes.** He was clear about this and it is the point of the whole
exercise.

> **Be straight with him about one thing.** Recording hunches at `founder intuition` is *not*
> breaking any rule — the ladder exists precisely so weak evidence can be used honestly rather than
> hidden. **But building on them does break a real guardrail:** *only `user did` and above may justify
> building something.*
>
> **The right move is not to pretend otherwise and not to refuse.** Record it as a deliberate, dated,
> time-boxed exception with the trigger that ends it. A hidden exception corrupts a system; a
> recorded one is just a decision. If you think there is a cleaner way to frame that, propose it.

---

## 5. The dilemma — and where I think I might be wrong

**The template says product code lives in `2-product/delivery/`. Your backend is 163 XanoScript files
in `backend/xano/`, pinned to live Xano workspace 26.**

**My reading of the risk** — from outside, so treat it as a hypothesis:

- `profile.yaml` pins the workspace and branch relative to this layout
- the deploy command is `xano workspace push -d backend\xano -b v1`
- your own README warns that pulling into `backend/xano/` produces same-GUID duplicates
- so moving the folder could break the deploy path in the exact week it must not break

**My proposal was therefore: phase it.** Add the framework *around* the backend now, leave
`backend/` untouched, record the deviation deliberately, and revisit the physical move after
10 August with time to test.

> ### ⚠️ Please attack this, seriously.
> **I may have invented a risk that does not exist.** If `xano workspace push -d <path>` simply takes
> whatever path it is given, and `profile.yaml` has no path dependency, then moving the folder might
> be a five-minute job with no consequence — and phasing it would be pointless caution that leaves
> the repo in an awkward half-state.
>
> **You are far better placed than me to know.** If the move is safe, say so and we do it properly the
> first time. If it is worse than I think, say that too. **What I do not want is for you to build on my
> assumption because I stated it confidently.**

---

## 6. What already exists here, and where I *think* it maps

Seven markdown files carry this venture's governance today. My guess at the mapping — again, correct
it freely:

| Here today | My guess |
|---|---|
| `ASSUMPTIONS.md` — 47 forks, **verdict column empty on all of them** | `5-backbone/assumptions.md` — the template has exactly this file. Direct match |
| `BRD.md` — the client-voice brief incl. the locality philosophy | `0-control-tower/CHARTER.md` — the founding idea, kept verbatim |
| `RESEARCH.md` | `1-insights/` — research runs and insights |
| `DESIGN.md` | stays with the product department |
| `BUILD_LOG.md` | `2-product/LOG.md` + the releases log |
| `README.md` | remains the front door |
| `CLAUDE.md` | **merged** — and this is the one that can hurt |

### 🛑 The merge that must not go wrong

Your `CLAUDE.md` and README carry rules the template knows nothing about:

- ⛔ **never use `xano sandbox *`** — the account's single sandbox holds **declut.ai's** state, and a
  push from here was measured to threaten 26 destructive field drops against another project
- workspace **26**, instance `xjxz-vayb-t3r8`, the token-free `profile.yaml` pin, branch `v1`
- the CLI quirks recorded as FB-026, FB-027, FB-029a, FB-029c
- direct workspace push only, `--dry-run` always first
- other workspaces (declut.ai 25, NearbyPro 24, Zetabot 14) strictly out of bounds

**The template supplies shape. The venture keeps its facts.** If any of the above is softened or lost
in a merge, a future agent could destroy another project's work. **Treat their survival as a
correctness requirement, not a nice-to-have.**

---

## 7. The Xano knowledge question

Today, Xano capability reaches agents here through three things:

1. **`../PRJ-04_xano_reference/`** — a 114-file navigable library, entered via its `AGENT_ENTRYPOINT.md`,
   with a mandatory capability-preflight gate and a task classifier
2. **A read-scope rule** in your README — edit only this folder; read-scope adds exactly that one
   sibling, read-only, gaps go to its feedback log
3. **Venture-specific Xano facts** in your README — workspace, instance, deploy path, CLI quirks

**Where I think these belong in the template shape:** the read-scope rule into `CLAUDE.md`; the
workspace and deploy configuration into `2-product/registers/stack.md` (which exists exactly for
third-party services and their autonomy level); the never-touch-sandbox rule into `CLAUDE.md`'s
guardrails because it is a destructive-action rule; the library pointer into `INDEX.md`.

**Tell us if that is wrong**, and in particular whether anything about the Xano CLI or the extension
would fight the template's file layout. *(One known hazard: the Xano extension overwrites `CLAUDE.md`,
which is why durable rules live in the README here. The template puts a lot of weight on `CLAUDE.md`
files. That tension needs resolving and I have not resolved it.)*

---

## 8. Why this matters beyond Viciniti

The owner is not tidying one repository. He is building a way to run **several ventures at once with
AI agents**, where:

- every venture has the same shape, so an agent moving between them already knows where things live
- an improvement made once reaches every venture, instead of stranding older ones
- what is believed, what is evidence, and what was decided are separable — so a decision can be
  reversed when the evidence that justified it changes
- the administrative side that quietly kills small businesses — filings, licences, renewals — has a
  home rather than living in someone's memory

**Viciniti going first sets the pattern the others follow.** If adoption here is awkward, expensive or
risky, that is genuinely useful information — it means the template is wrong and should be fixed at
the class level, which the flexibility rule explicitly invites. **A clean "this does not fit, and
here is why" is a better outcome than a forced fit.**

---

## 9. What we would like back

**A plan, not actions.** Specifically:

1. **Your verdict on §5** — is moving `backend/` genuinely risky, or did I imagine it?
2. **A sequence** — what to do in the next three days versus what waits until after 10 August, given
   that the front-end build owns those days.
3. **The merge plan for `CLAUDE.md` and the README**, showing how every Xano hard rule survives.
4. **The `CLAUDE.md`-versus-extension-overwrite tension** — how should durable rules live in a
   template that leans on `CLAUDE.md`?
5. **Anything in the template that simply does not fit this venture** — say so plainly. That is a
   finding, not a failure.
6. **What you need from the owner** before starting, and which steps need his approval.

**Do not begin restructuring.** The owner wants to compare your plan against mine before anything
moves.

---

*This file was written by a Central Governance session and left uncommitted in this repository. It is
a brief, not a deliverable — delete it once its plan has been agreed, or keep it as the record of why
this venture is shaped the way it is.*
