# Third-party stack — every outside service the product depends on

> **📄 Purpose** — The full inventory of external services this product runs on, so nobody has to open six dashboards to answer "what are we actually using, and what does it cost?"
> **✅ What goes here** — one row per service: what it does, plan/tier, cost, which account owns it, **what data it holds**, its autonomy level, and what breaks if it disappears.
> **🚫 What does NOT go here** — credentials (never — guardrail 3); deploy targets → [environments.md](environments.md); research tooling → `../../1-insights/registers/instruments.md`; analytics → `../../4-learning/registers/analytics_stack.md`; ad platforms → `../../3-growth/registers/ad_accounts.md`.
> **🔗 Related** — [environments.md](environments.md) · [unit_economics.md](unit_economics.md) · [../../0-control-tower/registers/money.md](../../0-control-tower/registers/money.md) · [../../6-money/registers/subscriptions.md](../../6-money/registers/subscriptions.md)
> **📌 Source of truth** — canonical for what the product depends on. The provider's console wins on plan/limit conflicts.
> **🗓️ Last reviewed** — 2026-08-08

**Never write a credential into this repo.** Record *where* a secret lives (a manager, an `.env`), never its value.

**The "what data it holds" column is not admin trivia** — it is how you answer a customer asking
where their information is kept, and how you spot the service you cannot afford to lose.

## Services

| # | Service | What it does | Plan | Cost / cycle | Account holder | Data it holds | Autonomy | If it disappears… |
|---|---|---|---|---|---|---|---|---|
| 1 | **Xano** — workspace `Viciniti` (ID 26), instance `xjxz-vayb-t3r8.m2.xano.io`, branch `v1` | The entire backend: 38 tables, 95 endpoints, 24 functions, 3 scheduled tasks | Essential-level *(assumed — ASM-003, never confirmed against the billing page)* | ⚠️ `unconfirmed` | the founder — **one account shared across four ventures** | **All of it.** Every user, phone number, post, message, listing, review, consent record and audit entry | **L3** — direct workspace push approved 2026-07-14, `--dry-run` always first | Total loss of service. The `.xs` source in [../delivery/backend/xano/](../delivery/backend/xano/) is a complete rebuild kit, but the live data is not backed up anywhere else. ⚠️ **No backup routine exists** |
| 2 | **Draftbit** — organisation `Viciniti`, app `baf77054fa`, at `next.draftbit.com` | Builds and hosts the front end; an AI agent authors the screens inside it | Pro | ⚠️ `unconfirmed` — **expires 2026-08-10** | the founder | The front-end source code. No end-user data | **L2** — its agent drafts; the founder publishes | The screens can no longer be edited visually. **Not fatal:** the export is a complete standalone Expo/React Native project (verified 2026-08-08), so the code is portable |
| 3 | **GitHub** — `github.com/hariprakash1210/Viciniti` (private) | Version history for this repository | ⚠️ `unconfirmed` | the founder | This repository: all governance, the backend source. **No end-user data** | **L4** — commit and push freely within this repo (founder rule, 2026-07-14) | Local git history survives; the remote copy does not |
| 4 | **SMS delivery** | Sending the one-time login codes | — | — | — | Phone numbers, at send time | — | ⛔ **NOT CHOSEN.** Dispatch is stubbed. **Nobody can sign in for real until this exists** → [../../INBOX.md](../../INBOX.md) |
| 5 | **Payment gateway** | Provider subscription billing | — | — | — | — | — | **NOT CHOSEN.** A webhook endpoint is stubbed and idle. Subscriptions are activated by hand |

## Known plan limits & gotchas

| Service | Limit that bites | Workaround in use |
|---|---|---|
| Xano | **Resource quotas are INSTANCE-wide, shared across all four workspaces** — 10 scheduled tasks and 10 workflow tests for the *whole account*, not per project. Discovered when a push failed with a bare 400 | 9 tasks consolidated to 3; 12 workflow tests consolidated to 3 suites. Scenarios preserved. **This is a scaling blocker: a fifth venture, or growth in any of the four, hits it again** |
| Xano | The account has **exactly one personal sandbox, shared across all workspaces**, and it holds another project's state | ⛔ Sandbox never used — see the hard rule in [environments.md](environments.md) and guardrail 6 in [../../CLAUDE.md](../../CLAUDE.md) |
| Xano | `xano profile me` and `profile workspace` ignore the project-local pin and report the wrong workspace | Verify with `xano workspace get`, which prints its provenance |
| Xano | A stored profile branch belonging to another workspace leaks into a push and fails with a misleading "Workspace not found" | `branch: v1` pinned in `profile.yaml`, plus explicit `-b v1` |
| Xano | Pull writes filenames in a different case from what push expects, so pulling onto the authored tree creates duplicate objects | **Never pull into the working tree.** Pull to a scratch directory and reconcile deliberately |
| Xano | Workspace environment variables cannot be introduced by the CLI or the metadata API | Secrets live in the `app_config` table, read through a `config_get` function |
| Xano | The published OpenAPI schemas describe requests fully but declare **every response as an empty object** | Response shapes are written out by hand in [../delivery/architecture/FRONTEND_BRIEF.md](../delivery/architecture/FRONTEND_BRIEF.md) §7 |
| Draftbit | GitHub sync is **one-way only** — Draftbit to GitHub, never back | The repository copy is a read-only mirror. `DEC-4` |

## ⚠️ Open questions on this register

1. **What does Xano actually cost, and how is it split** across Viciniti, declut.ai, NearbyPro and Zetabot? The split basis is the founder's to choose and an equal split is not a default. → [../../6-money/registers/subscriptions.md](../../6-money/registers/subscriptions.md)
2. **What does Draftbit cost**, and which tier replaces Pro after 2026-08-10?
3. **There is no backup of the live Xano data.** Not a plan limit — an absent routine. Worth a decision before real users exist.
