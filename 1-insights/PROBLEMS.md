# PROBLEMS

> **📄 Purpose** — The pains we believe are real, stated so the world can prove us wrong.
> **✅ What goes here** — problem hypotheses (`PH-##`); their priority scoring; their lifecycle state; the graveyard of dropped pains with reasons.
> **🚫 What does NOT go here** — the evidence itself → [INSIGHTS.md](INSIGHTS.md); solutions → `../2-product/PRODUCT.md`; who has the problem → [SEGMENTS.md](SEGMENTS.md).
> **🔗 Related** — [INSIGHTS.md](INSIGHTS.md) · [SEGMENTS.md](SEGMENTS.md) · [../2-product/PRODUCT.md](../2-product/PRODUCT.md) · [../2-product/discovery/locality_simulation.md](../2-product/discovery/locality_simulation.md)
> **📌 Source of truth** — canonical for what hurts, and how much.
> **🗓️ Last reviewed** — 2026-08-10

**Next free label:** PH-6.
**Record format:** ⚠️ **not** [../templates/problem.md](../templates/problem.md) — that template prescribes a fenced code block, which the Sheets converter cannot read. Use the heading-and-bullet shape below. Raised upstream in [../AGENT_FEEDBACK_LOG.md](../AGENT_FEEDBACK_LOG.md).

**The product-free rule.** A problem statement must not contain your product. The test: delete your
product from the sentence — if it collapses, it was a solution in disguise and the trial is rigged.
**Every statement below has been through that test.** None mentions Viciniti, an app, or a feed.

**Write it from the witnesses, including the hostile ones.** These were distilled from the locality
simulation of 2026-08-09 ([../2-product/discovery/locality_simulation.md](../2-product/discovery/locality_simulation.md))
and from research findings `CI-1`…`CI-22`. **No real person has been interviewed**, so every one sits
at `desk research` and none may justify building anything on its own.

*(Format note: reformatted from fenced blocks to headings and bullets on 2026-08-10 so the Sheets
mirror can convert them into a table. **No content changed.**)*

---

## PH-1 — The person who knows and the person who needs are 400 metres apart, with no route between them

