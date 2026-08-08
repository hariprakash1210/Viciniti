# Roster — everyone and everything that does work here

> **📄 Purpose** — One row per worker, human or agent: what they do, what they may do without asking, and what they have access to.
> **✅ What goes here** — the role, the scope, the autonomy ceiling, the access granted, the status.
> **🚫 What does NOT go here** — how well they performed → `../../4-learning/registers/agent_performance.md`; what they are paid → `../../6-money/`; the terms agreed → [agreements.md](agreements.md); identity documents, bank details or credentials (**never**, guardrail 3).
> **🔗 Related** — [../PEOPLE.md](../PEOPLE.md) · [agreements.md](agreements.md) · [../playbooks/onboarding.md](../playbooks/onboarding.md) · [../../4-learning/registers/agent_performance.md](../../4-learning/registers/agent_performance.md)
> **📌 Source of truth** — canonical for who works here and what they are permitted to do.
> **🗓️ Last reviewed** — 2026-08-08

**Agents are on this roster deliberately.** They are the workforce. Treating them as tools rather
than workers is how a venture ends up with no record of what its staff are allowed to do — which is
precisely the thing an autonomy ladder exists to prevent.

## Human

| # | Name | Role | Engagement | Scope — what they own | Access granted | Status | Since |
|---|---|---|---|---|---|---|---|
| W-1 | Hariprakash | founder / decision-maker | — | every human gate: approvals, spend, outward contact, structure, deletions | all | active | 2026-07-07 |

Workers are `W-##` — one prefix, one meaning, venture-wide ([SCHEMA.md](../../SCHEMA.md)).

**No human staff.** Not a gap — a design. See [../PEOPLE.md](../PEOPLE.md) for what would have to be
true before a hire.

## Agent

| # | Agent / role | What it does | Autonomy ceiling | Never permitted | Tools it may touch | Status |
|---|---|---|---|---|---|---|
| W-2 | **Repository agent** (Claude Code, working inside this folder) | Governance, records, backend authoring and deployment, research, drafting | **L3** — may execute specifically approved actions: a Xano workspace push after a dry-run shown to the founder; commits and pushes to this repository | spend · outward contact · **any Xano sandbox command** · deleting history · restructuring unasked · reading or writing other Xano workspaces | Xano workspace 26 only · this git repository · the PRJ-04 reference library (read-only) · public web reading | active |
| W-3 | **Draftbit build agent** (Claude Code, inside Draftbit) | Authors the front-end screens against the API contract in the front-end brief | **L2** — drafts inside Draftbit; the founder publishes and commits | spend · outward contact · **any access to Xano management** · writing to this repository | The Draftbit project `baf77054fa` · the public Viciniti API · *(planned)* one GitHub repository for the front end | active |

**Autonomy ceiling** uses the L1–L4 ladder in [../../CLAUDE.md](../../CLAUDE.md). Every agent starts
at **L1 (read-only)**; a raise is a founder decision recorded as a `DEC-##` — never assumed from a
previous session and never inherited from another agent doing similar work.

> ⚠️ **W-3 is a worker sitting inside somebody else's product.** It was deliberately **not** given
> the Draftbit–Xano integration, which offers access to "your Xano instance and workspaces" — plural.
> Xano access is account-wide, so that integration would have reached declut.ai, NearbyPro and
> Zetabot as well. It talks to the backend the ordinary way, over the public API, like any app would.

## Access granted, and what it would take to revoke it

The register that matters on the day something goes wrong. Access is easy to grant and easy to
forget; this row is how it gets found again.

| # | Who | System / account | Level | Granted on | Revoke by | Reviewed |
|---|---|---|---|---|---|---|
| A-1 | W-2 | Xano account, scoped to workspace 26 by `profile.yaml` | push to workspace 26, branch `v1` | 2026-07-14 | Turn off "Allow Direct Workspace Push" in workspace 26 settings | 2026-08-08 |
| A-2 | W-2 | `github.com/hariprakash1210/Viciniti` | push | 2026-07-14 | Revoke the machine's git credential | 2026-08-08 |
| A-3 | W-3 | Draftbit project `baf77054fa` | author | 2026-08-08 | Remove the agent from the Draftbit project | 2026-08-08 |
| A-4 | W-3 | ⏸ *planned* — a GitHub personal access token, so Draftbit can push the front end | write to **one** repository | not yet granted | Delete the token in GitHub settings | — |

> ⚠️ **A-4, when it is created:** scope the token to that **one repository**, never the whole
> account. If it leaks, the difference is one project versus everything the founder has ever built.
> The token value never enters this repository in any form (guardrail 3).

## Ended engagements

Kept, never deleted (guardrail 4). The `access revoked?` column is the point of this table —
an ended engagement with live access is the most common security failure in a small business.

| # | Who | Role | Ended | Why | Access revoked? | Handover done? |
|---|---|---|---|---|---|---|
| _(none yet)_ | | | | | | |
