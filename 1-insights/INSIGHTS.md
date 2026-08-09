# INSIGHTS

> **📄 Purpose** — What real people said and did: the witness list this venture judges its beliefs against.
> **✅ What goes here** — customer insights (`CI-##`) using [../templates/insight.md](../templates/insight.md), each with its source, evidence-strength label, and the said-vs-did split.
> **🚫 What does NOT go here** — who the customer is → [SEGMENTS.md](SEGMENTS.md); the pain itself → [PROBLEMS.md](PROBLEMS.md); raw transcripts → `sources/`; beliefs → [../0-control-tower/BELIEFS.md](../0-control-tower/BELIEFS.md).
> **🔗 Related** — [SEGMENTS.md](SEGMENTS.md) · [PROBLEMS.md](PROBLEMS.md) · [registers/research_runs.md](registers/research_runs.md) · [../0-control-tower/BELIEFS.md](../0-control-tower/BELIEFS.md) · [../2-product/discovery/README.md](../2-product/discovery/README.md)
> **📌 Source of truth** — canonical for customer & market evidence.
> **🗓️ Last reviewed** — 2026-08-09

**Next free label:** CI-23.

**Beliefs are claims on trial; insights are the witnesses.** An insight never settles a belief by
itself — it pushes it toward supported or contradicted, and moves it up the evidence ladder.

## ⚠️ How to read the evidence labels here

Everything below came from **desk research** — reading, on 2026-08-09. That is our rung on the ladder.

But the *underlying* evidence varies enormously in quality, and that distinction matters more than
the label. Each row therefore carries a **source strength**:

| Source strength | Meaning |
|---|---|
| **measured at scale** *(elsewhere)* | Platform metrics or company filings — real behaviour, millions of people, but **not our users** |
| **user did** *(elsewhere)* | An experiment or a controlled outcome on a comparable population |
| **user said** *(elsewhere)* | Survey data — what people report, which is worth less than what they do |
| **desk analysis** | Commentary, industry writing, or reasoning. Weakest |

**None of it is about Viciniti's users, and none of it can be.** Nobody has used Viciniti. These are
the closest available analogues, and the gap between "a comparable population elsewhere" and "our
population here" is exactly the risk this venture is carrying.

---

# Part 1 — The three findings that should change the product

## CI-1 · Verification is achievable and does NOT produce engagement

**Nextdoor has 105 million verified neighbours and 21 million weekly active users.** That is a
**20% weekly activity rate** — four in five people who completed verification do not show up in a
given week. Weekly actives **fell 5% year on year** in Q4 2025, which the company frames as a
deliberate trade of volume for quality.

- **Source strength:** measured at scale (elsewhere) — company results, Q4 2025
- **Bears on:** **P1** (people will verify) — *supports*. **P9** (restriction is attractive) — *supports*. **P10** (the engine) — **⚠️ contradicts the naive reading**
- **The said-vs-did split, and it is the whole point:** 105 million people **did** complete a verification step. So the friction is survivable and P1 is largely answered. But verification did **not** buy engagement. **Getting verified and coming back are different problems, and Viciniti has only designed for the first.**
- **What it means here:** stop treating verification as the product. It is the entry ticket. The reason to return has to be built separately, and currently is not.

> **Nextdoor is also the honest business benchmark.** Fourteen years old, $69M revenue in Q4 2025
> (+7%), adjusted profit of $8M. A category leader with 105 million verified users is only
> marginally profitable. Whatever Viciniti's plan is, "become Nextdoor" is not obviously a
> destination worth the journey — the provider-revenue side may matter far more than the social side.

## CI-2 · Closeness drives personal sharing. Audience size does not. Verification is not mentioned.

Academic research on self-disclosure (n = 1,270, retrospective diary study of Instagram users) found
that **imagined audience *closeness* was positively related to disclosure intimacy, while audience
*size*, *diversity* and *specificity* were unassociated with it.**

- **Source strength:** user did (elsewhere) — peer-reviewed, behavioural
- **Bears on:** **P10** (the engine) — ***supports the goal, and redirects the mechanism***
- **What it means here, and this is the single most useful finding in the whole research pass:**
  1. **The objection that group size caps intimacy is empirically weak.** Size was *unassociated*. A neighbourhood of 800 is not automatically doomed to general talk. That threat to your thesis recedes.
  2. **But the lever is not verification — it is felt closeness.** A tick confirms someone is real. It does nothing to make them feel *close*. The dial moves on perceived closeness, so **the product must manufacture closeness, not just identity.**
  3. **Concrete consequence:** things that signal proximity and commonality — how near someone lives, how long they have been here, what you have in common, having seen them before — are not decoration. **They are the mechanism.** A verified badge alone is not.

