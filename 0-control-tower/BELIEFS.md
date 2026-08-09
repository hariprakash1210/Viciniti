# BELIEFS — the belief register

> **📄 Purpose** — The numbered register of what we believe, how strongly, and how to test it.
> **✅ What goes here** — one belief per entry using the belief format, labelled `P##`.
> **🚫 What does NOT go here** — the current focus → [CHARTER.md](CHARTER.md); raw evidence → `1-insights/`.
> **🔗 Related** — [CHARTER.md](CHARTER.md) · [../1-insights/sources/RESEARCH.md](../1-insights/sources/RESEARCH.md) · [../2-product/PRODUCT.md](../2-product/PRODUCT.md) · [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md)
> **📌 Source of truth** — canonical for beliefs.
> **🗓️ Last reviewed** — 2026-08-08

**Belief format:** see [../templates/belief.md](../templates/belief.md).
**Evidence strength scale:** `founder intuition` → `desk research` → `user said` → `user did` → `measured at scale`. Only `user did` and above justifies building.
**Next free label:** P12.

> **P10 is the engine.** Most of the others describe *what* Viciniti is. P10 says *why it should
> work at all* — and if it is wrong, several of the rest fall with it. Read it first.
>
> **P11 is the obstacle.** It is the newest and, on current thinking, the hardest problem the venture
> has. It was found by simulation rather than by research, and it appears in none of the founding
> documents.

> ⚠️ **Read this before reading the register.**
>
> The v1 backend was **already built on these beliefs** — see `DEC-1` in
> [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md) (the decision recording that the
> whole v1 feature set is provisional). Eight of them were drawn from the founder's own words in
> [../legacy/BRD.md](../legacy/BRD.md); **P10 came from him directly in conversation and had never
> been written down anywhere.**
>
> **A desk-research pass ran on 2026-08-09** ([registers/research_runs.md](../1-insights/registers/research_runs.md)
> RR-2) and attached evidence to most of them — findings `CI-1`…`CI-22` in
> [../1-insights/INSIGHTS.md](../1-insights/INSIGHTS.md). Several moved from `founder intuition` to
> `desk research`, and two had their mechanism changed by what it found.
>
> **But nothing here has reached `user said` or `user did`.** Not one resident and not one provider
> has been asked anything. Every piece of evidence below is about **other people, elsewhere** — the
> closest available analogues, and no substitute for the real thing.
>
> **What the research changed most:** the mechanism in P10. Verification injects *identity*; the
> evidence says what actually moves sharing is *closeness*. The product consequences are in
> [../2-product/discovery/README.md](../2-product/discovery/README.md).

## Belief register

```
ID: P1
Belief: Verification is the thing people actually want from a neighbourhood app — enough that they
        will complete a verification step to get in.
Why it matters: The entire product rests on it. If people will not verify, there is no trust ladder,
        reviews carry no more weight than Justdial's, and the differentiation disappears.
Status: LARGELY SUPPORTED — but it was the wrong question
Evidence strength: desk research
Supporting evidence: **CI-1** — Nextdoor has **105 million verified neighbours**. People demonstrably
        will complete a verification step, at enormous scale. The friction is survivable.
Contradicting evidence: — (nothing contradicts the act of verifying itself)
⚠️ **The same finding undermines what this belief was standing in for.** Of those 105 million verified
        people, only **21 million are weekly active** — four in five do not show up in a given week.
        **Verifying and returning are different problems**, and Viciniti has designed only for the
        first. Also **CI-19**: every signup field past the second costs 8–10 percentage points, so
        path length still matters even though the barrier is survivable.
Cheapest way to test: largely answered by CI-1. The live question is no longer "will they verify?" but
        "having verified, why would they open it again next Tuesday?" — which is P10 and CI-16.
Last changed: 2026-08-09 — moved from `founder intuition` to `desk research`. The belief is close to
        settled, and the finding that settled it exposed a larger gap sitting behind it.
```

