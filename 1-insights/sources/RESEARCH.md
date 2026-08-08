---
type: projects
kind: reference
title: PRJ-02 Viciniti — research digest (Nextdoor model + India landscape)
description: Distilled findings from the 2026-07-14 research pass (two web-research agents) that shape the backend design — Nextdoor mechanics worth taking/dropping, India competitor lessons, RWA reality, verification legality, DPDP/IT-Rules obligations, provider economics.
tags: [viciniti, research, nextdoor, india, dpdp, verification]
related: [BRD.md, DESIGN.md, ASSUMPTIONS.md]
updated: 2026-07-14
---

# Viciniti — research digest (2026-07-14)

> **📄 Purpose** — The evidence base behind DESIGN.md. Two agent reports (Nextdoor product mechanics; India hyperlocal landscape) distilled to what changes design decisions. Citations kept for the load-bearing claims.
> **✅ What goes here** — findings + the design directives they imply.
> **🚫 What does NOT go here** — the decisions themselves → [DESIGN.md](../../2-product/delivery/architecture/DESIGN.md) + [assumptions.md](../../5-backbone/assumptions.md); founder intent → [CHARTER.md](../../0-control-tower/CHARTER.md).
> **🔗 Related** — [CHARTER.md](../../0-control-tower/CHARTER.md) · [BELIEFS.md](../../0-control-tower/BELIEFS.md) · [DESIGN.md](../../2-product/delivery/architecture/DESIGN.md) · [assumptions.md](../../5-backbone/assumptions.md) · [../INSIGHTS.md](../INSIGHTS.md)

> ⏸ **This is raw source material, not yet converted into insight records.** Its findings still need
> to become numbered `CI-##` entries in [../INSIGHTS.md](../INSIGHTS.md). That work is blocked on one
> question the founder has not answered: were the ten design directives *findings* or *bets*? See
> [../../INBOX.md](../../INBOX.md).
> **📌 Source of truth** — for research findings only; sources cited inline (fetched 2026-07-14; UNVERIFIED flags preserved).
> **🗓️ Last reviewed** — 2026-07-14

## 1. The one-paragraph thesis

Every pure "neighbourly conversation" play in or near India has died (Google Neighbourly, Mumbai 2018–20, TechCrunch; Facebook Neighborhoods, global shutdown 2022) while **utility-first** locals thrive: MyGate (₹173.5 Cr FY25 revenue, ~5M households — but 65–70% of revenue is *ads*, not SaaS; Inc42), Lokal (tier-2/3 jobs/classifieds/matrimony), Public (60M users on official+news content). The default incumbent is the free **WhatsApp RWA group**. Nextdoor itself proves the trust asset: verified-address graph, recommendations = **~30% of all posts** (Nextdoor press release 2025), and its 2025 pivot re-positions it as a **utility** (Alerts/News/AI-Faves), not a social feed. **Viciniti therefore = verified trust graph + provider discovery + structured utility posts (recommendations, classifieds, alerts, events) — chat is not the product.** A live funded competitor exists: **Shuru** (Indore, ₹29 Cr Series A May 2025, "WhatsApp+Nextdoor+Justdial", tier-2/3, trust layer thin) — differentiation must be **verification depth + provider economics**.

## 2. What to TAKE from Nextdoor (mechanics)

- **Verification as a write-gating state machine.** Unverified accounts can browse but not post/comment/react/join. Multiple pluggable evidence methods (phone, address-match, doc upload, postcard). → users carry `verification` state; every write endpoint gates on it.
- **Per-object visibility scopes on a locality adjacency graph.** Post scope ∈ {neighborhood, nearby, anyone}; groups pick {neighborhood, nearby, city} at creation (then immutable); classifieds are distance-based; one home neighborhood per user, derived from verified address. Geography = polygons + adjacency + per-object scope, never a simple user radius.
- **Structured Safety form as a SAFETY feature** (not UX sugar): behavior-first intake; mentioning race requires ≥2 other descriptors; cut profiling posts ~75% in tests (Slate/HBR/NPR); "Forward to Police" was removed entirely in 2020. → ship structured safety posts + no police-forwarding **from day one**.
- **Consensus moderation:** reported content → review queue → multiple moderator votes, no single-actor removal; appeals; ~200k volunteer moderators handle 90% of reports (2024 transparency report). Pre-publish AI "Kindness Reminder" nudge = highest-leverage moderation surface (36% edit/withhold).
- **Business/agency accounts are separate classes with asymmetric rights** — businesses can't flood the resident feed (≈2 organic posts/month at ~2 mi); monetization attaches to the business class (ads ~$69M/quarter, Q3 2025; sponsorships, Local Deals, self-serve ≈60%).
- **Digest-first notifications:** Nextdoor's notification spam is its most-hated trait; in 2025 it deliberately cut volume and accepted a WAU decline. → per-category × channel × frequency preference matrix; digest defaults.

