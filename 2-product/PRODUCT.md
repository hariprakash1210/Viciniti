# PRODUCT

> **📄 Purpose** — What the product is, what is in delivery, and what was decided against.
> **✅ What goes here** — product summary, features (`FEAT-##`) with their why, what is in delivery now, what was decided against (with reasons).
> **🚫 What does NOT go here** — the code → `delivery/`; discovery experiments → `discovery/`.
> **🔗 Related** — [../0-control-tower/BELIEFS.md](../0-control-tower/BELIEFS.md) · [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md) · [delivery/architecture/DESIGN.md](delivery/architecture/DESIGN.md) · [logs/releases.md](logs/releases.md)
> **📌 Source of truth** — canonical for product intent; behaviour is truth-checked in `delivery/verification_status.md`.
> **🗓️ Last reviewed** — 2026-08-08

**Next free label:** FEAT-18.
**Feature format:** [../templates/feature.md](../templates/feature.md).

> 📐 **A deliberate deviation from the template, recorded rather than done quietly.** The feature
> template is a block per feature. Seventeen blocks, most of whose chain fields would read "not
> recorded", would be unreadable. They are a table instead — the same fields, one row each. If the
> chain fills out and rows stop fitting, they become blocks. Logged as an `UPSTREAM` note in
> [../AGENT_FEEDBACK_LOG.md](../AGENT_FEEDBACK_LOG.md).

## Product summary

Viciniti is a locality-scoped community app for India with four surfaces: a typed neighbourhood
feed, local classifieds, a directory of verified independent service providers with reviews from
identifiable neighbours, and private one-to-one messaging. Participation is gated by a three-step
trust ladder — `member` → `vouched` → `resident_verified`.

The **v1 backend is live and tested** on Xano workspace 26 (38 tables, 95 endpoints, 3 passing test
suites). The **first front end was generated 2026-08-08** in Draftbit and is unrefined.

## ⚠️ The honest status of everything below

**These seventeen requirements were decided from the founder's experience, instinct and desk
reading — not from anything a resident or provider said or did.** The backend implements them and
the front end will implement them again; both are expressions of the same unproven decision. See
**`DEC-1`** in [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md) — *the decision that
records the whole v1 feature set as provisional until reviewed*.

**But they are not all the same kind of thing**, and the review after the front-end build should not
treat them alike:

| Kind | Which | Needs evidence? |
|---|---|---|
| **Product bets** | FEAT-1 … FEAT-11, FEAT-15 | **Yes.** Each rests on an unverified belief and could be wrong |
| **Legal obligations** | FEAT-13 (partly), FEAT-14 | **No.** India's data-protection law and the IT Rules require them regardless of what any user wants |
| **Platform hygiene** | FEAT-12, FEAT-16, FEAT-17 | **No.** Rate limiting and an admin surface are not hypotheses |

That distinction matters: **twelve things need testing, not seventeen.**

## Features

Chain fields: the belief it rests on · the evidence · the outcome expected · how success would be
measured · what would make us drop it. `—` means genuinely not recorded, never a guess.

| ID | Feature | Rests on | Evidence | Expected outcome | Success metric | Build | Evidence status |
|---|---|---|---|---|---|---|---|
| FEAT-1 | **Identity & trust ladder** — phone-OTP signup, 18+ declaration, consent capture, one home locality, tiers `member`→`vouched`→`resident_verified`, visible badge | P1, P9 | — | People trust what they read because they know who wrote it | — | ✅ live | 📄 claimed |
| FEAT-2 | **Localities** — admin-authored in three shapes (society/locality/town), adjacency graph, per-post scope | P2, P7 | — | "My area" matches how people actually think about where they live | — | ✅ live | 📄 claimed |
| FEAT-3 | **Community feed** — typed posts (update, help, ask a recommendation, safety, lost & found), scoped, with comments and reactions | P3 | desk research, [../1-insights/sources/RESEARCH.md](../1-insights/sources/RESEARCH.md) | Useful local information, not chatter | — | ✅ live | 📄 claimed |
| FEAT-4 | **Events & polls** — event posts with RSVP, polls with 2–6 options, one vote per member | P3 | — | Community organising has somewhere to happen | — | ✅ live | 📄 claimed |
| FEAT-5 | **Circles** — locality-scoped interest groups, open or private, creator is admin | P3 | — | Sub-interests do not flood the main feed | — | ✅ live | 📄 claimed |
| FEAT-6 | **Classifieds** — buy/sell/free listings, 45-day expiry, browse and search within visibility | P3 | — | Local resale without meeting strangers from the whole city | — | ✅ live | 📄 claimed |
| FEAT-7 | **Provider directory** — profile, ~20 seeded categories, multi-locality service areas, own verification track, rating aggregates. Providers cannot post into feeds | P4, P6 | — | Residents find a trusted plumber without Justdial | — | ✅ live | 📄 claimed |
| FEAT-8 | **Reviews** — vouched+ members only, service-area gated, one per author, provider responds once, aggregates recomputed transactionally | P5 | desk research, [../1-insights/sources/RESEARCH.md](../1-insights/sources/RESEARCH.md) | Reviews people actually believe | — | ✅ live | 📄 claimed |
| FEAT-9 | **Enquiries** — message plus preferred visit window, status lifecycle, 14-day expiry. No slot calendar, no in-app payment | P4 | — | Contact without commission | — | ✅ live | 📄 claimed |
| FEAT-10 | **Messaging** — 1:1 conversations, unread counters | P1 | — | Neighbours can talk privately | — | ✅ live | 📄 claimed |
| FEAT-11 | **Alerts** — moderator-authored, three severities; critical notifies the whole locality | P3 | — | Urgent local information reaches people | — | ✅ live | 📄 claimed |
| FEAT-12 | **Notifications** — in-app feed, per-category delivery modes, digest compiler | *(hygiene)* | — | The app does not become noise | — | ✅ live | n/a |
| FEAT-13 | **Moderation & safety** — reports with a reason taxonomy including hate/discrimination and profiling, auto-hide at threshold, moderator queue, audited actions, **grievance register with 24h/15d SLAs** | P9 *(the grievance half is an IT Rules obligation)* | statutory | Harm is removable, and the law is met | — | ✅ live | 📄 claimed / obligation |
| FEAT-14 | **Data protection** — consent registry, self-serve export, correction, deletion with 30-day grace then anonymise cascade, audit log, breach register, 18+ only | *(legal obligation)* | statutory — see [../8-obligations/OBLIGATIONS.md](../8-obligations/OBLIGATIONS.md) | Compliant from day one rather than retrofitted | — | ✅ live | obligation |
| FEAT-15 | **Provider subscriptions** — plan states, manual admin activation, payment webhook stub. **Zero commission anywhere** | P4 | — | Revenue without taking a cut | — | 🛑 **see below** | 📄 claimed |
| FEAT-16 | **Admin** — locality management, adjacency, verification approvals, provider verification, subscription activation, config, dashboard | *(hygiene)* | — | The platform can be operated | — | ✅ live | n/a |
| FEAT-17 | **Platform hygiene** — database-table rate limiting, hashed one-time codes with attempt caps, purge tasks, workflow tests, seed data | *(hygiene)* | — | It does not fall over or get abused | — | ✅ live | n/a |

