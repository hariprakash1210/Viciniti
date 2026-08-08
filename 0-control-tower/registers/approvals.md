# Approvals & autonomy grants

> **📄 Purpose** — What the founder has explicitly approved, so an agent can check before acting instead of asking again.
> **✅ What goes here** — one row per granted permission: what was approved, its exact limits, when it expires. Autonomy-level changes per tool (L1→L4). Records of one-off approvals actually used.
> **🚫 What does NOT go here** — the guardrails themselves → `../../CLAUDE.md`; things *waiting* for approval → `../../INBOX.md`; the reasoning behind a decision → `../../5-backbone/DECISION-LOG.md`.
> **🔗 Related** — [../../CLAUDE.md](../../CLAUDE.md) · [../../INBOX.md](../../INBOX.md) · [../../7-people/registers/roster.md](../../7-people/registers/roster.md)
> **📌 Source of truth** — canonical for what agents are currently permitted to do.
> **🗓️ Last reviewed** — 2026-08-08

**Read this before acting, never instead of asking.** Approval for one action never carries to the
next (guardrail 2). A grant here is only valid inside its written limits; when in doubt, it has expired.

## Standing grants

| # | What is permitted | Hard limits (spend / count / dates / accounts) | Level | Granted | Expires | Used so far |
|---|---|---|---|---|---|---|
| AP-1 | **Push the backend to Xano workspace 26** | Workspace 26 only, branch `v1` only. `--dry-run` first **every time**, output shown to the founder. ⛔ Never any sandbox command. ⛔ Never any other workspace | L3 | 2026-07-14 | no expiry stated | 2026-07-14 deploy; 2026-08-08 two dry-runs to verify the folder move |
| AP-2 | **Commit and push this git repository freely** | This repository only. Commit early and often; push at session end | L4 | 2026-07-14 | no expiry stated | continuously |
| AP-3 | **Read `../PRJ-04_xano_reference/`** | Read-only. Enter through its own entry point. Gaps go to its feedback log | L1 | 2026-07-08 | no expiry stated | continuously |
| AP-4 | **Read `../business-os-template/`** | Read-only, never written to | L1 | 2026-08-08 | — | the adoption on 2026-08-08 |
| AP-5 | **Adopt the Business OS template into this repository in place** | This repository. Recorded as `DEC-2` | L3 | 2026-08-08 | spent — one-off | 2026-08-08 |
| AP-6 | **Read the public Viciniti API** | The unauthenticated endpoints only. No writes | L1 | 2026-08-08 | — | health, categories, localities, legal notice |

**Not granted, and worth stating explicitly** because each has been near at hand:

- ⛔ **Any spend.** No budget of any size exists. Choosing an SMS provider or a Draftbit tier is a
  founder action.
- ⛔ **Any outward contact.** No user has ever been contacted by this product.
- ⛔ **Writing to any Xano workspace other than 26**, or any sandbox command anywhere.
- ⛔ **Creating localities or any other live production data** without a specific approval.

## Autonomy level per external tool

| Tool / account | Level | Meaning | Raised by decision | Date |
|---|---|---|---|---|
| Xano — workspace 26 | **L3** | Push after a dry-run approved by the founder | founder instruction, recorded in the build log | 2026-07-14 |
| Xano — any other workspace | **none** | ⛔ Out of bounds entirely, read and write | — | — |
| Xano — the personal sandbox | **none** | ⛔ Forbidden. Guardrail 6 | — | — |
| GitHub — `hariprakash1210/Viciniti` | **L4** | Commit and push freely within this repository | founder instruction | 2026-07-14 |
| Draftbit | **L2** | Its agent drafts; the founder publishes | founder instruction | 2026-08-08 |
| Public web (reading) | **L1** | Fetch and report | — | — |

`L1` read-only · `L2` draft only · `L3` one specific approved action · `L4` bounded autonomy inside a written limit block.
**L4 never applies to outward contact.**

## One-off approvals used

| Date | Action approved | By whom | Evidence of the approval |
|---|---|---|---|
| 2026-07-14 | Enable direct workspace push on workspace 26 and deploy the v1 backend | the founder | "Yes, proceed" — recorded in [../../2-product/LOG.md](../../2-product/LOG.md) |
| 2026-08-08 | Read `../business-os-template/` read-only | the founder | Answered in session: "Yes — read it, don't write" |
| 2026-08-08 | Adopt the template in place, in this same folder | the founder | "I'm completely OK to use the same PRJ-02_VICINITI folder…" |
| 2026-08-08 | Record the feature set as one provisional decision | the founder | Chose that option over recording a guardrail exception |
| 2026-08-08 | Two dry-run pushes, to prove the backend folder move was inert | the founder | Instruction to carry out the adoption; both previews applied nothing |
