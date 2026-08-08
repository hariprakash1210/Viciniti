# Environments — where the product runs

> **📄 Purpose** — Every place this product is deployed, and the rules for touching each.
> **✅ What goes here** — one row per environment (local, sandbox, staging, production): its address, what it is for, who may deploy to it, and any hard rules.
> **🚫 What does NOT go here** — the services themselves → [stack.md](stack.md); what shipped → `../logs/releases.md`; credentials → never here.
> **🔗 Related** — [stack.md](stack.md) · [../logs/releases.md](../logs/releases.md) · [../delivery/verification_status.md](../delivery/verification_status.md)
> **📌 Source of truth** — canonical for where the product lives.
> **🗓️ Last reviewed** — 2026-08-08

**Production is outward-facing.** Deploying to it can affect real customers — treat a production
deploy as a founder-gated action unless a written autonomy grant says otherwise.

## Environments

| # | Environment | Address | Purpose | Who may deploy | Hard rules |
|---|---|---|---|---|---|
| 1 | **Backend — production** *(the only backend environment)* | `https://xjxz-vayb-t3r8.m2.xano.io/api:vcnt-<group>/<endpoint>` · Xano workspace 26, branch `v1` | The live backend. 38 tables, 95 endpoints across 11 groups | Founder-gated. `xano workspace push -d 2-product/delivery/backend/xano -b v1` | `--dry-run` **always** first, output shown to the founder before the real push. Direct push enabled 2026-07-14 |
| 2 | **Backend — local source** | `2-product/delivery/backend/xano/` | The authored `.xs` tree, 163 files. Truth for what *should* be deployed | anyone working here | Never pull into this tree — pull to a scratch directory (see [stack.md](stack.md)) |
| 3 | **Front end — Draftbit** | `next.draftbit.com/apps/baf77054fa` | Where the screens are authored | The founder, and the Draftbit agent under his direction | Authoring happens **only** there. This repository never edits front-end code — `DEC-4` |
| 4 | **Front end — repository mirror** | *planned:* `2-product/delivery/frontend/` | A read-only mirror of the Draftbit source | nobody — it is a mirror | ⏸ **Not created.** No Draftbit GitHub repository exists yet |
| 5 | **Xano sandbox** | — | — | ⛔ **NOBODY. EVER.** See below | — |

**There is deliberately no staging environment.** Workspace 26 is both the only backend and the
production one. Acceptable while there are no real users; it stops being acceptable the day there
are. → [../../INBOX.md](../../INBOX.md)

## ⛔ Hard rules that must never be broken

### NEVER USE THE XANO SANDBOX FOR THIS PROJECT — no `xano sandbox push`, `reset`, or `delete`

**The incident that taught this, 2026-07-14.** The Xano account has **exactly one personal sandbox,
shared across every workspace on the account** — and it holds **declut.ai's** state, another of the
founder's ventures. A `sandbox push --dry-run` from this project previewed **26 destructive field
drops** against declut.ai's tables — `user`, `conversation`, `message`, `notification`, `audit_log`,
`app_config` — plus a colliding API group.

**The CLI raised no warning at all.** The documented workspace-mismatch stop never fired. The only
thing that caught it was a human reading the preview text.

**Therefore:** the deployment path for Viciniti is direct workspace push, and any dry-run that shows
objects you did not author is a full stop, warning or no warning.

*(Recorded as FB-027 in the PRJ-04 Xano reference library. This rule is deliberately duplicated in
[../../CLAUDE.md](../../CLAUDE.md) guardrail 6 and [../../README.md](../../README.md) — see `DEC-3`
for why that exception to one-home-per-fact was made.)*

### OTHER WORKSPACES ARE OUT OF BOUNDS

declut.ai (25), NearbyPro (24) and Zetabot (14) share this Xano account. Never read from, write to,
or push at any of them from this project.

### THE TEST LOGIN BYPASS IS STILL ON

The configuration key `dev_otp_echo` is `true`, which returns each login code in the API response so
the app can be tested without SMS. **Anyone who knows a phone number can sign in as that person.**
Harmless today — there are no real users — and essential for building. **It must be set to `false`
before a single real user exists.** → [../delivery/verification_status.md](../delivery/verification_status.md)
