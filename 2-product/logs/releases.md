# Releases — what went live, when, and to whom

> **📄 Purpose** — The running record of everything shipped, so any behaviour change can be traced to a date and a cause.
> **✅ What goes here** — one row per release: what shipped, which features/bugs it carried, environment, who approved it, how it was verified, and how to roll back.
> **🚫 What does NOT go here** — the feature's reasoning → `../PRODUCT.md`; whether it truly works → `../delivery/verification_status.md`; deploy targets → `../registers/environments.md`.
> **🔗 Related** — [../PRODUCT.md](../PRODUCT.md) · [../delivery/verification_status.md](../delivery/verification_status.md) · [delivery_operations.md](delivery_operations.md) · [../playbooks/xano_deploy.md](../playbooks/xano_deploy.md)
> **📌 Source of truth** — canonical for what shipped and when.
> **🗓️ Last reviewed** — 2026-08-08

**Why it earns a file:** when a metric moves, the first question is always "what changed?" Without a
dated release record, that question costs hours and is often answered wrongly.

**Nothing here has reached a real user.** There are no users. Every row below is a deploy to
infrastructure, not a release to people — the distinction matters, because guardrail 2 (outward
contact) has never yet been engaged by this product.

## Releases

| # | Date | What shipped | Features / bugs | Environment | Approved by | Verified how | Rollback |
|---|---|---|---|---|---|---|---|
| R-1 | 2026-07-14 | **v1 backend, complete.** 38 tables, 95 endpoints in 11 groups, 24 functions, 3 scheduled tasks | FEAT-1 … FEAT-17 | Xano workspace 26, branch `v1` | the founder ("Yes, proceed") | 160 documents imported clean; **3 of 3 workflow test suites passed** on an ephemeral datasource; live public check — `GET /api:vcnt-public/health` returned ok, categories returned 20, legal notice returned `v1-2026-07` | Re-push from the `.xs` source in [../delivery/backend/xano/](../delivery/backend/xano/) |
| R-2 | 2026-07-14 | **Reference data seeded** — 20 provider categories with Hindi labels, 11 configuration defaults, and a generated one-time-code pepper | supports FEAT-7, FEAT-17 | Xano workspace 26, live datasource | the founder | Read back over the public API: 20 categories present | The seeder is idempotent; re-running is safe |
| R-3 | 2026-08-08 | **First front end generated** — Draftbit app `baf77054fa`, built from the API contract in [../delivery/architecture/FRONTEND_BRIEF.md](../delivery/architecture/FRONTEND_BRIEF.md) | FEAT-1 … FEAT-11 (screens only) | Draftbit preview | the founder | Previewed by the founder. **Not tested against the live backend end to end** — no locality exists, so signup cannot be completed | Regenerate in Draftbit |

## What is deliberately not here

**No production release to users, ever, so far.** Before the first one, all of these must be true:

- [ ] The test login bypass (`dev_otp_echo`) is set to `false` — see [../delivery/verification_status.md](../delivery/verification_status.md)
- [ ] An SMS provider is chosen and wired, so real codes actually arrive
- [ ] At least one locality exists, so signup can complete
- [ ] A grievance officer is named — a legal requirement, not a nicety
- [ ] The founder has approved outward contact for that specific release (guardrail 2)
