# PRODUCT

> **📄 Purpose** — What the product is, what is in delivery, and what was decided against.
> **✅ What goes here** — product summary, features (`FEAT-##`) with their why, what is in delivery now, what was decided against (with reasons).
> **🚫 What does NOT go here** — the code → `delivery/`; discovery experiments → `discovery/`.
> **🔗 Related** — [../0-control-tower/BELIEFS.md](../0-control-tower/BELIEFS.md) · [../1-insights/PROBLEMS.md](../1-insights/PROBLEMS.md) · [../1-insights/SEGMENTS.md](../1-insights/SEGMENTS.md) · [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md) · [delivery/architecture/DESIGN.md](delivery/architecture/DESIGN.md) · [logs/releases.md](logs/releases.md)
> **📌 Source of truth** — canonical for product intent; behaviour is truth-checked in `delivery/verification_status.md`.
> **🗓️ Last reviewed** — 2026-08-10

**Next free label:** FEAT-18.
**Record format:** ⚠️ **not** [../templates/feature.md](../templates/feature.md) — that template prescribes a fenced code block, which `tools/sheets_records.py` cannot read, producing an empty spreadsheet. Use the heading-and-bullet shape below. Raised upstream in [../AGENT_FEEDBACK_LOG.md](../AGENT_FEEDBACK_LOG.md).

*(Format note: these were a single markdown table until 2026-08-10 and are now one record each —
**no content changed**, and each gained a `Solves` link, which only became possible once
[../1-insights/PROBLEMS.md](../1-insights/PROBLEMS.md) existed.)*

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
**`DEC-1`** in [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md).

**But they are not all the same kind of thing**, and the review after the front-end build should not
treat them alike:

| Kind | Which | Needs evidence? |
|---|---|---|
| **Product bets** | FEAT-1 … FEAT-11, FEAT-15 | **Yes.** Each rests on an unverified belief and could be wrong |
| **Legal obligations** | FEAT-13 (partly), FEAT-14 | **No.** India's data-protection law and the IT Rules require them regardless of what any user wants |
| **Platform hygiene** | FEAT-12, FEAT-16, FEAT-17 | **No.** Rate limiting and an admin surface are not hypotheses |

That distinction matters: **twelve things need testing, not seventeen.**

**Every single success-metric field below is empty.** That is not an oversight in the filing; it is
the actual state of the venture. Nothing in `4-learning/` can measure any of this until the founder
says what success looks like. → [../INBOX.md](../INBOX.md)

**Build legend:** ✅ live — deployed to workspace 26 and covered by a passing test suite ·
🟡 partial — built but not fully operable · 🛑 blocked.
**Evidence legend:** 📄 claimed — asserted, not confirmed with any user · n/a — not a hypothesis.

---

## FEAT-1 — Identity and the trust ladder

- **Feature:** Phone-OTP signup, 18+ declaration, consent capture, one home locality, tiers `member` → `vouched` → `resident_verified`, visible badge.
- **Rests on:** P1, P9 — and P10, since the whole ladder exists to move the sharing dial
- **Solves:** PH-1, PH-3
- **For segment:** SEG-1, SEG-2
- **Evidence:** CI-1 — 105 million people completed Nextdoor's verification, so the friction is survivable. ⚠️ But only 21 million are weekly active, so verifying is not the same as returning.
- **Expected outcome:** People trust what they read because they know who wrote it
- **Success metric:** — *(not recorded)*
- **Build:** ✅ live
- **Evidence status:** 📄 claimed

## FEAT-2 — Localities

- **Feature:** Admin-authored in three shapes (society / locality / town), adjacency graph, per-post scope.
- **Rests on:** P2, P7
- **Solves:** PH-1
- **For segment:** SEG-1, SEG-2
- **Evidence:** CI-13 — the unit now has a number: 500–1,000 households within 1–2 km, converged on independently by Indian kirana catchment data and by Nextdoor's own sizing.
- **Expected outcome:** "My area" matches how people actually think about where they live
- **Success metric:** — *(not recorded)*
- **Build:** ✅ live — ⚠️ **but zero localities exist in the live system**, which blocks the entire app
- **Evidence status:** 📄 claimed