- **Problem hypothesis:** In a locality, the person who knows which tradesperson is reliable and the person who needs one are often 400 metres apart, and there is no route between them.
- **For segment:** SEG-2 (acute), SEG-1 (holds the answer)
- **Job to be done:** "Get a competent tradesperson to my house this week without gambling."
- **Current alternatives:** Ask a neighbour or colleague · ask the building caretaker or the hardware shop · Justdial · a society WhatsApp group · give up and tolerate the fault.
- **Evidence:** CI-7 (word of mouth already dominates service discovery in India — this is the mechanism that exists, and it works, it just doesn't scale past the people you happen to know) · CI-11 (the shared channel is cluttered and hard to search) · CI-13 (the catchment is only 1–2 km — these people are genuinely within walking distance of each other)
- **Evidence strength:** desk research
- **Open questions:** How long does a newcomer actually take to solve this, and does it hurt enough to change behaviour? Nobody has been asked.
- **Date:** 2026-08-09

## PH-2 — Tradespeople pay for shared low-quality leads while their real work arrives by referrals they cannot influence

- **Problem hypothesis:** Local tradespeople pay for shared, low-quality leads while the work that actually sustains them arrives by referral — which costs nothing, and which they have no way to increase or influence.
- **For segment:** SEG-3
- **Job to be done:** "Fill the gaps in my week without paying a percentage of every job."
- **Current alternatives:** Justdial ₹6,000–50,000/yr · Sulekha subscription plus up to 12% commission plus per-lead · Urban Company at 25–30% commission · or nothing, and rely on referrals.
- **Evidence:** CI-4 (published prices — the willingness to pay is established, not hypothetical) · CI-5 (Urban Company partners protested nationwide and forced the commission cap from 35% to 25% — the grievance is behavioural, not opinion) · CI-7
- **Evidence strength:** desk research
- **Open questions:** What would a tradesperson actually pay for locality-level visibility, and is exclusivity or trust the thing they'd pay more for? Never asked.
- **Date:** 2026-08-09

## PH-3 — A locality's accumulated judgement lives in a few heads and disappears when they move away

- **Problem hypothesis:** A locality's accumulated judgement about who is good is held verbally in a few people's heads, is re-asked from scratch by every newcomer, and disappears entirely when those people move away.
- **For segment:** SEG-1 (bears the repetition), SEG-2 (pays the cost)
- **Job to be done:** "Know what my neighbours already found out, without having to ask them."
- **Current alternatives:** Asking, repeatedly. Scrolling back through a group chat. Online reviews that most people do not believe.
- **Evidence:** CI-6 (**68% have met fake reviews, 56% distrust written reviews, 65% distrust ratings — and over 90% read them anyway.** Forced consumption despite low trust is the signature of an unmet need with no substitute) · CI-8 (79% of Nextdoor neighbours were influenced by a recommendation to use a business) · CI-7
- **Evidence strength:** desk research
- **Open questions:** Would a connector actually write things down, given writing is work and telling is not? **This is the crux of P11 and nobody has tested it.**
- **Date:** 2026-08-09

## PH-4 — The only channel a whole locality shares is too noisy to search, and unverified accusations spread faster than anyone can check them

- **Problem hypothesis:** The only channel a whole locality shares is a group chat that is too noisy to find anything in, and in which an unverified accusation can spread faster than anyone can check it.
- **For segment:** SEG-1, SEG-2 — everyone in the locality
- **Job to be done:** "Know what is happening near me, and be able to find it again afterwards."
- **Current alternatives:** Several overlapping WhatsApp groups. Nothing else.
- **Evidence:** CI-11 (society groups act as *"mini-governments"* and are widely described as toxic, with harassment, public shaming and clutter) · CI-12 (**at least 16 lynchings and 29 deaths in India since 2018** attributed to mobs incited by WhatsApp misinformation — this is the severe tail of the same problem) · CI-3 (a design intervention cut profiling 75% where identity verification alone had failed)
- **Evidence strength:** desk research
- **Open questions:** Is the clutter painful enough to justify a second app, given nobody leaves a WhatsApp group? CI-10 — Meta shut Facebook Neighborhoods concluding ordinary Groups were sufficient.
- **Date:** 2026-08-09

## PH-5 — People who earn from home cannot be found beyond the people they already know

- **Problem hypothesis:** People who earn from their own homes — tiffin, tuition, tailoring, baking — have no way to be found beyond the people they already know, because every existing platform is built for a business with a shopfront and a marketing budget.
- **For segment:** SEG-4
- **Job to be done:** "Find eight more customers within walking distance, without spending money I don't have."
- **Current alternatives:** Word of mouth. Nothing else. Not one platform serves them.
- **Evidence:** ⚠️ **NONE.** The entire 2026-08-09 research pass found nothing about this group, which is itself the finding: they are invisible to the platforms *and* to the people who write about the platforms.
- **Evidence strength:** founder intuition — **the weakest statement in this file**
- **Open questions:** Almost everything. Do they want to be found? Would they pay? How many exist per locality? Is being findable a benefit or an exposure they would rather avoid?
- **Date:** 2026-08-09

---

## Priority scoring

Scored on the simulation, not on evidence from real people. **`?` means genuinely unknown, and there
are more question marks here than any of us would like.**

| Problem | Pain sharpness | Frequency | Willingness to pay | Reachability | Rank |
|---|---|---|---|---|---|
| **PH-2** tradesperson pays for bad leads | High | Continuous | **Proven — already paying** | Good | **1** |
| **PH-3** locality's judgement is unrecorded | Medium | ~Monthly per household | None directly — but it is the moat | Hard (needs SEG-1) | **2** |
| **PH-1** knowledge can't travel | **Very high** for SEG-2 | ~Monthly | None — consumers don't pay for this | Good | **3** |
| **PH-5** home earners are invisible | ? | Continuous | ? | **Very hard** — invisible by definition | **4** |
| **PH-4** the shared channel is unusable | Medium, occasionally lethal | Daily | None | Good | **5** |

**Note what the ranking exposes.** The problem with the sharpest pain (PH-1) has **no willingness to
pay**, and the problem that pays (PH-2) is not the one users feel most. **The money and the pain sit
in different people**, which is normal for a marketplace and is the thing that makes it hard.

**PH-4 ranks last on commercial grounds and is not therefore unimportant** — it carries the only
lethal downside in the set (CI-12), and it is the one that could end the venture in a way no
spreadsheet models.

## Lifecycle

`hypothesised` → `validated` (evidence at "user did" or better) → `being solved` → `solved` / `abandoned`.

**All five are `hypothesised`.** Nothing here has reached `validated`, and nothing can until real
people are asked. **The v1 backend was nevertheless built as though PH-1 through PH-4 were
validated** — recorded honestly in `DEC-1`.

## Graveyard — dropped pains, kept on purpose

| Problem | Dropped on | Why | Would revisit if… |
|---|---|---|---|
| _(none yet)_ | | | |