## 3. What to NOT copy (Nextdoor failure modes + India overlays)

- **Fear-first engagement** (crime content drives opens, poisons brand) — in India this compounds into **communal risk**: RWA WhatsApp groups are documented vectors of anti-minority campaigns and election misinformation (ThePrint, The Quint). → no unstructured "suspicious person" category, no caste/religion profile fields, structured incident-not-identity reports, locality-scoped virality.
- **Volunteer-moderator fiefdoms** (lead cliques, censorship scandals) → consensus voting + audit trail + appeals are the copyable countermeasures.
- **Polygon politics / digital gated communities** (leads gerrymandering boundaries) → **boundary authority stays with the platform**, not resident leads. Indian gated societies would replicate this instantly.
- **Notification-driven growth** → digest-first (above).

## 4. India landscape lessons (per competitor)

| Player | Niche | Lesson for Viciniti |
|---|---|---|
| MyGate (₹173.5 Cr FY25, ~5M households) | gated-society OS (gate entry = daily utility) | RWA committee is the distribution channel; ads pay, SaaS doesn't; community tab rides on utility |
| NoBrokerHood | society OS as ecosystem cross-sell | verified-resident base is a services springboard |
| ApnaComplex (ANAROCK) | society accounting | don't rebuild accounting — 3 funded players own it |
| Kutumb (10M MAU claimed, UNVERIFIED) | identity communities (caste/occupation) | Indians join identity groups more readily than geography; geography alone is a weak bond outside societies |
| Lokal (₹120 Cr Series B) | tier-2/3 vernacular classifieds/jobs/matrimony | small-town killer content is transactional |
| Public/Inshorts (60M claimed) | official + local news | official-content distribution scales; monetization hard |
| Google Neighbourly (†2020) | neighbourhood Q&A | polite Q&A with no daily utility does not retain Indians |
| CommonFloor (†2016 into Quikr) | community → listings drift | community couldn't out-monetize classifieds on the same asset |
| **Shuru** (₹29 Cr Series A 2025, tier-2/3) | the live Nextdoor-for-India | thesis is investable NOW; win on trust depth + provider economics |
| WhatsApp/Telegram groups | THE incumbent | beat it with verification, searchable archives, structured requests, provider discovery — things group chat structurally can't do |

## 5. RWA / society operational reality

- RWAs: voluntary, registered under Societies Registration Act 1860 (state variants; Maharashtra = cooperative law); general body elects committee (president/secretary/treasurer); committees run on WhatsApp + Excel; politics are factional → **admin-neutrality features matter**.
- MyGate onboarding pattern: society signs; residents self-register; **society admin approves each resident against a flat number** — the strongest residency-proof mechanism in gated India (~5M households proven).
- **Non-gated streets (most of India): no legal association**; admin unit = municipal ward + councillor; informal elders + WhatsApp. → **RWA endorsement cannot be the only verification path; need a ladder.**

## 6. Verification ladder (practicality × legality, 2026)

1. **Phone OTP (+ geo attestation)** — universal, DPDP-light; proves presence not residency → baseline "member".
2. **Neighbour vouching (N verified neighbours)** — extends into non-RWA streets; cap vouch power, audit patterns (exclusion risk) → "vouched".
3. **Community-admin / RWA confirm** (MyGate model) — strongest where societies exist → "resident-verified".
4. **Document upload** — forgeable + every stored doc is DPDP liability → store extraction results/metadata, not documents.
5. **DigiLocker** — the legally cleanest strong tier (user-consented pull incl. offline Aadhaar XML; DPDP Rules themselves point at DigiLocker-style tokens) → for high-trust roles (providers, admins). Integration later; model it as a method now.
6. **Direct Aadhaar authentication — DO NOT BUILD ON IT.** Post-Puttaswamy §57 struck down; the Jan 2025 Amendment Rules reopen it only via ministry-approved proposals (MeitY portal) — unlikely for a seed-stage app (Khaitan & Co). **Never store Aadhaar numbers** (also DEC-05).

## 7. DPDP Act 2023 + IT Rules 2021 → backend obligations

