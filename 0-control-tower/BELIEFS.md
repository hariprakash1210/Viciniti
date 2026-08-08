# BELIEFS — the belief register

> **📄 Purpose** — The numbered register of what we believe, how strongly, and how to test it.
> **✅ What goes here** — one belief per entry using the belief format, labelled `P##`.
> **🚫 What does NOT go here** — the current focus → [CHARTER.md](CHARTER.md); raw evidence → `1-insights/`.
> **🔗 Related** — [CHARTER.md](CHARTER.md) · [../1-insights/sources/RESEARCH.md](../1-insights/sources/RESEARCH.md) · [../2-product/PRODUCT.md](../2-product/PRODUCT.md) · [../5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md)
> **📌 Source of truth** — canonical for beliefs.
> **🗓️ Last reviewed** — 2026-08-08

**Belief format:** see [../templates/belief.md](../templates/belief.md).
**Evidence strength scale:** `founder intuition` → `desk research` → `user said` → `user did` → `measured at scale`. Only `user did` and above justifies building.
**Next free label:** P10.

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
Belief: There is an unserved level of Indian community life between the apartment complex and the
        city — the street, nagar or sector — and it is where daily needs are actually met.
Why it matters: This is the founder's "extended home" thesis and it decides what a locality IS. Get
        the level wrong and either MyGate already owns it, or it is too big to feel local.
Status: unverified
Evidence strength: founder intuition
Supporting evidence: — (the founder's trust-spectrum walkthrough, 2026-07-14, is reasoning not evidence)
Contradicting evidence: —
Cheapest way to test: Ask 20 residents to name the boundary of "my area" unprompted, and see whether
        the answers cluster at street, nagar, or town.
Last changed: 2026-08-08 — extracted from the founding brief during the Business OS adoption.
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
Status: unverified
Evidence strength: founder intuition
Supporting evidence: —
Contradicting evidence: —
Cheapest way to test: Try to seed one street-level locality and one single society in parallel and
        compare how fast each reaches a feed that does not feel empty.
Last changed: 2026-08-08 — extracted from the founding brief during the Business OS adoption.
```

```
ID: P8
Belief: "Neighbourhood" must flex by city tier — whole town in tier-3, zones in tier-2, radius or
        neighbourhood in metros.
Why it matters: It is why localities are admin-drawn in three shapes rather than one. Wrong, and
        either small towns fragment into empty feeds or metros become unusably broad.
Status: unverified
Evidence strength: founder intuition
Supporting evidence: —
Contradicting evidence: —
Cheapest way to test: Run one tier-2 and one tier-3 pilot simultaneously and compare posts per active
        member per week.
Last changed: 2026-08-08 — extracted from the founding brief during the Business OS adoption.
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
