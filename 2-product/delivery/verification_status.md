# verification_status.md — proven vs. merely written

> **📄 Purpose** — The brutally honest record of what actually works, not what merely compiles.
> **✅ What goes here** — each feature/capability with a status and how it was checked.
> **🚫 What does NOT go here** — the intent → [../PRODUCT.md](../PRODUCT.md).
> **🔗 Related** — [../PRODUCT.md](../PRODUCT.md) · [../logs/releases.md](../logs/releases.md) · [bugs_and_tech_debt.md](bugs_and_tech_debt.md)
> **📌 Source of truth** — canonical for what is verified. "Compiles" is not "works" — that honesty is the whole point.
> **🗓️ Last reviewed** — 2026-08-08

Status: ✅ proven · 🟡 partial · 📄 claimed · 🛑 blocked.

**Read the distinction carefully.** ✅ below means *the code does what it says* — proven by a passing
test or a live call. It does **not** mean the feature is worth having; that is
[../PRODUCT.md](../PRODUCT.md)'s evidence column, and there every single row is 📄 claimed.

## Backend

| feature | status | how checked | date |
|---|---|---|---|
| Sign-in — code request, verify, token issued, account created | ✅ proven | Workflow test suite: request → verify → token → self. Includes the lockout path | 2026-07-14 |
| Rate limiting on sign-in | ✅ proven | Workflow test — the fourth code request in the window is refused | 2026-07-14 |
| Membership and the vouch ladder | ✅ proven | Workflow test — join, three vouches, tier promotion fires at the configured threshold | 2026-07-14 |
| Feed visibility across home, adjacent and city scopes | ✅ proven | Workflow test — includes a denial case, so it proves the boundary and not just the happy path | 2026-07-14 |
| Consent enforcement on posting | ✅ proven | Workflow test | 2026-07-14 |
| Provider rating aggregates | ✅ proven | Workflow test — recomputed transactionally | 2026-07-14 |
| Conversation find-or-create, no duplicates | ✅ proven | Workflow test | 2026-07-14 |
| Notification preferences and digest compilation | ✅ proven | Workflow test | 2026-07-14 |
| Data-protection anonymise cascade on deletion | ✅ proven | Workflow test — full cascade | 2026-07-14 |
| Scheduled maintenance — listing expiry, deletion processing, subscription grace | ✅ proven | Workflow test driving the daily task end to end | 2026-07-14 |
| Public endpoints over real HTTP | ✅ proven | Live calls: health, categories (20 returned), legal notice (`v1-2026-07`) | 2026-08-08 |
| Published API schemas | ✅ proven | All 11 groups fetched over HTTP, valid OpenAPI 3.0.0 | 2026-08-08 |
| Everything else — the remaining ~80 endpoints | 📄 claimed | Imported cleanly and validated, **never called** | — |

## Front end

| feature | status | how checked | date |
|---|---|---|---|
| First generated build | 🟡 partial | Previewed by the founder. **Never exercised against the live backend** | 2026-08-08 |
| End-to-end signup | 🛑 **blocked** | Cannot be tested — **no locality exists**, so the journey stops at "choose your neighbourhood" | 2026-08-08 |

## 🛑 Blockers, and what each one stops

| # | Blocker | What it stops | Fix |
|---|---|---|---|
| B-1 | **No localities exist.** `localities_list` returns an empty list | **The entire app.** Signup cannot complete, so nothing past the second screen can be tested by anyone | Create two or three localities. Needs either direct database entry or a platform-admin account, and no platform admin exists either — the first one must be set by hand |
| B-2 | **No SMS provider.** Code delivery is stubbed | Any real user signing in | Choose a provider — a spending decision, so founder-gated |
| B-3 | **The test login bypass is ON.** `dev_otp_echo` is `true`, returning each login code in the API response | Nothing today — it is what makes testing possible. **It must be off before the first real user**, or anyone who knows a phone number can sign in as that person | `config_set` with `dev_otp_echo` = `false` |

**B-1 and B-3 pull in opposite directions and both are correct right now.** The bypass has to stay on
to build; it has to be off to launch. What matters is that the switch-off is written down somewhere
that gets read — it is here, in [../logs/releases.md](../logs/releases.md), and in
[../registers/environments.md](../registers/environments.md).