## FEAT-3 — Community feed

- **Feature:** Typed posts (update, help, ask a recommendation, safety, lost & found), scoped, with comments and reactions.
- **Rests on:** P3
- **Solves:** PH-1, PH-4
- **For segment:** SEG-1, SEG-2
- **Evidence:** CI-16 — the return triggers are lost & found, free items and urgent alerts, not conversation. CI-11 — clutter is the actual complaint about the incumbent WhatsApp groups, so structure answers a real pain. ⚠️ CI-10 — Meta shut Facebook Neighborhoods concluding open Groups did it better.
- **Expected outcome:** Useful local information, not chatter. **This is the frequency engine** — the reason to open the app on a day nothing is broken
- **Success metric:** — *(not recorded)*
- **Build:** ✅ live
- **Evidence status:** 📄 claimed

## FEAT-4 — Events and polls

- **Feature:** Event posts with RSVP; polls with 2–6 options, one vote per member.
- **Rests on:** P3
- **Solves:** PH-4
- **For segment:** SEG-1
- **Evidence:** —
- **Expected outcome:** Community organising has somewhere to happen
- **Success metric:** — *(not recorded)*
- **Build:** ✅ live
- **Evidence status:** 📄 claimed

## FEAT-5 — Circles

- **Feature:** Locality-scoped interest groups, open or private; creator is admin.
- **Rests on:** P3
- **Solves:** PH-4
- **For segment:** SEG-1
- **Evidence:** —
- **Expected outcome:** Sub-interests do not flood the main feed
- **Success metric:** — *(not recorded)*
- **Build:** ✅ live
- **Evidence status:** 📄 claimed

## FEAT-6 — Classifieds

- **Feature:** Buy / sell / free listings, 45-day expiry, browse and search within visibility.
- **Rests on:** P3
- **Solves:** PH-1
- **For segment:** SEG-2, SEG-4
- **Evidence:** CI-16 — free and for-sale items are among Nextdoor's highest-engagement content, so this is a frequency driver rather than a side feature.
- **Expected outcome:** Local resale without meeting strangers from the whole city
- **Success metric:** — *(not recorded)*
- **Build:** ✅ live
- **Evidence status:** 📄 claimed

## FEAT-7 — Provider directory

- **Feature:** Provider profile, ~20 seeded categories, multi-locality service areas, its own verification track, rating aggregates. Providers cannot post into feeds.
- **Rests on:** P4, P6
- **Solves:** PH-1, PH-2
- **For segment:** SEG-2, SEG-3
- **Evidence:** CI-7 — word of mouth already dominates service discovery in India, so this digitises an existing behaviour. CI-4 — providers already pay ₹6,000–50,000/year for exactly this.
- **Expected outcome:** Residents find a trusted plumber without Justdial. **This is the value engine** — high worth per use, roughly monthly
- **Success metric:** — *(not recorded)*
- **Build:** ✅ live
- **Evidence status:** 📄 claimed

## FEAT-8 — Reviews

- **Feature:** Vouched+ members only, service-area gated, one per author, provider responds once, aggregates recomputed transactionally.
- **Rests on:** P5
- **Solves:** PH-3
- **For segment:** SEG-1, SEG-2, SEG-3
- **Evidence:** CI-6 — 68% of Indians have met fake reviews, 56% distrust written reviews, 65% distrust ratings, and over 90% read them anyway. CI-8 — recommendations influenced 79% of Nextdoor neighbours to use a business.
- **Design consequence:** From CI-6 — **make identifiability louder than the star rating.** The front end currently reverses that emphasis
- **Expected outcome:** Reviews people actually believe. **This is the moat** — it is what makes FEAT-7 defensible against Justdial
- **Success metric:** — *(not recorded)*
- **Build:** ✅ live
- **Evidence status:** 📄 claimed