```
ID: P2
Belief: A locality is THE SMALLEST AREA THAT CONTAINS ENOUGH DAILY-NEED BUSINESSES AND ENOUGH ACTIVE
        PEOPLE TO STAND ON ITS OWN — the founder's "extended home". This is a test, applied per place,
        not a fixed administrative level.
Why it matters: It decides what a locality IS, and therefore what every feed, every listing and every
        provider service area is scoped to. Too small and the feed is empty; too large and it stops
        feeling local. It is the unit the whole product is built on.
Status: SUPPORTED, and it now has a number
Evidence strength: desk research
Supporting evidence: **CI-13** — two unrelated fields converge on the same unit. Indian kirana retail:
        a daily-needs catchment is **500–1,000 families within a 1–2 km walking radius**, and its
        stated value is *"not price but proximity and familiarity"*. Nextdoor, independently: minimum
        10 households to launch, **works best at 100–1,000 neighbours**. Retail economics and social
        network dynamics agreeing is a strong signal. **CI-14** — MyGate's 4M+ households confirm the
        society level is a real, occupied unit distinct from this one.
Contradicting evidence: **CI-9** — ⚠️ Google's stated reason for shutting Neighbourly was that
        *"urban migration, short-term leasing and busy lives had changed the dynamic of local
        communities"* — i.e. Google concluded the Indian locality bond had weakened, which is the
        opposite of this belief's premise. That is Google's interpretation of a failure, not a
        measurement, but it is the most direct challenge on record.
Cheapest way to test: Ask 20 residents to describe the boundary of "my area" unprompted, WITHOUT
        offering options — then check the answer against the 500–1,000 households / 1–2 km prediction.
        **The test is now falsifiable in a way it was not yesterday**, because there is a number to
        miss.
Last changed: 2026-08-09 — REVISED by the founder. Previously stated as a fixed list of levels
        ("street, nagar or sector"). He corrected it: the target also includes towns, and includes
        cities and metros once divided into zones where real business activity happens at scale. So
        the belief is a functional test, not a list of places. **P8 was retired into this belief** —
        it said "neighbourhood must flex by city tier", which is not a separate guess but simply what
        this test produces when applied in a small town, a mid-size city and a metro.
```

```
ID: P3
Belief: Structured utility — recommendations, help requests, safety reports, classifieds — sustains
        a neighbourhood app, whereas open-ended conversation does not.
Why it matters: It shapes the whole product surface. The feed is typed rather than free-form because
        of this belief; if it is wrong, the app is needlessly rigid.
Status: SUPPORTED on what drives returns — CONTESTED on whether structure is the answer
Evidence strength: desk research
Supporting evidence: **CI-16** — Nextdoor's highest-engagement content is **lost & found, free or
        for-sale items, and urgent safety and weather alerts**. *"People use Nextdoor when they need a
        quick reply on a lost pet, contractor, school or traffic issue."* The return trigger is urgency
        plus practical need, not conversation. **CI-11** — Indian society WhatsApp groups are widely
        described as toxic and **cluttered**, with information hard to find; clutter is the complaint,
        so structure is the answer to a real pain. **CI-8** — recommendations drive 79% of neighbours
        to visit or use a business.
Contradicting evidence: ⚠️ **CI-10** — **Meta shut Facebook Neighborhoods after about a year and
        concluded Facebook *Groups* did the job better.** The company with the most behavioural data
        on earth ran this exact experiment and chose the general-purpose open tool over the
        purpose-built one. ⚠️ Separately, 58% of active Nextdoor users report posting about politics
        somewhat frequently — conversation appears whether or not it is designed for.
        ⚠️ WhatsApp groups are open-ended and thrive.
Cheapest way to test: Watch what people actually post in the pilot's first month against the typed
        categories, and count how much wants to be a conversation instead. **CI-11 suggests the honest
        framing is not "structure beats conversation" but "structured conversation beats cluttered
        conversation."**
Last changed: 2026-08-09 — supporting and contradicting evidence added from the desk research pass.
        The belief survives but in a narrower form than written.
```

