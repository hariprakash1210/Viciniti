# discovery/ — should we build it, and in what shape?

> **📄 Purpose** — Where the case for or against building something is argued, before it enters delivery. Options, trade-offs, and what the evidence says.
> **✅ What goes here** — proposals with their reasoning, each traced to the insight and belief behind it; prototypes and tests that answer "should we".
> **🚫 What does NOT go here** — the code → [../delivery/](../delivery/README.md); the decision once made → [../../5-backbone/DECISION-LOG.md](../../5-backbone/DECISION-LOG.md); the feature record → [../PRODUCT.md](../PRODUCT.md).
> **🔗 Related** — [../PRODUCT.md](../PRODUCT.md) · [../../1-insights/INSIGHTS.md](../../1-insights/INSIGHTS.md) · [../../0-control-tower/BELIEFS.md](../../0-control-tower/BELIEFS.md) · [../delivery/bugs_and_tech_debt.md](../delivery/bugs_and_tech_debt.md)
> **📌 Source of truth** — canonical for proposals not yet decided.
> **🗓️ Last reviewed** — 2026-08-09

---

# What the 2026-08-09 research says the product should change

Every item below traces to a numbered finding in
[../../1-insights/INSIGHTS.md](../../1-insights/INSIGHTS.md). **Nothing here has been decided** —
these are proposals, and structural or spending choices are the founder's.

## The one-sentence version

**The research says the provider layer is much better evidenced than the social feed, that
verification is an entry ticket rather than the product, and that the thing which makes people come
back is an urgent practical need — not conversation.**

---

# Part A — Front end, doable before the deadline

Ordered by *evidence strength × cheapness*. Every one is a screen change, not a backend change.

## A1 · Cut the signup path — it is currently too long ⭐ highest priority

**Evidence:** CI-19 — a 10% rise in friction costs 5–7% of conversions, and every field past the
second costs 8–10 percentage points. CI-1 — 105 million people got through Nextdoor's verification,
so the barrier is survivable, **but the reward for finishing is not automatic engagement.**

**Now:** phone → code → name + age + consent → choose locality → **address label** → feed.

**Proposed:** phone → code → name + age + consent → choose locality → **feed**.
**Move the address label out of signup entirely** and ask for it later, in profile, when the person
already wants something from it. It is optional in the backend already — the front end is making it
feel mandatory at the worst possible moment.

**Do not remove the consent step.** It is a legal requirement, not friction.

## A2 · Engineer three actions in the first seven days ⭐

**Evidence:** CI-18 — members who take **three meaningful actions in week one** are far more likely
to become habitual. Nothing in the current design does this on purpose.

**Proposed:** after joining, the first screen is not an empty feed. It is **three specific, tiny
asks**, each completable in seconds:

1. **"Say hello to your neighbourhood"** — a one-tap introduction post
2. **"Who's your go-to electrician?"** — recommend one provider *(this seeds the directory as a side effect)*
3. **"Welcome someone"** — react to or reply to another member's introduction

**Why this shape:** CI-17 — reciprocity is what makes anyone answer a stranger. Being welcomed
creates the obligation that makes a person welcome the next arrival. It is a loop, and it starts on
day one or not at all.

## A3 · Show closeness, not just verification ⭐ — this is the mechanism

**Evidence:** CI-2 — the decisive finding. Disclosure intimacy tracks **perceived closeness**;
audience **size was unassociated**; verification is not what the research points at. CI-13 —
the kirana catchment's stated value is *"proximity and familiarity"*, the same two forces.

**Now:** an author shows as name + avatar + a trust-tier badge.

**Proposed:** add the closeness signals, which are the actual lever:
- **"2 streets away"** or **"same block"** — proximity
- **"Living here 4 years"** — tenure
- **"You both follow…"** or **"Also in Morning Walkers"** — commonality
- **"You've seen 6 of their posts"** — familiarity through repetition

**A verified tick says "this person is real." It does not say "this person is close."** The research
says the second one is what moves the dial. **This is the single highest-leverage front-end change
in the list**, and it is presentation only — every field it needs already exists.

## A4 · Give lost & found and free items their own place

**Evidence:** CI-16 — Nextdoor's highest-engagement content is lost & found, free or for-sale items,
and urgent alerts. These are **return triggers.** Viciniti buries lost & found as one of seven equal
categories and free items inside the marketplace.

**Proposed:** promote both to the home screen — a persistent strip for *"Lost & found nearby"* and
*"Free to a good home"*, above the general feed. Category equality is a data-model idea, not a
product idea; **treat the two things people actually come back for as first-class.**

## A5 · Deliberately slow down safety posts

**Evidence:** CI-3 — prompting for specific detail cut racial profiling 75% and raised abandoned
posts 50%. CI-12 — India's version of this risk produced **at least 16 lynchings and 29 deaths** from
WhatsApp misinformation.

**Proposed:** the safety form should be **the slowest screen in the app, on purpose.** Step by step,
one field at a time — what happened, when, where, vehicle or property. Never all at once.
Show a line before posting: *"This will be seen by everyone in your neighbourhood."*

**Treat abandoned safety posts as a success metric**, not a funnel leak. Half again as many
abandonments *was Nextdoor's win.*

## A6 · Say "zero commission" loudly, where providers can see it

**Evidence:** CI-5 — Urban Company's own workforce protested nationwide over commissions; the cap
came down from 35% to 25%. CI-4 — providers currently pay ₹6,000–50,000 a year for discovery.

**Proposed:** put it on the provider signup screen as the first line, not in a policy page.
*"We never take a cut of your work. Not now, not ever."* This is the strongest competitive statement
the venture owns and it currently appears nowhere in the product.

## A7 · Make identifiability the loudest thing on a review

