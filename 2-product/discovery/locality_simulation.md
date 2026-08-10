# The locality simulation — what Viciniti actually is, worked out from first principles

> **📄 Purpose** — The strategic reasoning behind the venture, derived by simulating one locality week by week rather than by describing the product. What the gaps are, what the product is for, where the money comes from, and what does not work.
> **✅ What goes here** — the simulation, the gaps it exposed, the revenue analysis, and the open questions it left.
> **🚫 What does NOT go here** — the segments it produced → [../../1-insights/SEGMENTS.md](../../1-insights/SEGMENTS.md); the problems → [../../1-insights/PROBLEMS.md](../../1-insights/PROBLEMS.md); the research it draws on → [../../1-insights/INSIGHTS.md](../../1-insights/INSIGHTS.md); per-locality money → [../registers/unit_economics.md](../registers/unit_economics.md).
> **🔗 Related** — [README.md](README.md) · [../../1-insights/SEGMENTS.md](../../1-insights/SEGMENTS.md) · [../../1-insights/PROBLEMS.md](../../1-insights/PROBLEMS.md) · [../../0-control-tower/BELIEFS.md](../../0-control-tower/BELIEFS.md) · [../registers/unit_economics.md](../registers/unit_economics.md)
> **📌 Source of truth** — canonical for the venture's strategic reasoning as at 2026-08-09. **Nothing here is decided** — it is the argument, not the conclusion.
> **🗓️ Last reviewed** — 2026-08-09

**How this was done, and why it matters.** Worked through with the founder on 2026-08-09, at his
request to *"imagine we are creating something from scratch"* and ignore what had already been built.
It deliberately sets the existing backend aside. **Bold numbers come from research (`CI-##`); plain
numbers are modelling and should be challenged.**

---

# The locality

**A 1.5 km circle around one kirana shop** in a mid-size Indian city — because **500–1,000 families
within a 1–2 km walking radius is the measured daily-needs catchment** (`CI-13`), and Nextdoor
independently finds **100–1,000 neighbours** is where it works. Two unrelated fields, one answer.

| | |
|---|---|
| Households | **~700** |
| Adults with a smartphone | ~1,800 |
| Tradespeople serving the catchment | ~55 |
| Overlapping WhatsApp groups | 6–8, largest ~400 members |

# The four people

Now recorded as segments in [../../1-insights/SEGMENTS.md](../../1-insights/SEGMENTS.md).

- **Lakshmi**, 42, here 8 years — *knows everyone*. The locality's search engine, and doesn't know it. **SEG-1**
- **Rohan**, 29, here 4 months — *knows nobody*. Has money, has no information. **SEG-2**
- **Suresh**, 38, plumber — pays **₹15,000/yr to Justdial** for shared leads; his real work comes from referrals he cannot influence. **SEG-3**
- **Meena**, 34, tiffin from her kitchen — 12 customers, all word of mouth, capacity for 8 more, no way to tell anyone. **SEG-4**

---

# One week, today, with no product at all

**Monday** — Rohan's geyser leaks. Three Justdial plumbers: two don't answer, one quotes ₹1,200 and
doesn't show. Two evenings lost. **Suresh is idle on Tuesday and would have done it for ₹600. They
live 900 metres apart and neither knows the other exists.**

**Tuesday** — the tanker fails. **140 messages** in the group. The driver's number is in there
somewhere; three people ask for it separately because nobody can scroll that far.

**Wednesday** — Lakshmi is asked for a maid twice, at the shop and at the gate. Same answer both
times. **This happens ~15 times a month and is recorded nowhere.**

**Thursday** — a child's cycle goes missing. Reaches maybe 300 of 1,800 adults. Nobody knows who is
in which group.

**Friday** — Rohan finally gets a plumber via the building security guard. **₹1,400 and five days.**

**Saturday** — Meena has 8 empty tiffin slots. Four households are unhappy with their current tiffin.
Neither knows about the other.

**Sunday** — *"suspicious man near the park."* No details. Forwarded to four groups within the hour.

## The four gaps that week exposes

Now recorded as problem hypotheses in [../../1-insights/PROBLEMS.md](../../1-insights/PROBLEMS.md).

1. **The knowledge exists and cannot travel** — Lakshmi knows, Rohan doesn't, 400 metres apart (**PH-1**)
2. **Supply sits idle beside unmet demand** — Suresh free, Rohan leaking, 900 metres apart (**PH-2**)
3. **There is no memory** — 15 recommendations a month, none recorded (**PH-3**)
4. **The only shared room is too loud, and occasionally lethal** (**PH-4**)