```
ID: P4
Belief: Independent local providers will pay a subscription for discovery and reputation, and would
        rather do that than surrender a commission per job.
Why it matters: It is the entire revenue model. Anti-commission is a positioning commitment, so if
        subscriptions do not sell there is no fallback already designed.
Status: STRONGLY SUPPORTED — the best-evidenced belief in the venture
Evidence strength: desk research
Supporting evidence: **CI-4** — Indian providers already pay for discovery, at published prices:
        Justdial **₹6,000–50,000/year**, Sulekha **₹10,000–40,000** plus up to 12% commission plus
        pay-per-lead, and Urban Company partners pay around **₹50,000** in total fees *including a
        monthly subscription for a guaranteed job quota*. **CI-5** — Urban Company's workforce
        protested nationwide against commissions and forced the cap down from 35% to 25%, so the
        anti-commission position is a wedge against a real, felt grievance. **CI-7** — word of mouth
        already dominates service discovery in India, so the demand side exists. **CI-8** —
        recommendations influenced 79% of Nextdoor neighbours to visit or use a business.
Contradicting evidence: ⚠️ **CI-1** — Nextdoor itself, the category leader, is only marginally
        profitable after 14 years and monetises through advertising rather than provider
        subscriptions. Willingness to pay existing in the market is not the same as this product
        capturing it.
⚠️ **BLOCKED FROM TESTING.** BUG-1: a paid subscription currently buys a provider **nothing** — the
        directory never reads the subscription field. Any test run today measures willingness to pay
        for a badge. **Decide what a plan buys before testing this** (see `2-product/discovery/`, B2).
Cheapest way to test: once B2 is decided — offer the paid plan to 10 providers before the directory
        has any residents in it, and see how many say yes and at what price. The market price band
        from CI-4 gives a real anchor to test against.
Last changed: 2026-08-09 — moved from `founder intuition` to `desk research`; strongest support in the
        set, and a blocker on testing it identified.
```

```
ID: P5
Belief: Reviews written by identifiable neighbours are worth materially more than anonymous reviews,
        and are the durable moat.
Why it matters: Reviews are gated behind the vouched tier because of this. The gate costs volume; if
        the belief is wrong, the gate is pure friction.
Status: STRONGLY SUPPORTED — the gap it addresses is measured
Evidence strength: desk research
Supporting evidence: **CI-6** — India has a quantified trust deficit in online reviews: **68%** have
        met fake reviews, **56%** do not trust written reviews, **65%** do not trust star ratings —
        **and over 90% still read them before buying.** People need reviews and disbelieve the ones
        they have. **CI-7** — the existing trusted mechanism is already asking a neighbour, so this
        digitises a behaviour rather than inventing one. **CI-8** — 79% of Nextdoor neighbours were
        influenced by a recommendation to visit or use a business, and Nextdoor ranks #1 for local
        recommendations above general directories.
Contradicting evidence: — (nothing found contradicting it)
Design consequence, from CI-6: **make identifiability louder than the star rating.** *"Priya · Indira
        Nagar · verified resident · 3 years here"* is the product; the stars are commodity. The
        current front end reverses that emphasis.
Cheapest way to test: Show the same provider twice to 20 residents — once with anonymous reviews, once
        with named neighbour reviews — and ask which they would call.
Last changed: 2026-08-09 — moved from `founder intuition` to `desk research`; strongly supported, with
        a concrete design consequence attached.
```

```
ID: P6
Belief: Providers serve several localities rather than only the one they live in, so service area
        must be a choice they make, not a consequence of their address.
Why it matters: It is built into the data model (`provider_area` is many-to-many). Cheap to hold, but
        if providers really are single-locality the directory is needlessly complicated.
Status: unverified
Evidence strength: founder intuition
Supporting evidence: —
Contradicting evidence: —
Cheapest way to test: Ask 10 providers how far they travel for work in a normal week.
Last changed: 2026-08-08 — extracted from the founding brief during the Business OS adoption.
```