## CI-3 · Design intervention beat identity verification, by a wide margin

Nextdoor's real-name-and-address policy **did not stop racial profiling.** What did was a design
change: when someone mentioned race in a Crime & Safety post, they were prompted for more specific
detail (hair, clothing, shoes) before they could post. **Racial profiling fell 75%.** Posts abandoned
before publishing **rose 50%.** Stanford's Jennifer Eberhardt, who advised them: *"people are more
likely to act on bias when they feel threatened and believe they need to act quickly… they needed to
slow people down."*

- **Source strength:** user did (elsewhere) — a controlled A/B programme with a published outcome
- **Bears on:** **P10**, **P9**, and the safety design directly
- **What it means here:**
  1. **Verified identity did not produce good behaviour.** Design did. Again: verification is necessary and nowhere near sufficient.
  2. **Friction in the right place is a feature.** Half again as many harmful posts were abandoned, and that was the *success*, not a cost.
  3. **Viciniti's safety form is already stricter than Nextdoor's fix** — no person-description field exists at all. That decision was made on reasoning in July; it now has real evidence behind it, and the evidence says go further, not softer.
  4. **The 50% abandonment number should be measured in Viciniti too.** It is a health metric, not a failure metric.

---

# Part 2 — The strongest support for the business

## CI-4 · Indian service providers demonstrably pay for discovery, at scale, today

| Platform | What providers pay |
|---|---|
| **Justdial** | ₹6,000 – ₹50,000 per year for local visibility |
| **Sulekha** | ₹10,000 – ₹40,000 subscription, **plus** up to 12% commission, **plus** pay-per-lead |
| **Urban Company** | 25–30% commission, plus training, onboarding and product fees, **plus a monthly subscription for a guaranteed job quota** — around ₹50,000 (~$600) in total costs before qualifying for work |

- **Source strength:** measured at scale (elsewhere) — published pricing and reported worker costs
- **Bears on:** **P4** (providers will pay a subscription) — **strongly supports**
- **What it means here:** this is the **best-evidenced belief in the venture.** The willingness to pay is not hypothetical; it is an existing market with published prices. Viciniti's pricing question is not *"will they pay?"* but *"what fraction of ₹6,000–50,000 can we take, for less pain?"*

## CI-5 · Providers actively resent the commission model, publicly and collectively

Urban Company partners staged **nationwide protests**; the company cut its commission cap from 35% to
25% and published a 12-point agenda in response. Reported grievances included the commission itself,
compulsory purchases, and a ₹2,000 penalty for completing fewer than 30 jobs a month.

- **Source strength:** user did (elsewhere) — organised collective action is behaviour, not opinion
- **Bears on:** **P4** — **strongly supports the anti-commission positioning specifically**
- **What it means here:** *"zero commission, ever"* is not just a preference — **it is a wedge against an incumbent whose own workforce protested in the street.** It should be said loudly in the product, not buried in a policy. This is a marketing asset that has been sitting unused.

## CI-6 · India has a measured, quantified trust deficit in online reviews

| Finding | Figure |
|---|---|
| Have encountered fake reviews | **68%** |
| Do not trust written reviews | **56%** |
| Do not trust star ratings | **65%** |
| Sceptical about review authenticity | **42%** |
| **And yet** — read reviews before buying | **>90%** |

- **Source strength:** user said (elsewhere) — large consumer surveys
- **Bears on:** **P5** (named-neighbour reviews are worth more) — **strongly supports**
- **What it means here:** the gap is real and large. People **need** reviews and **do not believe** the ones they have. A review from a verified neighbour in your own locality is precisely the antidote — and the product should make the *identifiability* the loudest thing on the review, not a small badge.

## CI-7 · Word of mouth already dominates how Indians find local services

The primary channels are **asking neighbours, friends and building caretakers**; local hardware-shop
owners keep informal contact lists. Justdial and Sulekha exist alongside this, not instead of it. The
recurring explanation: *trusted referrals reduce risk.*