**Evidence:** CI-6 — in India, **56% do not trust written reviews and 65% do not trust ratings**,
yet over 90% still read them.

**Proposed:** the review author's locality and tenure should be more prominent than the star rating.
*"Priya · Indira Nagar · verified resident · 3 years here"* is the product. The stars are commodity.

## A8 · Hindi, sooner than planned

**Evidence:** CI-20 — ShareChat sees **35% higher engagement** than English-only; Josh has 80% of
content consumed in local dialects; *"in non-metro India, trust is built through language."*

**Proposed:** since **trust is the product** and language is a trust mechanism, English-only is
defensible for a metro pilot and indefensible for the tier-2 and tier-3 towns the geography model
targets. The backend is already ready — every user has a language field, every service category
carries a Hindi name. **Only the front end is English-only**, and the current build already puts all
text in one file, so this is a translation job rather than a rebuild.

## A9 · Notify less than feels natural

**Evidence:** CI-18 — over-notifying makes people switch notifications off entirely. Nextdoor
publicly conceded users told them to *"get smarter on notifications"*, and its weekly actives fell 5%
while it corrected course. Specific personal alerts far outperform generic ones.

**Proposed:** immediate notifications only for things addressed to *you* — a reply, an enquiry, a
message. Everything else daily at most. The backend defaults already do roughly this; **the front end
should not offer to turn more on during onboarding.**

---

# Part B — Backend, after the deadline

## B1 · Make recommendations drive visibility ⭐ — the missing loop

**Evidence:** CI-8 — on Nextdoor, **recommendations themselves drive discoverability**; pages with 5+
get 30% higher engagement, and annual winners get 6× more recommendations. **Viciniti has no such
loop:** the directory ranks verified-first then by rating, and nothing a provider does changes their
position.

**Why it matters more than it looks:** it gives a provider a reason to care about Viciniti **before
any money changes hands** — which is exactly what a marketplace needs during cold start, when there is
nothing to sell yet.

## B2 · Decide what a paid plan actually buys

**Evidence:** BUG-1 — a paying provider currently receives **nothing** but a badge on their own
profile. CI-4 — the market pays ₹6,000–50,000 a year, so the willingness exists.

**Three candidates, none chosen, all needing the founder:** priority position in the directory · more
service areas than a free provider · faster or higher-volume enquiry handling. **Until this is
decided, the belief that providers will pay cannot be honestly tested** — any test today measures
willingness to pay for a badge.

## B3 · Track and surface what a person has given

**Evidence:** CI-17 — neighbourly help is empirically reciprocal; giving and receiving track each
other. The product records reactions and comment counts but **surfaces nothing about what a person
has contributed.**

**Proposed:** a simple contribution count on the profile — recommendations given, questions answered,
neighbours welcomed. **Visible giving is what closes the reciprocity loop.**

---

# Part C — Strategy, and this is where the research bites hardest

## C1 · One dense locality. Not two, not five.

**Evidence:** CI-15 — **density beats size**; hundreds in a constrained geography, not thousands
spread out. Nextdoor's co-founder was personally on the phone with the first 25 neighbourhoods
saying *"there's not enough people for a conversation."* CI-9 — **Google Neighbourly spread across
Mumbai, Delhi and Bangalore at once, and thinness is a plausible reason it failed.**

**The launch plan already says "build enough activity that the feed doesn't feel empty."** The
research says the number is roughly **500–1,000 households inside 1–2 km** (CI-13), and that the
first one has to be built by hand.

## C2 · Aim at WhatsApp's dysfunction, not at MyGate

**Evidence:** CI-11 — society WhatsApp groups already act as *"mini-governments"* and are widely
described as toxic and cluttered. CI-14 — **MyGate is an operations tool** (gate, visitors, payments,
staff), not a community feed, and the neighbourly conversation happens on WhatsApp *even inside
MyGate societies.*

**This changes the pitch.** The charter frames the problem as *"the locality level has no digital
home."* The research says it **does** have one — and it works badly. *"Your neighbourhood
conversation, without the clutter and without the shouting"* is a far easier thing to sell than
*"join a new social network"*, and it answers the objection raised by CI-10, where Facebook
Neighborhoods lost to nothing in particular.

## C3 · Consider that the provider layer may be the business

**Evidence:** the two halves of the research disagree sharply.

| The social feed | The provider layer |
|---|---|
| Google Neighbourly failed with 10M downloads (CI-9) | Providers already pay ₹6K–50K/year (CI-4) |
| Facebook Neighborhoods shut after a year (CI-10) | They protest against commissions (CI-5) |
| Nextdoor: 105M verified, only 21M weekly active (CI-1) | 56–65% distrust existing reviews (CI-6) |
| Nextdoor barely profitable after 14 years (CI-1) | Word of mouth already dominates discovery (CI-7) |

**Every failure in this space was a social product. Every strong signal is commercial.** Nobody has
tried the provider layer at the locality level in India — Justdial and Sulekha are city-wide
directories with no neighbourhood identity behind their reviews.

**This is not a recommendation to abandon the feed** — the feed is what makes the reviews credible,
and credibility is the whole product. It is a recommendation to be clear-eyed about **which half is
the business and which half is the moat**, because that ordering decides what gets built next and
what gets said in marketing.

---

# What this does not tell you

**All of it is about other people, elsewhere.** Not one finding is about a Viciniti user, because
there are none. The gap between *"a comparable population somewhere else"* and *"our population
here"* is precisely the risk the venture carries, and desk research cannot close it.

**The findings that most need real testing:**
- Whether closeness signals actually move the dial here (A3), which is the mechanism itself
- Whether Indian residents will vouch for each other at the rate the trust ladder assumes
- Whether providers will pay Viciniti specifically, once there is something to buy (B2)