```
ID: P7
Belief: Viciniti's locality must sit ABOVE the single apartment complex, because that level is
        already held by MyGate and NoBrokerHood.
Why it matters: It rules out the easiest possible go-to-market — one society at a time — in favour of
        a harder one. That is an expensive constraint to be wrong about.
        ⚠️ **This is a separate belief from P2 on purpose, because it is a different KIND of reason.**
        P2's test asks what makes a community work. This asks where we can win. They can disagree: a
        large gated township with 3,000 residents, its own shops and a clinic would PASS P2's test —
        enough daily-need businesses, enough active people — and is still ruled out here, purely
        because a competitor already occupies it. A competitive judgement is not a community-design
        judgement, so it is tested separately.
Status: SUPPORTED — with a qualification that changes who the competitor is
Evidence strength: desk research
Supporting evidence: **CI-14** — MyGate serves **4 million+ households**, holds 35–40% of the
        organised gated-community market, covers roughly **60% of high-end complexes in Bangalore,
        Mumbai and Pune**, and grew revenue 35% to ~₹100 crore in FY2024. NoBrokerHood is in 15,000+
        societies. The level is genuinely occupied by a funded, entrenched, growing incumbent.
Contradicting evidence: — but see the qualification, which matters more than a contradiction would.
🔁 **THE QUALIFICATION.** CI-14 also shows **MyGate occupies that level as an operations tool** —
        gate, visitors, payments, staff — not as a community. And CI-11 shows the neighbourly
        conversation still happens **on WhatsApp, even inside MyGate societies.** So the level is
        taken for *operations* and wide open for *conversation*. **The competitor for the gate is
        MyGate; the competitor for the conversation is WhatsApp — and they are not the same fight.**
        This venture has been treating them as one. See `2-product/discovery/` item C2.
Cheapest way to test: Seed one street-or-sector-level locality and one single large society in
        parallel, and compare how fast each reaches a feed that does not feel empty. Separately, ask
        10 residents of a MyGate-enabled society whether they would want a second app at all.
Last changed: 2026-08-09 — clarified by the founder's correction: this stays separate from P2
        because its justification is competitive, not functional.
```

```
ID: P8
Belief: "Neighbourhood" must flex by city tier — whole town in a small town, zones in a mid-size
        city, radius or neighbourhood in a metro.
Why it matters: —
Status: RETIRED — merged into P2 on 2026-08-09
Evidence strength: —
Supporting evidence: —
Contradicting evidence: —
Cheapest way to test: —
Last changed: 2026-08-09 — RETIRED, not disproved. This was never a separate guess. It is what P2's
        test produces when applied in different places: the whole town in Tiruvannamalai, a zone in
        Coimbatore, one sector in Bengaluru. Testing it would be testing a consequence rather than a
        cause. The kept row is P2. (Guardrail 4 — a retired belief is marked, never deleted, so the
        reasoning stays visible.)
```

```
ID: P11
Belief: THE CONNECTOR PARADOX — in any locality, the supply of local knowledge and the demand for it
        are INVERSELY CORRELATED. The person who knows which plumber turns up and which maid is
        reliable (SEG-1, long-tenured, embedded) **has almost no need for a product that tells her.**
        The person who needs it desperately (SEG-2, newly arrived) **has nothing to contribute.**
        So every household that would make the product valuable has the weakest reason to join, and
        every household that joins eagerly arrives empty-handed and makes it thinner.
Why it matters: This is the cold-start problem stated precisely, and it is **structural, not a
        marketing difficulty.** No amount of distribution fixes it — Google Neighbourly had ten
        million downloads and died (CI-9). If the connector never joins, the reviews never exist, the
        feed stays empty, and the newcomer leaves in week two. **Month 12 never arrives.**
Status: unverified — and unlike the others, this one predicts a FAILURE MODE rather than an opportunity
Evidence strength: founder intuition *(derived by simulation, 2026-08-09 — not from research)*
Supporting evidence: **CI-9** — Google Neighbourly reached ~10 million downloads and still failed;
        distribution was demonstrably not the constraint, which is consistent with the constraint
        being contribution. **CI-1** — Nextdoor has 105 million verified users and 21 million weekly
        active; the overwhelming majority joined and then contributed nothing. **CI-17** — reciprocity
        is what makes people give, which implies the connector needs to *receive* something first.
Contradicting evidence: — (none found, and none looked for; this belief post-dates the research pass)
⚠️ **The dangerous corollary.** The obvious fix — pay the connector per recommendation — **would
        destroy the moat.** The moment Lakshmi earns per recommendation, her recommendations become
        advertising, and CI-6 says India already disbelieves reviews (56% distrust written reviews,
        65% distrust ratings). **Being the one place that is not like that IS the product.** So the
        incentive must be non-monetary, which is a much harder design problem.
Three candidate answers, all unproven, none decided:
        (a) **Stop her repeating herself** — 15 times a month is a chore; say it once
        (b) **Visible status** — "helped 47 neighbours"; reputation is real currency in a locality
        (c) **Give her the half she lacks** — she knows the plumbers, not that the tanker is late
Cheapest way to test: Find 5 genuine connectors in one locality and ask them directly what they get
        out of answering the same question fifteen times a month — and whether writing it down once
        would be a relief or just more work. **One afternoon, and it tests the venture's hardest
        problem.** Note this is also the group hardest to reach, which is itself part of the finding.
Last changed: 2026-08-09 — created from the locality simulation. **Not present in any founding
        document**, and on current thinking the largest single risk to the venture.
```