- **Source strength:** desk analysis, converging across many independent sources
- **Bears on:** **P5**, **P7**, and the whole thesis — **supports**
- **What it means here:** Viciniti is **not asking people to adopt a new behaviour.** It is digitising the behaviour they already have. That is the single most favourable thing about this venture, and it is much stronger ground than "build a social network."

## CI-8 · Neighbour recommendations demonstrably drive commercial behaviour

On Nextdoor: **96%** have seen a business recommendation, **89%** value them, **79%** were influenced
to visit or use a business because of one, **71%** have shared one. Nextdoor ranks as the **#1 place
for local recommendations**, above general directories. Business pages with 5+ recommendations get
**30% higher engagement**; annual "Neighborhood Faves" winners get **6× more recommendations**.

- **Source strength:** measured at scale + user said (elsewhere) — platform's own reporting, so read with some caution
- **Bears on:** **P5** — *supports*. **P4** — *supports indirectly*
- **⚠️ The mechanic Viciniti is missing:** on Nextdoor, **recommendations themselves drive visibility** — more recommendations, more discoverability, free. That loop gives providers a reason to care from day one, before any money changes hands. **Viciniti has reviews but no such loop:** the directory ranks verified-first then by rating, and nothing a provider does short of collecting ratings changes their position.

---

# Part 3 — The evidence that should worry you

## CI-9 · Google Neighbourly had ~10 million downloads in India and was shut down anyway

Launched 2018, India-only, backed by Google's distribution. **~10 million downloads.** Answered over
a million questions. Shut down April 2020 for lack of traction. Google's own stated reasoning:
**increased urban migration, short-term leasing and busy lives had changed the dynamic of local
communities**, making information-sharing harder than expected.

- **Source strength:** measured at scale (elsewhere) — a real outcome, in India, at the exact concept
- **Bears on:** **P2**, **P3**, **P10** — **⚠️ this is the strongest contradicting evidence in the entire research pass**
- **What it means here, stated plainly:** the closest possible precedent — same country, same idea, same decade — **failed with resources Viciniti will never have.** Ten million downloads means **distribution was not the problem.** Something about repeated *need* was.
- **The one honest counter:** Neighbourly was a **pure question-and-answer product**. It had no classifieds, no provider directory, no reviews, no messaging, and no revenue relationship with anyone. Viciniti's provider layer is a different proposition — and CI-4 through CI-8 suggest that layer, not the social feed, is where the substance is. **That counter is a hypothesis, not a result.**

## CI-10 · Meta shut down Facebook Neighborhoods after about a year, concluding Groups did it better

Piloted in Canada in late 2020, rolled out through 2021, **closed 1 October 2022.** Meta's own
conclusion: the best path was to let people keep using **Facebook Groups**.

- **Source strength:** measured at scale (elsewhere)
- **Bears on:** **P3** (structured utility beats open conversation) — **⚠️ contradicts**
- **What it means here:** the company with the most behavioural data on earth ran the dedicated-neighbourhood-product experiment and concluded the **general-purpose group tool was better.** That is a direct argument against a purpose-built typed feed. Combined with CI-9, **two of the world's largest companies tried this and stopped.**

## CI-11 · Society WhatsApp groups are the real incumbent — and they are hated

Indian society WhatsApp groups function *"almost like mini-governments"* — maintenance, water,
security, vendors, festivals, disputes. They are also widely reported as **toxic**: harassment,
public shaming and bullying *"in the name of by-laws"*, with **overwhelming clutter** that makes
finding real information hard.

- **Source strength:** desk analysis + reported user complaints
- **Bears on:** **P3** — *supports*. **P7**, **P10** — *reframes*
- **What it means here, and it is a better story than the one in the charter:** the problem is **not** that neighbours have nowhere to talk. **They already talk, constantly, in a place that works badly.** The opportunity is not "connect neighbours" — it is **"the neighbourhood conversation, without the clutter and without the shouting."** Structure is the differentiator, and CI-10's warning is answered here: Facebook Groups lost to *nothing in particular*; WhatsApp groups are losing to their own dysfunction.

## CI-12 · India's specific downside risk is measured in deaths, not embarrassment

From May 2018, at least **16 lynchings and 29 deaths** in India were attributed by officials to mobs
incited by misinformation spread on WhatsApp — largely false child-kidnapping accusations.