**Build legend:** ✅ live — deployed to workspace 26 and covered by a passing test suite ·
🟡 partial — built but not fully operable.
**Evidence legend:** 📄 claimed — asserted, not confirmed with any user · n/a — not a hypothesis.

**Every single success-metric cell is empty.** That is not an oversight in the filing; it is the
actual state of the venture. Nothing in `4-learning/` can measure any of this until the founder says
what success looks like. → [../INBOX.md](../INBOX.md)

### 🛑 FEAT-15 — the subscription currently buys the provider nothing

Found on 2026-08-09 by reading the code rather than the design, during the belief review.

**What exists:** plans (`basic`, `plus`), an admin command to switch one on, an expiry clock, a
lifecycle task, and a `subscription_status` field returned on the provider's own profile.

**What does not exist:** any consequence of paying. `providers_directory` — the endpoint residents
actually search — **never reads the subscription field.** It ranks verified providers first, then by
rating. A paying provider gets no better position, no priority placement, no extra capability, and no
additional reach. The only visible difference is a badge on their own profile page.

**So the venture has built a way to collect money and no reason for anyone to pay it.** The revenue
model rests on P4 — *providers will pay a subscription for discovery* — and nothing currently
delivers discovery in exchange for payment.

This is a **design gap, not a bug**: it was never specified, so nothing is broken. It matters because
P4 cannot be honestly tested until there is something to sell. Logged in
[delivery/bugs_and_tech_debt.md](delivery/bugs_and_tech_debt.md).

## In delivery now

| What | Where | State |
|---|---|---|
| Backend (38 tables, 95 endpoints, 24 functions, 3 tasks, 3 test suites) | [delivery/backend/xano/](delivery/backend/xano/) | ✅ live on workspace 26, branch `v1` |
| Backend architecture | [delivery/architecture/DESIGN.md](delivery/architecture/DESIGN.md) | current |
| Front-end build brief (the API contract handed to Draftbit) | [delivery/architecture/FRONTEND_BRIEF.md](delivery/architecture/FRONTEND_BRIEF.md) | current |
| Front end — screens | Draftbit, app `baf77054fa` | 🟡 first version generated 2026-08-08, unrefined. **Not yet mirrored into this repo** — see `DEC-4` |

## Decided against (with reasons)

| Not building | Why | Revisit when |
|---|---|---|
| ServicePilot-depth business tools (customer records, accounting, reminders, calendars) | Would pre-empt the converge-or-separate decision against PRJ-05 | That decision is made |
| Any commission on any transaction | Positioning commitment, not a phase | Never, by intent |
| Payment gateway integration | No provider chosen; webhook stub is in place | A gateway is chosen |
| Push notifications, realtime channels | Client-agnostic backend; unread counters and polling suffice at pilot scale | Volume demands it |
| AI moderation and AI answers | The deterministic pipeline has to work first; attach points are left in place | Volume exists to tune against |
| Person-description fields on safety posts | Deliberate anti-profiling decision, stricter than Nextdoor's own form | Never, by intent |
| Ads, news accounts, help map, multi-locality membership, polygon boundaries | Out of v1 scope | Not scheduled |
