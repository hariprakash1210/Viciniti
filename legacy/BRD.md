---
type: projects
kind: reference
title: PRJ-02 Viciniti — founding brief (BRD skeleton)
description: The founding brief for Viciniti. §1 (+§1a build directive) holds everything known; §2 interview largely answered (owner's prior-agent brief verbatim in §5); §3 requirements drafted from research + directive. BUILD AUTHORIZED 2026-07-14; assumptions → ASSUMPTIONS.md.
tags: [viciniti, brd, briefing, interview]
related: [README.md, BUILD_LOG.md, ../project_registry.md, ../PRJ-05_local_services_marketplace/local_services_saas_marketplace_concept.md]
updated: 2026-07-14
---

# Viciniti — founding brief

> **📄 Purpose** — The single founding document for Viciniti. Today it is a **skeleton**: §1 records what's already known; §2 is the briefing interview the owner answers; §3 stays empty until then.
> **✅ What goes here** — the owner's answers (written under each question), then the requirements drafted from them.
> **🚫 What does NOT go here** — project status → the parent repository's registry row (out of scope here); design/architecture → [DESIGN.md](../2-product/delivery/architecture/DESIGN.md).
> **🔗 Related** — [README.md](../README.md) · [2-product/LOG.md](../2-product/LOG.md) · PRJ-05's concept doc, which pairs "Vicinity" with "ServicePilot" (in the parent repository, out of scope here)

> ## ⚠️ NOT CURRENT — superseded 2026-08-08
>
> This document's content has been redistributed and it is kept only as the original record. Go to:
> **[0-control-tower/CHARTER.md](../0-control-tower/CHARTER.md)** for the founding idea and vision ·
> **[0-control-tower/BELIEFS.md](../0-control-tower/BELIEFS.md)** for the hunches, now P1–P9 ·
> **[2-product/PRODUCT.md](../2-product/PRODUCT.md)** for §3's requirements, now FEAT-1…FEAT-17 ·
> **[5-backbone/DECISION-LOG.md](../5-backbone/DECISION-LOG.md)** `DEC-6` for the §1a build directive.
> See [README.md](README.md) in this folder for why the original is kept whole.
> **📌 Source of truth** — canonical for WHAT Viciniti is, once §2 is answered.
> **🗓️ Last reviewed** — 2026-07-14

**Status: 🟢 BUILD AUTHORIZED (2026-07-14) — the owner supplied a prior-agent brief (verbatim in §5) and then issued the build directive (§1a): proceed with the FULL BACKEND on Xano workspace 'Viciniti' (ID 26), India-tailored (inspired by Nextdoor, not a copy), research-first, with every agent assumption logged in [assumptions.md](../5-backbone/assumptions.md) for post-build joint review. Remaining interview slivers (pilot geography, formal PRJ-05 call, MVP verification mechanism, frontend order) are deferred-not-blocking; they were tracked as Q6 in the parent repository's open questions, and now live in [INBOX.md](../INBOX.md).**

## §1 What's already known (do not re-ask)

- **Concept:** a neighbourhood-community app for **India** — Nextdoor-style (how Nextdoor operates in the US). One-liner from the owner, 2026-07-07; full briefing pending.
- **Name:** **Viciniti** (owner, 2026-07-07). Revives the earlier "Vicinity" idea from the old lab roster ("ServicePilot/Vicinity" — that mystery is closed).
- **ID history:** PRJ-02 was recycled 2026-07-07 (DEC-13) — older records' "PRJ-02" meant the Graphitease lab (now PRJ-03 v1).
- **Territory overlap (open):** PRJ-05's concept doc §20 pairs **"Vicinity" (customer app)** with **"ServicePilot" (provider app)** — Viciniti and PRJ-05 share territory. Converge-or-separate is an owner decision, deliberately deferred to this briefing.
- **House stack precedent:** the owner's other builds (PRJ-01, PRJ-03) run on **Xano** backends; not yet confirmed for Viciniti (§2 Q6).
- **Rollout order (DEC-10):** declut.ai (PRJ-03) launches first, ZetaBot (PRJ-01) second. Viciniti currently sits OUTSIDE that order (§2 Q7).
- **Kickstart:** owner instructed the kickstart 2026-07-14; Tier-1 scaffold created the same day.
- **Xano workspace:** **'Viciniti' (workspace ID 26)** on the house instance `xjxz-vayb-t3r8`, created by the owner and CLI-connected to this folder 2026-07-14 via token-free `profile.yaml` pin. Verify the pin with `xano workspace get` (NOT `profile me` — CLI 1.0.5 quirk, logged as FB-026 in the library's feedback log). Direct workspace push currently OFF (fresh-workspace default) — sandbox-first; other workspaces are out of bounds.

### §1a The build directive (owner, 2026-07-14 — supersedes "wait for the full interview")

Verbatim intent, distilled: **proceed with the backend now** on the 'Viciniti' workspace. Inspiration is **Nextdoor (US)** but **do not copy-paste** — Indian conditions and expectations differ, so take a thoughtful, research-backed approach to pick what an India-tailored app should be. **Launch strategies are explicitly deferred** ("this part we will cover later"). Do a **thorough analysis with internet research**, then **build at least the full backend**. The agent will necessarily assume many things along the way — **every assumption** (design, functions, architecture, business logic, requirements, UI/UX) and **every fork where several options existed and one was picked** must be captured; **the core idea stays as per the §5 brief**. After the build, owner + agent **review the assumptions together** and decide on each.

## §2 The founding interview (⚠️ owner — answer inline under each question)

1. **Vision.** In a paragraph: what is Viciniti, and what problem does it solve for an Indian neighbourhood that WhatsApp groups, Telegram, and apartment apps (MyGate etc.) don't already solve? Which parts of the Nextdoor model do you want, and which do you explicitly NOT want?
   - *Answer (✅ from the owner's prior-agent brief, §5):* An **India-first hyperlocal community platform**, Nextdoor-inspired: *"a trusted digital network connecting residents, neighbourhoods and nearby service providers."* Residents share neighbourhood updates, ask for help/recommendations, report local issues (safety, road closures, water problems), discover events/groups, buy-sell-exchange locally, and find + review trusted local businesses and professionals. **The differentiator is trust:** verified residents get full participation (post, comment, recommend, review); unverified users get limited browse-only access; providers are verified too — so reviews carry credibility because they come from identifiable local users. **Explicitly NOT wanted:** an unrestricted social-media feed of anonymous accounts and random reviews; Urban Company-style employed/standardised service delivery (providers keep their own identity and brand); heavy dependence on percentage commissions. The stronger framing: *"a verified hyperlocal trust network where communities exchange information and discover independent local professionals — adapted to how Indian towns and cities actually function."*
2. **First users & geography.** Who joins first — an apartment society/RWA, a street/locality, a whole city pin-code? Which city/neighbourhood is the pilot?
   - *Answer (🟡 model settled; pilot open):* The **adaptive geography model** is decided — "neighbourhood" flexes by city tier: **Tier-3/small towns** = the whole town is one community feed; **Tier-2 cities** = feeds by zones/major localities; **Tier-1/metros** = radius-based or neighbourhood-level feeds; **providers** select multiple service areas rather than being pinned to where they live. Launch strategy: pick 1–2 pilot geographies, onboard a meaningful set of verified residents AND local professionals simultaneously, build enough activity that the feed doesn't feel empty, prove trust → discovery → transactions, then replicate locality by locality. **OPEN:** which specific city/neighbourhood pilots first, and the first-cohort shape.
   - *Owner's locality philosophy (2026-07-14, walkthrough session — governs boundary policy):* A locality = the **"extended home"** — the minimum area within which most daily-need business activities are fulfilled, holding a considerable number of active people. The owner's **trust spectrum**: family WhatsApp (~99% trust, full personal sharing) → society interest groups (~80%) → MyGate-level society apps (~50-60%, admin-gated, general asks) → **the EMPTY level: street/nagar/sector (Lake View 2nd St, Indira Nagar, Domlur, Sector-14)** → town → city → metro; trust and personal sharing fall as scope widens, while recommendations/general requests rise. **Decision direction: Viciniti's locality sits ABOVE the MyGate level (never bounded to one apartment complex — that competes with MyGate/NoBrokerHood) and must thrive with the businesses required for daily needs.** Exact level (street vs nagar vs town) is deliberately open — boundary policy, not code (localities are admin-drawn at any footprint; `society` kind stays an edge-case option, not the primary unit).
3. **MVP cut.** Which capabilities are in the first shippable slice (feed/posts, classifieds/buy-sell, safety alerts, local-business/services discovery, events, groups, polls, lost-and-found…)? Which are explicitly deferred?
   - *Answer (🟢 settled by the §1a directive):* Build the **full backend** covering the §5 capability surface (resident side: community feed, local alerts, questions/recommendations, events/groups, buy-sell, provider discovery, reviews/ratings, messaging; business side: profile, service-area management, verification, enquiries/bookings, reputation) — the agent decides the internal cut and sequencing, **logging every in/out call in [assumptions.md](../5-backbone/assumptions.md)**. Frontend/UI and launch-strategy features are deferred by the owner.
4. **The PRJ-05 call (converge or separate).** PRJ-05's doc pairs Vicinity (customer side) with ServicePilot (provider side). Are Viciniti and PRJ-05 one product, two linked products, or does one get shelved? (This answer becomes a DEC row.)
   - *Answer (🟡 relationship clarified; formal call open):* The prior brief frames it as **one primary ecosystem, two user experiences**: **Vicinity** (residents/customers: feed, alerts, Q&A, events, provider discovery, reviews, messaging/bookings) and **Vicinity Business** (providers: profile, service areas, verification, enquiries, bookings, customer records, reputation, business tools). **ServicePilot** is *connected but not the same product* — a subscription-SaaS for independent professionals (bookings, customers, service records, accounts, reviews, follow-ups/reminders). Division of labour: *Vicinity brings the provider customers; ServicePilot helps the provider run the business.* **OPEN:** the formal converge-or-separate decision for PRJ-02 vs PRJ-05 (one product / two linked products / one shelved) → becomes a DEC row when made.
5. **Business model.** Free-first? Ads? Subscriptions? Local-business listings? (Note PRJ-05's anti-commission positioning if converging.)
   - *Answer (✅ direction set, still evolving):* **Anti-commission** — the owner is against depending on percentage commissions. Candidate revenue streams: monthly provider subscriptions, paid provider verification, premium/featured listings, local-business advertising, promotional placements, business-management subscriptions, paid tools for resident associations/community organisations. For ServicePilot specifically the preference is clear: **subscription revenue, not per-transaction commission**.
6. **Tech shape.** Xano backend like PRJ-01/PRJ-03? Mobile app first, web first, or WhatsApp-entry first? Any constraints (plan tier, budget)?
   - *Answer (🟡 backend settled by action; client order open):* **Backend = Xano** — the owner created workspace **'Viciniti' (ID 26)** and had it connected (§1). Plan-tier constraint assumed = the house instance's current plan (Essential-level features; no Redis-granular, no private storage — designed with fallbacks, per ASSUMPTIONS.md). **Open:** mobile vs web vs WhatsApp-entry first (backend is built client-agnostic), budget.
7. **Priority.** Where does Viciniti sit against DEC-10 (declut.ai #1, ZetaBot #2)? Does kickstarting it change that order, or is this concept-development in parallel?
   - *Answer (🟡 de-facto):* Owner ordered the build to **proceed now** (§1a) — Viciniti is actively building in parallel. **Assumed NOT to change DEC-10's launch order** (declut.ai #1, ZetaBot #2) — no DEC row touched; flagged in ASSUMPTIONS.md for the review.
8. **Trust & verification.** Nextdoor's core mechanic is verified-neighbour identity. How should Viciniti verify that a user actually lives in the neighbourhood (address proof, RWA endorsement, OTP + geo, invite-only)?
   - *Answer (🟡 model settled; MVP mechanism open):* The tiered-trust model is decided: **verified residents** = full participation; **unverified users** = limited browsing; **providers/businesses** = their own verification track. Mechanisms explored in earlier versions: invitation-based access, phone/address verification, neighbour vouching, and AI + human moderation combined. **OPEN:** which mechanism(s) actually ship in the MVP for the pilot geography.

## §3 Requirements (drafted 2026-07-14 from §1a directive + §2 answers + RESEARCH.md)

*Numbered REQs for the v1 backend. Architecture/capability mapping lives in [DESIGN.md](../2-product/delivery/architecture/DESIGN.md); every judgment call is a row in [assumptions.md](../5-backbone/assumptions.md). "Verified member" below = trust tier ≥ vouched unless stated.*

**R1 — Identity & trust ladder.** Phone-OTP signup/login (no passwords), 18+ declaration, consent capture at signup. One home locality per user. Trust tiers on the membership: `member` (OTP only) → `vouched` (N verified-neighbour vouches) → `resident_verified` (community-admin/RWA confirm or document/DigiLocker method). Posting/commenting/reacting/messaging requires ≥ member+locality; reviews and vouching require ≥ vouched. Tier and method are visible as a badge. Verification evidence stored as metadata only — never raw documents, never Aadhaar numbers (DEC-05, research §6).
**R2 — Localities.** Platform-authored (admin-only creation) localities in three shapes: `society` (gated), `locality` (open street/area), `town` (whole small town = one feed) — with city/state/pincode, geo centroid + radius, adjacency edges, and pilot/active status. Public list/search for onboarding.
**R3 — Community feed.** Typed posts — `update`, `help` (ask/offer), `ask_recommendation`, `safety` (structured incident-not-identity form: type/when/where/what, no free "suspicious person" text), `lost_found` — each with visibility scope (`locality`/`nearby`/`city`), optional images, language tag. Feed = home locality + adjacency + scope resolution, newest-first, paged. Comments, reactions (idempotent), post/comment counts via addons.
**R4 — Events & polls.** Event posts (when/where/RSVP going-interested); poll posts (2–6 options, one vote per member, live tallies).
**R5 — Groups (minimal).** Locality-scoped interest groups, `open`/`private`, join/approval, group-scoped posts; creator = group admin.
**R6 — Classifieds.** Buy/sell/free listings: category, price (fixed/negotiable/free), images, scope, lifecycle `active→reserved→sold/expired/removed` with auto-expiry; browse + search within visibility.
**R7 — Provider directory.** Provider profile (1:1 with a user account): display name, bio, categories (from a seeded ~20-category Indian home-services set), **multi-locality service areas**, contact reveal rules, verification status (separate ladder: unverified→pending→verified via document/DigiLocker/admin), rating aggregates. Directory search by locality+category for members; limited public read (name/category/rating only). Providers do NOT post into resident feeds (trust positioning).
**R8 — Reviews.** Only verified members who share/adjoin a provider's service area may review; 1–5 + text; one per author per provider (editable); provider may respond once per review; aggregates recomputed transactionally.
**R9 — Enquiries (booking-lite).** Member→provider enquiry with category + message + preferred visit window (text); provider responds/accepts/declines; statuses `new→responded→accepted→declined/completed/cancelled/expired` with auto-expiry; both sides see their lists. No slot calendar, no in-app payment for services in v1 (anti-commission; India visit-window reality).
**R10 — Messaging.** 1:1 conversations with context (`direct`/`enquiry`/`listing`); text messages; unread markers; block-safe (no messages from users you reported for harassment? — v1: report exists, hard-block deferred).
**R11 — Alerts.** Moderator/admin-authored locality alerts (severity `info`/`warning`/`critical`, expiry); critical alerts notify all locality members.
**R12 — Notifications.** In-app notification feed + per-category preferences (immediate/daily-digest/weekly/off); digest compiler task; email/SMS dispatch abstracted behind a function (stub until a provider is configured — logs + marks queued).
**R13 — Moderation & safety.** Reports with reason taxonomy incl. `hate_discrimination` and `profiling`; auto-hide at N distinct reports pending review; locality-moderator queue with act (hide/remove/restore/warn) + platform-admin override; every action audited; **IT-Rules grievance register** (contact + subject, ack ≤24h / resolve ≤15d SLA timestamps).
**R14 — DPDP.** Consent registry (purpose × notice-version × language × status, withdrawal endpoint); self-serve data export (JSON); profile correction; account deletion request → soft-delete + scheduled anonymize/hard-delete sweeper (authored community content anonymized); append-only audit log for personal-data touches; breach register table (ops-side); 18+ only; purpose-tagged data (no reuse of verification evidence for anything else).
**R15 — Provider subscriptions (revenue).** Plans (`free_trial`/`basic`/`plus`), status machine `none→trial→active→grace→expired`, manual admin activation + payment-webhook stub endpoint (provider TBD; UPI Autopay when integrated); expiry/grace task; **zero commission on any transaction anywhere**.
**R16 — Admin.** Locality CRUD + adjacency, membership verification approvals, provider verification, subscription activation, config key-values (vouch threshold, report auto-hide N, OTP TTL, quotas), dashboard counts.
**R17 — Platform hygiene.** DB-table rate limiting (OTP request/verify, posting), hashed OTPs with attempt caps + purge task, workflow tests per module, seed data (categories, config), sandbox-first deploy.

**Explicitly OUT of v1 (each logged in ASSUMPTIONS.md):** ServicePilot-depth business tools (customer records, accounting, reminders) — pending the Q4 PRJ-05 call; payment-gateway integration; push-notification infra; realtime channels; AI moderation/AI answers; news/agency accounts; Help-Map; multi-home memberships; polygon boundaries; ads system.

## §4 What happens after the briefing

1. Agent drafts the full BRD (§3) from the answers → owner reviews.
2. DESIGN.md (Tier-1 working set completes).
3. Build activation: DEC-14 kicks in — own git, private remote, "git freely" greeter, parent ignore; Xano workspace if §2 Q6 says so.
4. Registry row + Q6 closed; the PRJ-05 call recorded as a DEC-## row.

## §5 Appendix — the owner's prior-agent brief (verbatim, supplied 2026-07-14)

*The owner developed the concept with another agent earlier and pasted that agent's summary ("essentially what I communicated with it") into this session. Preserved verbatim below; the §2 answers above are distilled from it. Where §2 and this appendix ever diverge, §2 (owner-confirmed in interview) wins.*

> The core idea
>
> Vicinity was an India-first hyperlocal community platform, broadly inspired by Nextdoor.
>
> The purpose was to create a digital space where people living in the same locality could:
>
> Share neighbourhood updates and useful information
> Ask for help or recommendations
> Report local issues, safety concerns, road closures, water problems, etc.
> Discover nearby events, groups and community activities
> Buy, sell or exchange things locally
> Find trusted local businesses and professional service providers
> Review and recommend providers based on actual local experience
>
> The simplest description was:
>
> A trusted digital network connecting residents, neighbourhoods and nearby service providers.
>
> Your biggest differentiation: trust
>
> You did not want it to become another unrestricted social-media feed full of anonymous accounts and random reviews.
>
> Your model was approximately:
>
> Verified residents could post, comment, recommend and review.
> Unverified users could browse certain information but would have limited participation.
> Service professionals and businesses could also undergo verification.
> Reviews would therefore have greater credibility because they came from identifiable local users.
>
> Earlier versions also explored invitation-based access, phone/address verification, neighbour vouching and a combination of AI and human moderation.
>
> The service-provider layer
>
> A major commercial opportunity emerged around verified local professionals.
>
> For example:
>
> Electricians
> Plumbers
> Tutors
> Lawyers
> Accountants
> Photographers
> Fitness trainers
> Beauticians
> Repair professionals
> Other independent local service providers
>
> Unlike Urban Company, Vicinity would not necessarily employ, standardise or take ownership of every service delivered.
>
> It would behave more like an open local marketplace:
>
> The platform helps customers discover and connect with independent providers, while the provider continues operating under their own identity and brand.
>
> You were also against depending heavily on percentage commissions. The later direction was towards provider subscriptions, verification fees and business tools.
>
> The geography model you designed
>
> You recognised that a single geographical formula would not work everywhere in India.
>
> Your proposed structure was:
>
> Tier-3 towns or small towns: the entire town could function as one community feed.
> Tier-2 cities: feeds could be organised by zones or major localities.
> Tier-1 cities and metros: discovery could work through a radius-based or neighbourhood-level feed.
> Service providers: could select multiple areas they were willing to serve, rather than being restricted to the area where they lived.
>
> That was a genuinely important adaptation because "neighbourhood" means something very different in Tiruvannamalai, Coimbatore and Bengaluru.
>
> Product structure
>
> We had discussed keeping it under one primary ecosystem, with two user experiences:
>
> Vicinity
>
> For residents and customers:
>
> Community feed
> Local alerts
> Questions and recommendations
> Events and groups
> Service-provider discovery
> Reviews and ratings
> Messaging and possibly bookings
>
> Vicinity Business
>
> For businesses and professionals:
>
> Business profile
> Service-area management
> Verification
> Customer enquiries
> Availability and bookings
> Customer records
> Ratings and reputation
> Reminders and basic business-management tools
>
> The business-management portion later developed into a related idea called ServicePilot.
>
> Vicinity versus ServicePilot
>
> They were connected, but not exactly the same product.
>
> Vicinity was the neighbourhood network and customer-discovery platform.
>
> ServicePilot was closer to a subscription SaaS product for independent professionals, helping them manage:
>
> Bookings
> Customers
> Service records
> Accounts
> Reviews
> Follow-ups and reminders
>
> So Vicinity could bring customers to the provider, while ServicePilot could help the provider operate their business.
>
> Business model
>
> The monetisation plan was still evolving, but the possibilities discussed included:
>
> Monthly subscriptions from service providers
> Paid provider verification
> Premium or featured listings
> Local-business advertising
> Promotional placements
> Business-management subscriptions
> Paid tools for resident associations or community organisations
>
> For ServicePilot specifically, your preference became clearer: subscription revenue rather than taking a commission from every transaction.
>
> Launch strategy
>
> You did not intend to launch across India immediately.
>
> The sensible route discussed was:
>
> Pick one or two pilot geographies.
> Onboard a meaningful set of verified residents.
> Simultaneously onboard local professionals.
> Build enough neighbourhood activity that the feed does not feel empty.
> Prove that local trust leads to service discovery and transactions.
> Replicate the model locality by locality.
>
> So the project was not merely "Nextdoor for India." The stronger version was:
>
> A verified hyperlocal trust network where communities exchange information and discover independent local professionals—adapted to how Indian towns and cities actually function.