- **Source strength:** measured at scale (elsewhere) — documented incidents
- **Bears on:** the safety design, and **P9**
- **What it means here:** Nextdoor's version of this problem was reputational; **India's version has a body count.** The July decision to have **no person-description field at all** is vindicated at the highest possible stakes — and CI-3 says go further: **slow the posting down, require specifics, and treat abandoned safety posts as a success metric.** This should also be stated openly in the product as a safety commitment; it is a genuine differentiator against WhatsApp.

---

# Part 4 — What a locality actually is

## CI-13 · Two independent sources converge on the same unit size

| Source | The number |
|---|---|
| **Indian kirana retail** — daily-needs catchment | **500–1,000 families**, within a **1–2 km radius**, competition within 500m–1km, walking distance |
| **Nextdoor** — what works socially | Minimum **10 households** to launch; works best at **100–1,000 neighbours** |

- **Source strength:** measured at scale (elsewhere), from two unrelated fields
- **Bears on:** **P2** (what a locality is) — **supports, and puts a number on it**
- **What it means here:** your definition — *the smallest area with enough daily-need businesses and enough active people* — **lands on roughly 500–1,000 households within 1–2 km walking distance.** Retail economics and social-network dynamics agree, which is a genuinely strong signal. **P2 now has a testable number instead of a description.**
- **Also note the kirana finding's own words:** the core value is *"not price but **proximity and familiarity**"* — the same two forces CI-2 identified as driving disclosure.

## CI-14 · MyGate owns the society level — but owns it as operations, not as community

MyGate serves **4 million+ households**, holds **35–40%** of the organised gated-community market,
covers roughly **60% of high-end complexes in Bangalore, Mumbai and Pune**, and earned about
**₹100 crore in FY2024** (+35%). NoBrokerHood is in **15,000+ societies**. Critically: **MyGate is
positioned as an ERP for community operations** — visitor management, payments, staff — and
NoBrokerHood as resident engagement.

- **Source strength:** measured at scale (elsewhere)
- **Bears on:** **P7** (stay above the apartment complex) — **supports, with an important qualification**
- **What it means here:** the level is genuinely occupied, and by an entrenched, funded, growing incumbent — so P7 holds. **But they occupy it with a gate-management tool, not a community.** The neighbourly conversation still happens on WhatsApp (CI-11) even inside MyGate societies. **So the competitor for conversation is WhatsApp, and the competitor for the gate is MyGate. They are not the same fight**, and Viciniti has been treating them as one.

---

# Part 5 — How it gets off the ground, and what makes people return

## CI-15 · Density beats size, and Nextdoor was hand-built neighbourhood by neighbourhood

For hyperlocal networks, **network density beats network size** — concentrated activity in one place
beats a larger dispersed base; vertical marketplaces need **hundreds in a constrained geography**, not
millions. Nextdoor's own early history: co-founder Sarah Leary was **personally on the phone with the
first 25 neighbourhoods**, telling leaders *"you need to grow the size of the neighbourhood — just two
or three people. **There's not enough people for a conversation.**"* They mailed **postcards carrying
verification codes** to confirm addresses. Critical mass is best defined as **the point where organic
growth exceeds paid acquisition.**

- **Source strength:** measured at scale + desk analysis (elsewhere)
- **Bears on:** the pilot plan directly, and **P2**
- **What it means here:** **one dense locality beats ten thin ones**, and the first ones have to be built by hand. Viciniti's launch plan already says *"build enough activity that the feed doesn't feel empty"* — this puts numbers and a method behind it. **The failure mode is spreading thin**, and that is precisely what Google Neighbourly did across Mumbai, Delhi and Bangalore at once (CI-9).

## CI-16 · What actually brings people back is an urgent, practical need

Nextdoor's highest-engagement content: **lost & found**, **items for sale or free**, **severe weather
and safety alerts**, and quirky local questions. Heartwarming rescue and helping stories drive
outsized interaction. *"People use Nextdoor when they need a quick reply on a lost pet, contractor,
school, or traffic issue."*

- **Source strength:** measured at scale (elsewhere) — platform reporting
- **Bears on:** **P3** — **supports**
- **What it means here:** the return trigger is **urgency plus a practical need**, not conversation. **Lost & found and free items are top-tier engagement drivers and are currently buried as two of seven equal categories in Viciniti.** Nothing in the product treats them as special.