*(and a fifth, found later: **PH-5** — home earners have no way to be found at all)*

---

# The finding that decides the product's shape

**How often does a household actually need a tradesperson?** Across plumber, electrician, carpenter,
AC, pest control, painter, tutor, maid, tiffin: **roughly 10–15 times a year.** Call it once a month.

Across 700 households that is **~160 service needs a week** — a real market on one square kilometre.

**But from Rohan's side, he needs you once a month. That is not enough to form a habit.** He will
forget the product exists between geysers.

*(Which is exactly why **Nextdoor's most engaging content is lost pets, free items and safety
alerts** — `CI-16` — and not contractor searches.)*

> ## The frequency engine and the value engine
>
> **The feed and the directory are not two products, and neither is a byproduct of the other.**
>
> **The directory is the VALUE engine** — high worth per use, used once a month.
> **The feed is the FREQUENCY engine** — low worth per use, and the only reason anyone opens the app
> on a day nothing is broken.
>
> **Without the feed, the directory is a phone book he forgets.**
> **Without the directory, the feed is a noticeboard he stops glancing at** — which is precisely what
> Google Neighbourly was when it died with **ten million downloads** (`CI-9`).

*(Confirmed as landing by the founder, 2026-08-09.)*

---

# The same week, with the product — run twice

## Month 1 — 40 of 700 households, 8 providers, ~0 reviews

**Monday:** Rohan opens it. Two plumbers, no reviews. **Justdial has forty.** He goes back to Justdial
— the product cost him a step.
**Tuesday:** 40 households here, 400 in the group. Information goes where the people are.
**Wednesday:** Lakshmi isn't on it. She has never needed help finding a plumber in her life.
**Saturday:** Meena's listing reaches 40 households. One enquiry, possibly none.

> **Month 1: nothing changed. And this is normal, not failure.**
> **Google Neighbourly ran month 1 in Mumbai, Delhi and Bangalore simultaneously and never reached
> month 12 anywhere.**

## Month 12 — 420 of 700 households, 45 providers, ~600 reviews

**Monday:** Suresh appears with **23 reviews from named neighbours** and *"4 people on your street have
used him."* Enquiry 9:00, reply 9:20, **fixed that evening for ₹600.** Five days and ₹800 saved.
**Tuesday:** one post, 420 households, searchable afterwards.
**Wednesday:** Lakshmi types it **once** and 200 people read it. Her profile says she has helped 47 neighbours.
**Thursday:** the cycle reaches 420 households in three minutes and is found by evening.
**Saturday:** Meena has a **waiting list of six.**
**Sunday:** the safety post asks one question per screen. He **abandons at screen three** — which is
the win (`CI-3`: profiling down 75%, abandonment up 50%).

> **All four gaps close.**

## So the business is not "build a neighbourhood app"

> **It is: get one locality from month 1 to month 12. Then do it again.**

And month 1 is a deadlock — Rohan won't stay without reviews · reviews need residents · Suresh won't
list without residents · residents won't come without providers.

*(The way out is **density, not size** — **"hundreds in a constrained geography"**, and Nextdoor's
co-founder **personally on the phone with the first 25 neighbourhoods**: `CI-15`.)*

---

# Three things that do not close, even at month 12

## 1. The connector paradox — recorded as belief **P11**

**The person who holds the knowledge has the least need for the product.** Lakshmi already knows every
plumber. **Rohan needs it desperately and has nothing to contribute.**

> **Supply of local knowledge and demand for it are inversely correlated.**

**I believe this is why Neighbourly died**, and it was in none of the founding beliefs.

## 2. Frequency is structural

Even at month 12, Rohan needs a plumber once a month. **Only the feed changes that — and the feed
needs Lakshmis**, which loops back to problem 1.

## 3. WhatsApp does not die

**People do not leave groups.** You are an addition, not a replacement, and must be worth a *second*
app on a phone that already has the first.

---

# Where the money is

**Every rupee is on the supply side.** The residents are the product.