**Status:** DPDP Rules notified 14 Nov 2025; Consent-Manager registration from Nov 2026; core fiduciary obligations bind by ~13–14 May 2027 (SAM & Co; India Briefing). An app launching 2026 should be **born compliant**.

- **Consent registry:** user × purpose × notice_version × language × status(granted/withdrawn) × timestamps; withdrawal as easy as grant; notices available in 22 scheduled languages eventually.
- **Purpose limitation:** verification evidence never reused for marketing; ad targeting needs its own consent.
- **Data-principal rights:** self-serve export, correction, **erasure** (soft-delete → scheduled hard-delete/anonymize cascade; policy call: anonymize authored community content), grievances ≤90 days.
- **Breach pipeline:** notify users without delay + Board report within **72h** → breach register + notification templating.
- **Children:** verifiable parental consent + total ban on tracking/targeted ads for <18 (₹200 Cr penalties) → **18+ only at signup** (declaration), no DOB storage (minimization).
- **IT Rules 2021 (any UGC host):** published T&Cs; **Grievance Officer named in-app; acknowledge 24h, resolve 15 days**; takedown workflows (24h for impersonation/nudity classes); SSMI extra duties only above 50 lakh users → grievance register with SLA timers + moderation queue from v1 = safe-harbour insurance.
- **Processing/audit logs ≥1 year**; keep data in Indian regions (cheap + future-proof).

## 8. Provider economics (the revenue side)

- **Urban Company:** 25–30% commission, chronic partner protests (Insta Maids ₹49/hr backlash 2025), yet IPO'd at ~₹24,000 Cr (Sept 2025, 103× subscribed) — consumers love managed quality; **providers resent the take-rate → that resentment is Viciniti's recruiting pitch.**
- **Justdial/Sulekha:** paid listings / pay-per-lead; SMB complaints — fake leads, one lead resold to many, hard-to-cancel mandates (Justdial Trustpilot ~1.4/5). **Lead-gen misaligns incentives.**
- **The anti-commission subscription case:** providers already pay (JD packages, Sulekha leads, UC 30%); the ask is *better* spend — flat fee, verified-neighbour demand, compounding local reputation. Price sensitivity: think **₹300–1,000/month tiers on UPI Autopay** (UPI: 228B transactions in 2025, avg ticket ₹1,293 — PIB; collection friction ≈ 0). Design around churn: value must be visible (profile views, enquiry counts), pause rules.
- **How Indians actually find providers today:** word-of-mouth chains, watchman networks, society WhatsApp + notice boards (Labour Bureau survey: informal referral hiring dominates). → the product digitizes word-of-mouth: **reviews from identifiable verified neighbours**.
- **Launch category set (~20):** maid/cook/nanny/elder-care; driver; plumber; electrician; carpenter; painter; AC & appliance repair; pest control; house cleaning; tutor; priest/pandit; tailor; istri/laundry; car-bike wash; milk/tiffin/water delivery; packers & movers; beautician-at-home; yoga/fitness trainer; gardener; watchman/security.

## 9. India product constraints

- **Android ~92%**, huge low-RAM base → lightweight payloads, aggressive image handling (backend: on-the-fly thumbnail transforms, no fat responses).
- **Data cheap (~$0.09/GB)** — no longer the binding constraint; patchy networks still argue for small payloads.
- **Vernacular:** ~98% of Indic-language users consume Indic content; English+Hindi covers a metro gated-society start; Telugu/Tamil/Kannada/Marathi/Bengali next (Lokal's map). → i18n-ready from day 1 (language fields on content/notices), even if launching English-only.
- **UPI everywhere** → provider subscriptions via UPI Autopay when payments integrate.
- **Moderation risk is communal risk** (see §3) — vernacular-capable moderation eventually; structured forms + queue + SLA from v1.

## 10. Design directives (carried into DESIGN.md)

1. Verified trust graph = the moat: tiered ladder (§6), write-gated.
2. Utility-first surfaces: recommendations, provider directory, classifieds, alerts, events — not open-ended chat.
3. Locality model: platform-authored localities in 3 shapes (society / open locality / whole town) + adjacency; per-object visibility scopes.
4. Provider layer: separate profile class, multi-locality service areas, subscriptions (no commission), reviews only from verified locals; no feed-flooding rights.
5. DPDP-native: consent registry, purpose tags, erasure cascade, audit log, breach register, 18+, grievance SLAs (IT Rules).
6. Anti-communal safety architecture: structured safety posts, no religion/caste fields, consensus moderation, audit trail.
7. Digest-first notifications with a full preference matrix.
8. i18n-ready; INR; IST; phone-first identity.