## CI-17 · Reciprocity is the mechanism that makes anyone answer a stranger

People help those who have helped them; the norm is deep enough that anthropologists describe early
human survival as resting on an *"honoured network of obligation"*. Help between neighbours is
empirically **reciprocal** — given and received track each other.

- **Source strength:** user did (elsewhere) — established social psychology
- **Bears on:** **P10**, and the front end directly
- **What it means here:** **giving must be visible, and receiving must create a nudge to give back.** A recommendation you gave, a question you answered, help you provided — if these are invisible, the loop never closes. Viciniti currently records reactions and comment counts but surfaces **nothing about what a person has contributed.**

## CI-18 · The first seven days decide whether someone ever comes back

Members who take **at least three meaningful actions in their first week** — posting, replying,
joining a group, following someone — are far more likely to become habitual users. Specific personal
notifications (*"Sarah replied to your post"*) massively outperform generic ones. Over-notifying
drives people to switch notifications off entirely — a mistake Nextdoor publicly acknowledged, saying
users told them to *"get smarter on notifications."*

- **Source strength:** desk analysis + measured at scale (elsewhere)
- **Bears on:** the front end directly
- **What it means here:** **the app has one week to get three actions out of a new member.** Nothing in the current design does this deliberately — there is no first-run path that engineers three actions.

## CI-19 · Every extra signup field costs conversion, measurably

A 10% increase in onboarding friction produces a **5–7% fall in conversion**. Per Baymard, **every
field beyond the second costs roughly 8–10 percentage points.** Median drop-off across SaaS signup
flows is 60–80%.

- **Source strength:** measured at scale (elsewhere)
- **Bears on:** **P1**, **P9**, and the front end directly
- **⚠️ What it means here:** Viciniti's current signup is **phone → code → name + age + consent → choose locality → address label.** That is a long path with a consent gate in the middle, and CI-1 shows the reward for completing it is not automatic engagement. **Every step must earn its place**, and the address label in particular is optional but currently presented as part of joining.

## CI-20 · Vernacular content materially outperforms English in India

ShareChat: **180 million monthly active users**, 15 Indian languages, and **35% higher engagement
than English-only platforms**. Josh: 12 languages, **over 80% of content consumed in local dialects**.
The reported mechanism: *"in non-metro India, trust is built through language… regional consumers can
sense when content has been translated from an English-first idea."*

- **Source strength:** measured at scale (elsewhere)
- **Bears on:** **P10** — **⚠️ challenges the English-only decision**
- **What it means here, and it is uncomfortable:** **trust is the product, and language is a trust mechanism.** Shipping English-only is defensible for a metro pilot and indefensible for the tier-2 and tier-3 towns your own geography model targets. The backend is ready — every user has a language field and every service category already carries a Hindi name. **It is the front end that is English-only.**

## CI-21 · Provider verification is achievable in India without collecting documents

Address can be verified against Aadhaar, voter card, driving licence, utility bills or rental
agreements. Aadhaar verification returns only a **yes/no match** — identity confirmed without the
platform holding the underlying data. Privacy concern about Aadhaar remains active and publicly
contested.

- **Source strength:** desk analysis
- **Bears on:** **P1**, and the July decision to store **metadata only**
- **What it means here:** the metadata-only decision was right, and a **yes/no verification route exists** that does not require storing anything sensitive. It is also a **selling point worth stating in the product**, given active public concern.

## CI-22 · Nobody has solved this in India, and the field is not crowded

Google Neighbourly is gone. Facebook Neighborhoods is gone. Nextdoor has never entered India. The
remaining Indian players are adjacent rather than direct: MyGate and NoBrokerHood at the society
operations level, Justdial and Sulekha as directories, Urban Company as a managed marketplace.

- **Source strength:** desk analysis
- **Bears on:** the venture as a whole
- **What it means here, honestly, both ways:** there is **no incumbent to displace at the locality level** — and **two of the best-resourced companies on earth tried and left.** An empty field is either an opportunity or a graveyard, and the research cannot tell you which. **What it can tell you is that the social feed is the part that failed for them, and the provider layer is the part they never built.**

## Emerging signals
_None yet — everything above is desk research from established sources rather than a weak signal._

## Contradicted
_Nothing has been formally contradicted yet. **CI-9 and CI-10 are the two findings closest to
contradicting the thesis**, and both are recorded above against the beliefs they threaten._
