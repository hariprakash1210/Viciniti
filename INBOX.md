# INBOX — the founder's approval queue

> **📄 Purpose** — The single queue of items awaiting the founder's review, newest at the top.
> **✅ What goes here** — one entry per pending item: date · workspace · proposal · why · evidence strength · what happens if approved.
> **🚫 What does NOT go here** — routine activity → the workspace `LOG.md`; a made decision → [5-backbone/DECISION-LOG.md](5-backbone/DECISION-LOG.md).
> **📌 Source of truth** — canonical for what is waiting on the founder.
> **🗓️ Last reviewed** — 2026-08-08

## Waiting

Grouped by what happens if they stay unanswered. **Nothing here has been guessed at** — guardrail 7.

---

### 🛑 Blocking — the product cannot work until these are answered

#### 2026-08-08 · 2-product · No locality exists, so nobody can finish signing up
- **Proposal:** create two or three localities in the same city, so the signup journey can complete
  and the front end can be tested end to end.
- **Why:** `localities_list` returns an empty list. A new user reaches "choose your neighbourhood",
  sees nothing, and stops. Every screen after that is untestable by anyone.
- **The catch:** creating them through the proper endpoint needs a platform administrator, and no
  platform administrator exists. The **first** one has to be set by hand in the Xano dashboard —
  deliberately, by design, since there is no API path to it.
- **Evidence strength:** measured — the live endpoint was called on 2026-08-08 and returned zero.
- **If approved:** walked through step by step, one step at a time. Also needs a decision on whether
  to use the real pilot area or throwaway test names — **the pilot geography is still open**, so this
  was not assumed.

#### 2026-08-08 · 2-product · No SMS provider, so real login codes cannot be delivered
- **Proposal:** choose an SMS provider.
- **Why:** code dispatch is stubbed. Sign-in works today only because a development bypass returns
  the code in the API response — which must be switched off before real users.
- **Evidence strength:** measured.
- **If approved:** a spend decision (guardrail 1), then one function to wire.

---

### ⚠️ Answers only the founder has — several were asked and not yet returned

#### 2026-08-08 · 6-money · How should the Xano cost be split across four ventures?
- **Proposal:** none — **an agent may not choose this one.**
- **Why:** one Xano account carries Viciniti, declut.ai, NearbyPro and Zetabot. The setup playbook is
  explicit that the founder chooses the basis and that **an equal split is not a default.** Options
  and their trade-offs are laid out in [6-money/registers/subscriptions.md](6-money/registers/subscriptions.md).
- **If unanswered:** every margin figure this venture produces is wrong, and nobody would know.

#### 2026-08-08 · root · The basic settings — currency, financial year, payment rails
- **Why:** [SETTINGS.md](SETTINGS.md) has country, timezone and languages filled in from what the
  product itself proves. The money facts depend on the legal entity, which is not recorded.
- **If unanswered:** `6-money/` and the filings calendar cannot be operated.

#### 2026-08-08 · 8-obligations · Who is the grievance officer, and what entity operates Viciniti?
- **Why:** a named grievance officer is legally required before launch, and the 24-hour and 15-day
  clocks are already implemented and running against nobody. The entity question blocks every
  recurring row in the filings calendar.
- **If unanswered:** the product cannot lawfully launch.

#### 2026-08-08 · 0-control-tower · Is the drafted current focus the right one?
- **Proposal:** *"Does the trust ladder actually work — will residents verify themselves and vouch
  for each other in high enough numbers to make reviews credible?"*
- **Why:** the template requires exactly one focus, and choosing it is the founder's call. It is
  drafted in [0-control-tower/CHARTER.md](0-control-tower/CHARTER.md) and marked as a draft.
- **If unanswered:** the venture has no single question it is trying to answer.

#### 2026-08-09 · 2-product · Does the business start with Meena or with Suresh?
- **Proposal:** none — this is a strategic fork, not an agent's call.
- **Why:** they need almost opposite products. **Meena** (home-based micro-provider) needs to be
  findable and to look legitimate, and is monetisable at 40 households where a professional is not.
  **Suresh** (established tradesperson) needs volume and a reason to leave Justdial, and converts only
  at density. **Building for both at month 1 serves neither.** Full argument in
  [2-product/discovery/locality_simulation.md](2-product/discovery/locality_simulation.md).
- **If unanswered:** the front-end priorities cannot be ordered, because the two segments want
  different first screens.

#### 2026-08-09 · 0-control-tower · What does the connector get? (belief P11)
- **Proposal:** three candidates, none decided — stop her repeating herself · visible status ·
  give her the half of local knowledge she lacks.
- **Why:** **P11, the connector paradox** — the person holding the local knowledge has the least need
  for the product. If she never joins, reviews never exist and month 12 never arrives. ⚠️ **The
  obvious fix — paying her per recommendation — would destroy the moat**, because paid
  recommendations are advertising and India already distrusts reviews (CI-6).
- **If unanswered:** the cold-start problem has no proposed solution at all.

