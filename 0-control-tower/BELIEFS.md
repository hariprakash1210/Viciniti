# BELIEFS — the belief register

> **📄 Purpose** — The numbered register of what we believe, how strongly, and how to test it.
> **✅ What goes here** — one belief per entry using the belief format, labelled `P##`.
> **🚫 What does NOT go here** — the current focus → [CHARTER.md](CHARTER.md); raw evidence → `1-insights/`.
> **🔗 Related** — [CHARTER.md](CHARTER.md) · [../1-insights/sources/RESEARCH.md](../1-insights/sources/RESEARCH.md) · [../2-product/PRODUCT.md](../2-product/PRODUCT.md) · [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md)
> **📌 Source of truth** — canonical for beliefs.
> **🗓️ Last reviewed** — 2026-08-08

**Belief format:** see [../templates/belief.md](../templates/belief.md).
**Evidence strength scale:** `founder intuition` → `desk research` → `user said` → `user did` → `measured at scale`. Only `user did` and above justifies building.
**Next free label:** P11.

> **P10 is the engine.** Most of the others describe *what* Viciniti is. P10 says *why it should
> work at all* — and if it is wrong, several of the rest fall with it. Read it first.

> ⚠️ **Read this before reading the register.** Every belief below is `unverified`, and the v1 backend
> was **already built on them** — see `DEC-1` in [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md)
> (the decision recording that the whole v1 feature set is provisional). Not one of these has been put
> to a real resident or a real provider. That is the honest position, and correcting it is what the
> review after the front-end build is for.
>
> These were drawn from the founder's own words in [../legacy/BRD.md](../legacy/BRD.md) §2 and §5.

## Belief register

```
ID: P1
Belief: Verification is the thing people actually want from a neighbourhood app — enough that they
        will complete a verification step to get in.
Why it matters: The entire product rests on it. If people will not verify, there is no trust ladder,
        reviews carry no more weight than Justdial's, and the differentiation disappears.
Status: unverified
Evidence strength: founder intuition
Supporting evidence: —
Contradicting evidence: —
Cheapest way to test: Ask 15 residents of one locality to complete a phone-plus-vouch signup with no
        product behind it, and count how many finish.
Last changed: 2026-08-08 — extracted from the founding brief during the Business OS adoption.
```

```
ID: P2
Belief: A locality is THE SMALLEST AREA THAT CONTAINS ENOUGH DAILY-NEED BUSINESSES AND ENOUGH ACTIVE
        PEOPLE TO STAND ON ITS OWN — the founder's "extended home". This is a test, applied per place,
        not a fixed administrative level.
Why it matters: It decides what a locality IS, and therefore what every feed, every listing and every
        provider service area is scoped to. Too small and the feed is empty; too large and it stops
        feeling local. It is the unit the whole product is built on.
Status: unverified
Evidence strength: founder intuition
Supporting evidence: — (the trust-spectrum walkthrough of 2026-07-14 is reasoning, not evidence)
Contradicting evidence: —
Cheapest way to test: Ask 20 residents to describe the boundary of "my area" unprompted, WITHOUT
        offering them options. Then check whether their answers match what the test predicts for that
        place. If people describe something much smaller or much larger than "where I do my daily
        errands", the test is wrong.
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
Status: unverified
Evidence strength: desk research
Supporting evidence: [../1-insights/sources/RESEARCH.md](../1-insights/sources/RESEARCH.md) — Google
        Neighbourly's failure on polite Q&A; Nextdoor's own 2025 pivot toward utility; recommendations
        being roughly 30% of Nextdoor posts. ⚠️ Not yet written up as CI-## insight records.
Contradicting evidence: — (WhatsApp groups are open-ended and thrive, which cuts the other way and
        has not been reconciled)
Cheapest way to test: Watch what people actually post in the pilot's first month against the typed
        categories, and count how much wants to be a conversation instead.
Last changed: 2026-08-08 — extracted from the founding brief during the Business OS adoption.
```