```
ID: P10
Belief: THE MECHANISM — verification moves a community UP A SCALE of sharing; it does not flip a
        switch. Picture a dial from 0 to 10, where 0 is purely general ("anyone know a good
        electrician?") and 10 is deeply personal (what you tell close friends). WhatsApp proves the
        dial exists inside ONE platform: a family group sits near the top, a 200-person purpose-built
        group sits far lower — same app, different position, because the GROUP differs.
        **Neighbourhood-level communication today sits at roughly 0–2.** Viciniti's job is to raise
        it — to 6, or 8 — by infusing trust that the neighbourhood level does not naturally have.
        **Never to 10, and 10 is not promised.**
        **Where a community finally lands is CULTURAL, not technical.** One settles at 6, another at
        8, according to how open that community naturally is. That is the community finding its own
        level. The product's only job is to remove the barrier holding it ARTIFICIALLY low.
Why it matters: This is the engine under the whole product. Verification, the trust ladder, vouching,
        gated reviews and barring providers from the feed all exist to serve it. If trust does not
        move the dial, Viciniti is a well-built directory with an expensive signup step, and P1, P5
        and P9 largely fall with it.
Status: GOAL SUPPORTED — MECHANISM REDIRECTED
Evidence strength: desk research
Supporting evidence: **CI-2 — the single most useful finding of the research pass.** Peer-reviewed
        work on self-disclosure (n = 1,270) found that **imagined audience *closeness* is positively
        related to disclosure intimacy, while audience *size*, diversity and specificity are
        unassociated with it.** Two consequences: (i) **objection (b) below is empirically weak** — a
        neighbourhood of 800 is not doomed to general talk by its size alone, which removes a serious
        threat to this belief; (ii) **the lever is felt closeness, not verification.**
Contradicting evidence: ⚠️ **CI-1** — Nextdoor has 105 million verified neighbours and only 21 million
        weekly active. **Verification at enormous scale did not produce engagement.**
        ⚠️ **CI-3** — Nextdoor's real-name-and-address policy **did not stop racial profiling**; a
        *design* change did, cutting it 75%. Verified identity did not produce good behaviour.
        ⚠️ **CI-9** — Google shut Neighbourly after ~10 million Indian downloads, concluding local
        community bonds had weakened. The closest precedent to this belief, in this country, failed.
        ⚠️ **CI-20** — in non-metro India *"trust is built through language"*, and vernacular platforms
        see 35% higher engagement. If trust is the product, an English-only front end works against
        the mechanism.

🔁 **THE MECHANISM THIS BELIEF NAMES MUST CHANGE.** The belief says *verification* injects trust. The
        evidence says verification injects **identity**, which is not the same thing and does not move
        the dial by itself (CI-1, CI-3). What moves disclosure is **perceived closeness** (CI-2).
        **So the product must manufacture closeness, not merely confirm identity** — proximity
        ("2 streets away"), tenure ("living here 4 years"), commonality ("also in Morning Walkers"),
        familiarity through repetition. Every one of those fields already exists in the backend and
        none is shown. See `2-product/discovery/` item A3 — **the highest-leverage change available.**

⚠️ **THE THRESHOLD MUST BE SET BEFORE ANY RESEARCH — and only the founder can set it.**
        The cultural-ceiling clause is true AND it is an escape hatch. If a pilot community moves
        only from 2 to 3, that reads equally well as "they are a reserved community" or as "the
        product did not work" — and with no number agreed in advance, every disappointing result can
        be explained away as culture. **A belief that absorbs every outcome is not being tested, it
        is being protected.** So: what minimum movement counts as this belief holding up? Written
        afterwards, the answer will always be whatever we happened to get.
        **Not recorded — queued in [../INBOX.md](../INBOX.md).**

⚠️ Three ways this could still be wrong, each needing separating in any test:
        (a) **Trust in the PLATFORM is not trust in the PEOPLE.** A badge may convince someone the
            app is run honestly while leaving them no more willing to open up to a neighbour. The
            founder's own phrasing was "trust the platform better" — the product needs them to trust
            each OTHER.
        (b) **Group SIZE may be doing the work, not trust.** Big groups sit low on the dial anyway —
            WhatsApp shows exactly that. So is the neighbourhood at 2 because trust is missing, or
            because 2,000 people is simply a lot of people? These are separable, and separating them
            is the point of the test below.
        (c) **Familiarity, not verification, may be what generates trust.** Seeing the same names
            week after week; recognising a face from the shops. If so, trust is a function of TIME
            AND ACTIVITY, and a badge on day one buys nothing.

Cheapest way to test: **Compare two groups of the SAME SIZE but different familiarity.** An
        established society WhatsApp group of ~200 people who know each other, against a
        neighbourhood group of ~200 who do not. Score a week of messages in each on the 0–10 scale.
        **If size alone drove the dial, both would sit at the same level.** Any gap is what
        verification is trying to manufacture — measured before anything is built.
        *(A weaker, faster version: show 20 residents the same post from "Ramesh K." and from
        "Ramesh K. ✓ verified resident, A-block" and ask what they would reply. That measures what
        people SAY they would do, which is worth much less than what they actually did.)*
        **Repeat in two culturally different places** — the ceiling should differ, and that
        difference is a prediction rather than a surprise.
Last changed: 2026-08-09 — REVISED by the founder, same day it was created. The first version framed
        this as a yes-or-no — does verification unlock personal sharing — and illustrated it with
        "my flat is empty next week", which overstated the claim badly. He corrected it: he never
        asked for the top of the dial. It is a RANGE, the movement matters rather than the
        destination, and the ceiling is set by culture. This also absorbed objection (b): big groups
        sitting low is expected, not contradictory, which turned a loose objection into a sharp,
        testable comparison.
```

