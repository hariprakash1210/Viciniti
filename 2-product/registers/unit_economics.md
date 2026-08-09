# Unit economics — does one unit of this actually make money?

> **📄 Purpose** — The cost of delivering one unit of value versus what the customer pays for it.
> **✅ What goes here** — per-unit cost breakdown, price, margin, and the volume at which it changes.
> **🚫 What does NOT go here** — overall runway and burn → `../../0-control-tower/registers/money.md`; commercial metrics → `../../4-learning/METRICS.md`; service costs → [stack.md](stack.md).
> **🔗 Related** — [stack.md](stack.md) · [../PRODUCT.md](../PRODUCT.md) · [../discovery/locality_simulation.md](../discovery/locality_simulation.md) · [../../1-insights/SEGMENTS.md](../../1-insights/SEGMENTS.md)
> **📌 Source of truth** — canonical for per-unit viability.
> **🗓️ Last reviewed** — 2026-08-09

**Why this has its own file:** a feature can pass its success metric and still lose money on every
sale. Renewal rate says customers *want* it; this file says whether you can *afford* to give it to
them. Both must be true, and they fail independently.

## ⚠️ The unit here is a LOCALITY, not a feature or a user

Established in the locality simulation of 2026-08-09
([../discovery/locality_simulation.md](../discovery/locality_simulation.md)). Viciniti's economics do
not scale with users spread across a city — **they scale with the number of localities taken from
month 1 to month 12.** Density, not size (`CI-15`).

**A locality = ~700 households within 1–2 km**, the measured kirana daily-needs catchment (`CI-13`).

**Everything below is modelling.** Nothing has been sold to anyone. **No revenue of any kind has ever
been collected by this venture.**

## Per unit — one mature locality (month 12)

Assumes 420 of 700 households active, 45 of ~55 providers listed.

| Revenue line | Low case | High case | Basis |
|---|---|---|---|
| Established tradespeople (SEG-3) | 13 paying × ₹6,000 = **₹78,000** | 22 paying × ₹12,000 = **₹264,000** | Market band is **₹6,000–50,000/yr** (`CI-4`); pricing below Justdial to win |
| Home-based micro-providers (SEG-4) | 15 × ₹200/mo = **₹36,000** | 25 × ₹200/mo = **₹60,000** | ⚠️ **No evidence whatsoever** (`PH-5`) |
| Feed advertising | ~₹43,000 *(theoretical — see below)* | ~₹65,000 *(theoretical)* | Derived from Nextdoor, adjusted for India |
| **Total, excluding advertising** | **~₹114,000/yr** | **~₹324,000/yr** | |

**Call it ₹150,000–300,000 per mature locality per year.**

| To reach | Localities needed | Households |
|---|---|---|
| ₹25 lakh/yr | ~10–17 | 7,000–12,000 |
| **₹1 crore/yr** | **~35–120** | **25,000–85,000** |

> **This is a slow, dense, repeatable business — not a viral one.** The unit is the locality, it takes
> about a year to mature, and the second is only easier than the first if the first worked.

## Cost per unit — ⚠️ not yet modelled

**The most important gap in this file.** The revenue side has been worked out; the cost of taking one
locality from month 1 to month 12 has not.

It is not zero and it is not software. Nextdoor's co-founder was **personally on the phone with the
first 25 neighbourhoods** (`CI-15`). Whatever that costs — founder time, local organisers, printed
material, incentives — **is the real number in this file**, and until it exists there is no margin,
only a price.

| Cost line | Per locality | Status |
|---|---|---|
| Founder or organiser time to reach density | ? | **not modelled** |
| Seeding incentives, printing, local events | ? | **not modelled** |
| Xano and infrastructure, apportioned | ? | Xano cost itself is `unconfirmed` and shared four ways |
| Payment collection at ₹200/month | ? | Non-trivial relative to the amount |

## The advertising arithmetic, shown in full

Because it was challenged on 2026-08-09 and the working was owed.

| Step | Working | Result |
|---|---|---|
| 1 · Nextdoor's revenue per user | **$258M FY2025 ÷ 21.0M weekly actives** | **$12.29 per weekly active per year** |
| 2 · India discount | Meta: **US & Canada $48.29/quarter vs Asia-Pacific $4.47** = 10.8×; the same series shows US&C at **15–17× Rest of World.** Take 12× | **~$1.02 per active per year** |
| 3 · This locality | 420 households × 1.2–1.5 active adults = 500–630 weekly actives | **$510–775/yr ≈ ₹43,000–65,000** |

### And that number is generous, three ways

1. **Nextdoor's $258M is not all local advertising** — much is national brands buying neighbourhood targeting. **One Indian locality has no national advertiser demand at all.**
2. **Nextdoor has 14 years of ad tooling and a sales team.** Its revenue per user rose 13% *while users fell 5%* — a mature business squeezing more from fewer. A startup gets nothing like those rates.
3. **At one locality you cannot sell advertising at all.** 500 people is not inventory; no advertiser buys it and no network meaningfully serves it. **₹43,000 is an upper bound on something unsellable.**

> **Conclusion: advertising is not a business for this venture for several years.** It becomes real at
> hundreds of thousands of users. Treating it as a near-term line would be self-deception.

## What changes the maths

| Factor | Effect | Threshold |
|---|---|---|
| **What a paid plan actually buys** | Currently **nothing** (`BUG-1`) — the directory never reads the subscription field. Until fixed, the whole SEG-3 revenue line is theoretical | Must be decided before any pricing test |
| **Time to reach month 12** | Doubles or halves the effective cost per locality | The single biggest lever, and entirely unmeasured |
| Density achieved | Below ~40% of households, providers will not pay; the feed stays empty | ~280 of 700 households |
| Whether SEG-4 pays at all | Removes ~₹36–60k per locality, i.e. a third of the low case | `PH-5` has no evidence at all |
| Locality count per organiser | Decides whether this scales or stays a lifestyle business | Unknown, and worth measuring from locality one |