#### 2026-08-09 · 0-control-tower · What funds months 1 to 12 of the first locality?
- **Why:** all revenue is on the supply side, and the supply side only pays at density. There is a
  year of cost with no income, and it needs hand-built work — Nextdoor's co-founder was personally on
  the phone with the first 25 neighbourhoods. **Meena shortens that window; she does not fund it.**
- **If unanswered:** the pilot has no budget and no end date.

#### 2026-08-09 · 2-product · The cost of taking one locality to month 12 is not modelled
- **Why:** [2-product/registers/unit_economics.md](2-product/registers/unit_economics.md) now models
  the revenue side (₹150,000–300,000 per mature locality per year) but **the cost side is empty.**
  Until it exists there is no margin, only a price.
- **If unanswered:** nobody can say whether this business works at all.

#### 2026-08-09 · 0-control-tower · How far must the sharing dial move before P10 counts as true?
- **Proposal:** none — **this number is a judgement only the founder can make.**
- **Why:** P10 says trust raises neighbourhood sharing from roughly 0–2 up the 0–10 scale, and that
  where it lands is cultural. Both halves are true — **and together they are an escape hatch.** If a
  pilot moves only from 2 to 3, that reads equally well as *"a reserved community"* or as *"the
  product did not work"*, and with no number agreed beforehand every disappointing result can be
  explained away as culture. **A belief that absorbs every outcome is not being tested, it is being
  protected.**
- **What is needed:** a minimum movement, decided **before** any research runs. For example
  *"2 → 4 or better, or the thesis is in trouble."*
- **If unanswered:** the central belief of the venture cannot be falsified, so researching it would
  produce reassurance rather than information.

#### 2026-08-09 · 2-product · What does a paid provider subscription actually buy?
- **Proposal:** none. Three candidates, none chosen: priority position in the directory · more
  service areas than a free provider · faster or higher-volume enquiry handling.
- **Why:** the machinery to charge exists, but the directory residents search never reads the
  subscription field — so paying changes nothing except a badge on the provider's own profile.
- **If unanswered:** the belief that providers will pay for discovery cannot be tested, because there
  is nothing to sell. Any test today would measure willingness to pay for a badge.

#### 2026-08-08 · 0-control-tower · What does success look like?
- **Why:** every success-metric cell in [2-product/PRODUCT.md](2-product/PRODUCT.md) is empty, and
  `4-learning/` has nothing to measure against. An agent must not invent this (guardrail 5).

#### 2026-08-08 · 1-insights · Were the ten design directives findings, or bets?
- **Why:** they sit in [1-insights/sources/RESEARCH.md](1-insights/sources/RESEARCH.md) and shaped the
  whole design. They could be **insights** (evidence from desk research) or **beliefs** (things being
  bet on). They behave differently afterwards — beliefs get tested and can be contradicted; insights
  push beliefs around. **Asked on 2026-08-08, not yet answered**, so they have been filed as neither.

#### 2026-08-08 · 5-backbone · Confirm the phone-number format
- **Proposal:** `DEC-5` — store phone numbers as `+919876543210`.
- **Why:** the backend matches the number exactly and uses it as identity, so mixed formats create
  duplicate accounts. **The agent chose this and said so openly** rather than deciding silently,
  because the front-end build could not wait. Reversing it later needs a data migration.

#### 2026-08-08 · 0-control-tower · Confirm the nine beliefs
- **Why:** P1–P9 in [0-control-tower/BELIEFS.md](0-control-tower/BELIEFS.md) were extracted from the
  founder's own words in the founding brief. Extraction is interpretation, and he should check that
  what is written is what he actually believes.

---

### 📋 Smaller, but real

- **2026-08-08 · 2-product ·** No Draftbit GitHub repository exists, so the front-end mirror in
  `DEC-4` is not implemented. Needs the repository name and branch — **never the access token.**
- **2026-08-08 · 2-product ·** There is **no backup of the live user data**. Not a plan limitation —
  an absent routine.
- **2026-08-08 · 2-product ·** Workspace 26 is both the only backend and the production one. There is
  no staging. Acceptable with no users; not acceptable with them.
- **2026-08-08 · root ·** The Drive and spreadsheet mirror (setup steps 8–12) has not been run. For a
  venture whose centre of gravity is 163 code files, it may be a poor fit — worth a deliberate
  decision rather than inheriting it from the checklist.
- **2026-08-08 · 5-backbone ·** Three `UPSTREAM` findings are logged in
  [AGENT_FEEDBACK_LOG.md](AGENT_FEEDBACK_LOG.md) and need the founder's view before they go to the
  template.

## Cleared

*Cleared items move here with the decision taken — never deleted.*

#### 2026-08-08 · Adopt the Business OS template in place → **approved**, recorded as `DEC-2`
#### 2026-08-08 · Read-only access to `../business-os-template/` → **approved**
#### 2026-08-08 · Record the v1 feature set as one provisional decision → **approved**, recorded as `DEC-1`