```
ID: P9
Belief: People will reject an unrestricted anonymous feed, and the restriction itself is attractive
        rather than off-putting.
Why it matters: Every gate in the product — verification, tiers, providers barred from the feed —
        assumes restriction reads as safety, not as friction.
Status: PARTIALLY SUPPORTED — people accept the restriction; it just does not do the work
Evidence strength: desk research
Supporting evidence: **CI-1** — 105 million people completed Nextdoor's verification, so restriction
        is clearly not fatal to adoption. **CI-6** — 56–65% of Indians distrust reviews and ratings,
        so appetite for something more trustworthy is real. **CI-12** — India's WhatsApp
        misinformation deaths give restriction a much stronger justification here than in the US.
Contradicting evidence: ⚠️ **CI-3** — restriction and real names **did not** produce good behaviour on
        Nextdoor; racial profiling persisted until a *design* intervention fixed it. ⚠️ **CI-1** —
        accepting the restriction did not translate into using the product.
🔁 **Refinement, from CI-3:** the useful version of this belief is not "restriction is attractive" but
        **"friction placed at the right moment improves behaviour"** — Nextdoor's slow-down raised
        abandoned harmful posts by 50%, and that was the win. See `2-product/discovery/` item A5.
Cheapest way to test: In signup, measure drop-off at the verification step. Separately, and more
        usefully, measure **abandoned safety posts** — a rising number is a good sign, not a leak.
Last changed: 2026-08-08 — extracted from the founding brief during the Business OS adoption.
```