```
ID: P4
Belief: Independent local providers will pay a subscription for discovery and reputation, and would
        rather do that than surrender a commission per job.
Why it matters: It is the entire revenue model. Anti-commission is a positioning commitment, so if
        subscriptions do not sell there is no fallback already designed.
Status: unverified
Evidence strength: founder intuition
Supporting evidence: —
Contradicting evidence: —
Cheapest way to test: Offer a paid listing to 10 providers before the directory has any residents in
        it, and see how many say yes and at what price.
Last changed: 2026-08-08 — extracted from the founding brief during the Business OS adoption.
```

```
ID: P5
Belief: Reviews written by identifiable neighbours are worth materially more than anonymous reviews,
        and are the durable moat.
Why it matters: Reviews are gated behind the vouched tier because of this. The gate costs volume; if
        the belief is wrong, the gate is pure friction.
Status: unverified
Evidence strength: desk research
Supporting evidence: [../1-insights/sources/RESEARCH.md](../1-insights/sources/RESEARCH.md) — the
        fake-review economics of open platforms. ⚠️ Not yet written up as CI-## insight records.
Contradicting evidence: —
Cheapest way to test: Show the same provider twice to 20 residents — once with anonymous reviews, once
        with named neighbour reviews — and ask which they would call.
Last changed: 2026-08-08 — extracted from the founding brief during the Business OS adoption.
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
Status: unverified
Evidence strength: founder intuition
Supporting evidence: —
Contradicting evidence: —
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
ID: P10
Belief: THE MECHANISM — verification substitutes for familiarity. As a circle widens (family
        WhatsApp group → society interest group → society app → town → city), two things fall
        TOGETHER: how much people trust each other, and how personal they are willing to be. Talk
        shifts from personal to general because people will not expose themselves to strangers.
        Verification is intended to inject an ARTIFICIAL layer of trust into a wide circle — enough
        that people will share at a level normally reserved for a much smaller one, without fearing
        fraud or exposure.
Why it matters: This is the engine under the whole product. Verification, the trust ladder, vouching,
        gated reviews and the barring of providers from the feed all exist to serve it. If
        verification does NOT buy back intimacy at a wider radius, then Viciniti is a
        well-built directory with an expensive signup step, and P1, P5 and P9 largely fall with it.
Status: unverified
Evidence strength: founder intuition
Supporting evidence: —
Contradicting evidence: —
⚠️ The three ways this could be wrong — each needs separating in any test:
        (a) **Trust in the PLATFORM is not trust in the PEOPLE.** A verified badge may convince
            someone the platform is run honestly while leaving them no more willing to tell a
            stranger their flat is empty next week. The founder's own phrasing was "trust the
            platform better" — the product needs them to trust each OTHER.
        (b) **The real limiter may be AUDIENCE SIZE, not trust.** Even among 2,000 people you fully
            trusted, you would not post something personal — because it is 2,000 people. If size is
            what drives talk from personal to general, verification cannot move it, and the fix is
            smaller circles rather than stronger identity.
        (c) **Verification may not be what generates trust in the first place.** Familiarity might —
            repeatedly seeing the same names, recognising a face from the shops. If so, trust is a
            function of TIME AND ACTIVITY, and a verification badge on day one buys nothing.
Cheapest way to test: Show 20 residents two versions of the same neighbourhood post — one from
        "Ramesh K." and one from "Ramesh K. ✓ verified resident, A-block" — and ask what they would
        be willing to reply with, and what they would NOT say in either. **The gap between the two
        answers is the entire value of verification.** If there is no gap, the engine does not run.
Last changed: 2026-08-09 — stated by the founder during the belief review, in his own words. This
        was NOT in the original brief; it is the reasoning that was underneath it all along.
```

```
ID: P9
Belief: People will reject an unrestricted anonymous feed, and the restriction itself is attractive
        rather than off-putting.
Why it matters: Every gate in the product — verification, tiers, providers barred from the feed —
        assumes restriction reads as safety, not as friction.
Status: unverified
Evidence strength: founder intuition
Supporting evidence: —
Contradicting evidence: —
Cheapest way to test: In signup, measure drop-off at the verification step. High drop-off says the
        restriction is being read as friction.
Last changed: 2026-08-08 — extracted from the founding brief during the Business OS adoption.
```