| Person | Money? | Reason to pay? | Verdict |
|---|---|---|---|
| **Rohan** | Yes | **None** — nobody pays a consumer subscription to find a plumber | Not a customer. **He is the audience Suresh pays to reach** |
| **Lakshmi** | — | None | Not a customer. **She is the factory** |
| **Suresh** | **₹15,000/yr already allocated** | Deciding *where*, not *whether* | **The business — at density** |
| **Meena** | No budget | Has never been offered anything at her size | **The most interesting case** |

## The four revenue threads, scored

| Thread | Verdict |
|---|---|
| **Provider subscriptions for visibility** | **The business.** Priced by the market already (`CI-4`). But worth nothing until density exists |
| **Business tools (ServicePilot-style)** | ⚠️ **The evidence says no.** Justdial sells leads. Sulekha sells leads. Urban Company's subscription buys a job quota — **leads again. Not one of them sells software.** Providers pay for *customers*, not tools. This also partly answers the long-open Vicinity/ServicePilot question |
| **Reviews and ratings** | **Not revenue — the moat.** Justdial has listings; you have listings Lakshmi vouched for. That difference is why Suresh eventually leaves rather than adding you alongside |
| **Feed advertising** | **Real, and useless for years.** See the arithmetic in [../registers/unit_economics.md](../registers/unit_economics.md). ~₹43,000/yr for one locality — and at that size it is **not merely small, it is unsellable**, because 500 users is not inventory any advertiser buys |

---

# What Lakshmi gets — and why paying her would destroy the company

She produces the asset Suresh pays for. **So share the revenue with her?**

**That idea kills the moat.** The moment she earns per recommendation, her recommendations become
advertising. Rohan cannot tell the difference, so he assumes the worst — and you have rebuilt the
thing you were founded to escape.

*(**68% have met fake reviews; 56% distrust written reviews** — `CI-6`. Being the one place that
isn't like that **is** the product. Paying for reviews is not a small compromise.)*

**Three non-monetary answers instead:**

1. **She stops repeating herself.** Fifteen times a month is a chore, not a pleasure. Say it once.
2. **She becomes visibly who she already is.** *"Helped 47 neighbours"* costs nothing and reputation is real currency in a locality. *(`CI-17` — giving creates the obligation that returns it.)*
3. **She gets the half she lacks.** She knows every plumber. **She does not know the tanker is late, or that a cycle went missing** — and the feed is exactly that.

---

# The Meena option — the cold-start wedge

**Suresh has a solution; Meena has nothing.** He is choosing between options and will only switch when
you are demonstrably better, which needs density. **She is not comparing you to a competitor. She is
comparing you to nothing.**

**And her minimum viable audience is tiny.** She needs 8 more tiffins, not 688 households.

- At 40 households, **Suresh gets nothing useful.**
- At 40 households, **Meena might get two customers — a 17% increase in her business.**

> **The micro-provider is monetisable at a density where the professional is not.**

**She solves three problems at once:** she pays (a little, on day one) · she is a **resident**, so she
adds density rather than being recruited from outside · **her listing is feed content**, which is the
frequency problem. And a fourth: **Meena and Lakshmi are often the same kind of person** — a woman at
home, embedded in the locality.

## ⚠️ The honest correction

**Meena does not fund months 1–12. 25 × ₹200/month = ₹5,000 a month. That is not a company.** And
`PH-5` has **zero supporting evidence** — the research found nothing on this group at all.

> **Nothing funds months 1 to 12 from revenue. That period is paid for by the founder.**
> **Meena does not fund the journey — she shortens it**, by producing content and paying customers at
> a density where Suresh produces neither.

**And the temptation should be named:** you *could* sell Suresh a listing on day one — Justdial's
whole sales model is selling to SMEs before value is proven. **It would work, and it would poison the
relationship you most need**, because when he sees nothing for six months he leaves and tells the
other plumbers.

---

# Open, and put to the founder on 2026-08-09

> **Does the business start with Meena or with Suresh?**
> ✅ **Answered 2026-08-10: Meena first; Suresh sold to only at ~40% density — recorded as `DEC-7`**,
> with the field afternoon as its gating first step. The reasoning below is kept as it was argued.

They need almost opposite products. **Meena needs to be findable and to look legitimate. Suresh needs
volume and a reason to leave Justdial.** Building for both at month 1 is how you serve neither.

**Also open, from earlier in the same session** — both in [../../INBOX.md](../../INBOX.md):

- **What does Lakshmi get?** The three non-monetary answers above are proposals, not decisions.
- **What funds months 1–12?**
- **Which locality goes first**, and is a 12-month first locality acceptable?