## FEAT-9 — Enquiries

- **Feature:** Message plus preferred visit window, status lifecycle, 14-day expiry. No slot calendar, no in-app payment.
- **Rests on:** P4
- **Solves:** PH-2
- **For segment:** SEG-2, SEG-3
- **Evidence:** CI-5 — Urban Company's partners protested nationwide against commission, so contact without a cut is a felt grievance to exploit.
- **Expected outcome:** Contact without commission
- **Success metric:** — *(not recorded)*
- **Build:** ✅ live
- **Evidence status:** 📄 claimed

## FEAT-10 — Messaging

- **Feature:** One-to-one conversations with unread counters.
- **Rests on:** P1
- **Solves:** PH-1
- **For segment:** SEG-1, SEG-2, SEG-4
- **Evidence:** —
- **Expected outcome:** Neighbours can talk privately
- **Success metric:** — *(not recorded)*
- **Build:** ✅ live
- **Evidence status:** 📄 claimed

## FEAT-11 — Alerts

- **Feature:** Moderator-authored, three severities; critical notifies the whole locality.
- **Rests on:** P3
- **Solves:** PH-4
- **For segment:** SEG-1, SEG-2
- **Evidence:** CI-16 — urgent alerts are among the strongest return triggers.
- **Design consequence:** ⚠️ The theme's primary colour is a deep crimson, close to alert red — so severity must be signalled by **icon, filled banner and the severity word**, never by colour alone
- **Expected outcome:** Urgent local information reaches people
- **Success metric:** — *(not recorded)*
- **Build:** ✅ live
- **Evidence status:** 📄 claimed

## FEAT-12 — Notifications

- **Feature:** In-app feed, per-category delivery modes, digest compiler.
- **Rests on:** *(platform hygiene — not a bet)*
- **Solves:** —
- **For segment:** all
- **Evidence:** CI-18 — over-notifying makes people switch notifications off entirely; Nextdoor publicly conceded users told them to "get smarter on notifications".
- **Expected outcome:** The app does not become noise
- **Success metric:** — *(not recorded)*
- **Build:** ✅ live
- **Evidence status:** n/a

## FEAT-13 — Moderation and safety

- **Feature:** Reports with a reason taxonomy including hate/discrimination and profiling, auto-hide at threshold, moderator queue, audited actions, and a grievance register with 24-hour and 15-day SLAs.
- **Rests on:** P9 — *the grievance half is an IT Rules obligation, not a bet*
- **Solves:** PH-4
- **For segment:** all
- **Evidence:** CI-3 — Nextdoor's real-name policy did **not** stop racial profiling; a design intervention cut it 75% while raising abandoned posts 50%. CI-12 — at least 16 lynchings and 29 deaths in India since 2018 from WhatsApp misinformation.
- **Design consequence:** The safety form should be **the slowest screen in the app, on purpose** — one question per screen. **Treat abandoned safety posts as a success metric, not a funnel leak**
- **Expected outcome:** Harm is removable, and the law is met
- **Success metric:** — *(not recorded — but abandoned-post rate is the obvious candidate)*
- **Build:** ✅ live
- **Evidence status:** 📄 claimed / obligation

## FEAT-14 — Data protection

- **Feature:** Consent registry, self-serve export, correction, deletion with 30-day grace then anonymise cascade, audit log, breach register, 18+ only.
- **Rests on:** *(legal obligation — not a bet)*
- **Solves:** —
- **For segment:** all
- **Evidence:** statutory — see [../8-obligations/OBLIGATIONS.md](../8-obligations/OBLIGATIONS.md). CI-21 — verification is achievable in India without storing documents, which the metadata-only design already assumes
- **Expected outcome:** Compliant from day one rather than retrofitted
- **Success metric:** — *(not applicable)*
- **Build:** ✅ live
- **Evidence status:** obligation

## FEAT-15 — Provider subscriptions

- **Feature:** Plan states, manual admin activation, payment webhook stub. **Zero commission anywhere.**
- **Rests on:** P4
- **Solves:** PH-2
- **For segment:** SEG-3, SEG-4
- **Evidence:** CI-4 — the market already pays ₹6,000–50,000/year. CI-5 — and resents commission enough to protest. **This is the best-evidenced part of the venture.**
- **Watch out:** 🛑 **`BUG-1` — a paid subscription currently buys the provider NOTHING.** `providers_directory` never reads the subscription field; it ranks verified first, then by rating. The only difference is a badge on the provider's own profile. **So the venture has a way to collect money and no reason for anyone to pay it**, and P4 cannot be honestly tested until something is actually for sale. Three candidates, none chosen: priority position · more service areas · faster or higher-volume enquiry handling
- **Expected outcome:** Revenue without taking a cut
- **Success metric:** — *(not recorded)*
- **Build:** 🛑 blocked — machinery exists, nothing is for sale
- **Evidence status:** 📄 claimed

## FEAT-16 — Admin

- **Feature:** Locality management, adjacency, verification approvals, provider verification, subscription activation, config, dashboard.
- **Rests on:** *(platform hygiene — not a bet)*
- **Solves:** —
- **For segment:** —
- **Evidence:** —
- **Expected outcome:** The platform can be operated
- **Success metric:** — *(not applicable)*
- **Build:** ✅ live — ⚠️ **but no platform administrator account exists**, so localities cannot be created through it
- **Evidence status:** n/a

## FEAT-17 — Platform hygiene

- **Feature:** Database-table rate limiting, hashed one-time codes with attempt caps, purge tasks, workflow tests, seed data.
- **Rests on:** *(platform hygiene — not a bet)*
- **Solves:** —
- **For segment:** —
- **Evidence:** CI-19 — signup friction costs 8–10 percentage points per field beyond the second, so rate limits must not be confused with unnecessary steps.
- **Expected outcome:** It does not fall over or get abused
- **Success metric:** — *(not applicable)*
- **Build:** ✅ live
- **Evidence status:** n/a

---

## 🛑 FEAT-15 — the subscription currently buys the provider nothing

Found on 2026-08-09 by reading the code rather than the design, during the belief review.

**What exists:** plans (`basic`, `plus`), an admin command to switch one on, an expiry clock, a
lifecycle task, and a `subscription_status` field returned on the provider's own profile.

**What does not exist:** any consequence of paying. `providers_directory` — the endpoint residents
actually search — **never reads the subscription field.**

This is a **design gap, not a bug**: it was never specified, so nothing is broken. Logged in
[delivery/bugs_and_tech_debt.md](delivery/bugs_and_tech_debt.md) as `BUG-1`.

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
| ServicePilot-depth business tools (customer records, accounting, reminders, calendars) | Would pre-empt the converge-or-separate decision against PRJ-05. **And CI-4 now argues against it independently**: Justdial, Sulekha and Urban Company all sell *leads* — not one sells software. Providers pay for customers, not tools | That decision is made |
| Any commission on any transaction | Positioning commitment, not a phase — and CI-5 shows it is a live grievance against the incumbent | Never, by intent |
| Payment gateway integration | No provider chosen; webhook stub is in place | A gateway is chosen |
| Push notifications, realtime channels | Client-agnostic backend; unread counters and polling suffice at pilot scale | Volume demands it |
| AI moderation and AI answers | The deterministic pipeline has to work first; attach points are left in place | Volume exists to tune against |
| Person-description fields on safety posts | Deliberate anti-profiling decision, stricter than Nextdoor's own form — **and CI-3 vindicates it**: their real-name policy did not stop profiling, a design change did | Never, by intent |
| Ads, news accounts, help map, multi-locality membership, polygon boundaries | Out of v1 scope | Not scheduled |
