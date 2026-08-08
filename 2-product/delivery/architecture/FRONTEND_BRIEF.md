# Viciniti — front-end build brief

> **📄 Purpose** — The written contract between the app's screens and its backend: every endpoint, its inputs, and **its response shape**. Written to be pasted whole into Draftbit as the standing brief, so every later instruction to it can be short.
> **✅ What goes here** — the API surface, the domain rules the interface must respect, the screen list, and the build constraints.
> **🚫 What does NOT go here** — the backend's own architecture → [DESIGN.md](DESIGN.md); why a feature exists → [../../PRODUCT.md](../../PRODUCT.md); how to deploy the backend → [../../playbooks/xano_deploy.md](../../playbooks/xano_deploy.md).
> **🔗 Related** — [DESIGN.md](DESIGN.md) · [../../PRODUCT.md](../../PRODUCT.md) · [../verification_status.md](../verification_status.md) · [../../registers/environments.md](../../registers/environments.md)
> **📌 Source of truth** — canonical for what the front end may call and what comes back. **The backend source in [../backend/xano/](../backend/xano/) wins on any disagreement.**
> **🗓️ Last reviewed** — 2026-08-08

> **How to use this file:** copy everything below the horizontal line into Draftbit's prompt box.
>
> **Where it came from:** compiled 2026-08-08 from [DESIGN.md](DESIGN.md), the live OpenAPI schemas
> published by Xano workspace 26, and the 95 endpoint definitions in [../backend/xano/api/](../backend/xano/api/).
> **The response shapes were read out of the backend source by hand**, because Xano's published
> schema declares every response as an empty object — which is exactly the gap between an app that is
> connected and one that works.

---

Build the complete first version of **Viciniti**, a neighbourhood community app for India.

People join the locality they actually live in — a gated society, a colony, or a small town — and
everything they see is scoped to that place and the places next to it. It combines four things:
a neighbourhood feed, local classifieds, a directory of verified local service providers with
reviews from real neighbours, and private one-to-one messaging.

Target platform: **mobile, iOS and Android**, built with React Native and Expo.

---

# 1. CRITICAL — THE BACKEND ALREADY EXISTS. DO NOT BUILD ONE.

This is the single most important instruction in this brief.

- **Do NOT create a database.** Not local, not cloud, not Supabase, not Firebase.
- **Do NOT invent data models, tables, or schemas.**
- **Do NOT use mock data, sample data, seed data, or placeholder JSON** beyond a first render.
- **Do NOT build any sign-up, password, or account system of your own.**

A complete REST backend is already live and in production. Your entire job is the screens, the
navigation, the state handling, and the calls to that backend. Every single piece of data in this
app comes from the API described below.

If you find yourself about to create storage of any kind, stop — the answer is always an API call.

---

# 2. HOW TO CONNECT

## Base address

```
https://xjxz-vayb-t3r8.m2.xano.io/api:vcnt-<group>/<endpoint>
```

`<group>` is one of: `public`, `auth`, `me`, `community`, `circles`, `market`, `providers`,
`messages`, `moderation`.

Example: `GET https://xjxz-vayb-t3r8.m2.xano.io/api:vcnt-community/feed?limit=20&offset=0`

## Automatic setup via OpenAPI schema

Each group publishes an OpenAPI v3 schema, publicly, with no token required. Import these to
configure every endpoint automatically instead of by hand:

```
https://xjxz-vayb-t3r8.m2.xano.io/apispec:vcnt-public?type=json
https://xjxz-vayb-t3r8.m2.xano.io/apispec:vcnt-auth?type=json
https://xjxz-vayb-t3r8.m2.xano.io/apispec:vcnt-me?type=json
https://xjxz-vayb-t3r8.m2.xano.io/apispec:vcnt-community?type=json
https://xjxz-vayb-t3r8.m2.xano.io/apispec:vcnt-circles?type=json
https://xjxz-vayb-t3r8.m2.xano.io/apispec:vcnt-market?type=json
https://xjxz-vayb-t3r8.m2.xano.io/apispec:vcnt-providers?type=json
https://xjxz-vayb-t3r8.m2.xano.io/apispec:vcnt-messages?type=json
https://xjxz-vayb-t3r8.m2.xano.io/apispec:vcnt-moderation?type=json
```

**Important caveat:** those schemas describe requests correctly but declare **every response as an
empty object**. They will not tell you what comes back. The exact response shape of every endpoint
is written out in section 7 of this brief — **use section 7 as the authority on responses**, not
the imported schema.

## Authentication

There are **no passwords anywhere in this product**. Sign-in is a phone number plus a one-time code.

1. `POST auth/otp_request` with `{ phone }`
2. `POST auth/otp_verify` with `{ phone, code, ... }` → returns `{ token, is_new, user }`
3. Send `Authorization: Bearer <token>` on every authenticated request.

The token lasts **30 days**. Store it in secure device storage (Expo SecureStore), keep the user
signed in between app launches, and clear it on sign-out or on any `401` response.

**While SMS delivery is still being wired up**, `auth/otp_request` may return a `dev_code` field in
its response. If `dev_code` is present, show it on screen and pre-fill the code box so the app can
be tested end to end without SMS. If it is absent, behave normally.

---

# 3. FIRST-RUN FLOW — legally required, do not shortcut

This sequence is a legal obligation under India's data-protection law, not a design preference.

1. **Phone entry** → `auth/otp_request`
2. **Code entry** → resend option, respecting the rate limit (see section 8)
3. **If `otp_verify` returns `is_new: true`, or if it errors asking for a name or age:**
   the person is brand new. Before they can continue, collect in one screen:
   - their **name** (minimum 2 characters — the backend rejects shorter)
   - an explicit **"I am 18 or older"** confirmation
   - agreement to the consent notice, whose text comes from `public/legal_notice`
   Then call `otp_verify` again with `{ phone, code, name, age_confirmed: true, language: "en" }`.
   A person who declines cannot proceed — this is a hard gate, not a skippable step.
4. **Choose a locality** — a new user has no locality yet. `profile_get` will return
   `membership: null`. Until they join one, the feed and everything else is unavailable, so route
   them straight to the locality chooser.
5. **Home feed** — the normal destination from then on.

**Never auto-grant marketing or analytics consent.** The backend deliberately refuses to. Those two
purposes stay off unless the person explicitly turns them on in settings.

---

# 4. DOMAIN RULES THE UI MUST RESPECT

## Trust tiers

Every member of a locality has one of three levels, and it changes what they may do:

| Tier | How you get it | What it unlocks |
|---|---|---|
| `member` | on joining a locality | read the feed, post, comment, react, buy and sell, send enquiries |
| `vouched` | 3 neighbours vouch for you | create circles, write provider reviews, vouch for others |
| `resident_verified` | admin or document confirmation | highest trust badge |

**Show the tier as a small badge next to names throughout the app.** When someone tries something
their tier does not allow, do not hide the button — show it, and explain what they need. "Get three
neighbours to vouch for you to write reviews" is useful; a missing button is baffling.

## Geography and scope

- Each person has **exactly one home locality**. Switching resets trust to `member`.
- Every post and listing has a `scope`: `locality` (home only), `nearby` (home plus adjacent
  localities), or `city` (everyone in the same city).
- The feed automatically merges home + adjacent + city according to those scopes. **You do not
  compute this** — the backend does. Just show what comes back.

## Consent purposes

`account_service` (required, cannot be withdrawn except by deleting the account) ·
`community_content` (needed to post) · `provider_directory` (needed to be a provider) ·
`marketing` (off by default) · `analytics` (off by default).

## Safety posts — a deliberate design constraint

Safety reports use a structured form about **the incident, never the person**. There are fields for
what happened, when, where, and descriptions of a vehicle or property. **There is deliberately no
field for describing a person.** This is a considered decision to avoid racial profiling. Do not add
one, and do not encourage it in placeholder text.

---

# 5. THE COMPLETE SCREEN LIST

Build all of these. This is a complete app, not a prototype.

## Onboarding
1. **Welcome** — what Viciniti is, in three lines
2. **Phone entry** — country code fixed to +91, 10-digit validation
3. **Code entry** — 6 boxes, auto-advance, resend timer
4. **Name, age and consent** — first-time users only (section 3)
5. **Choose locality** — searchable list from `public/localities_list`, filter by city and pincode,
   optional short address label ("A-304"), then `me/membership_join`

## Main navigation — five bottom tabs
**Home · Market · Services · Messages · Profile**
Show an unread badge on Messages, and one on Profile for unread notifications.

## Home (the neighbourhood)
6. **Feed** — cards showing author name + trust badge + avatar, time ago, category chip, title,
   body, images, reaction count, comment count. Filter chips by category. Pull to refresh,
   infinite scroll via `offset`/`limit`.
7. **Post detail** — full post, the type-specific detail block (safety / event / poll), comment
   list, comment composer, reaction control, report and delete actions
8. **Create post** — category chooser first, then a form that changes by category:
   - *update, help, ask a recommendation, lost and found* → title, body, images, scope
   - *safety* → incident type, when, where, what happened, optional vehicle and property
     description (**no person description**)
   - *event* → title, body, start, end, venue
   - *poll* → question, 2 to 6 options, optional closing time
9. **Alerts** — locality alerts, colour-coded by severity (info / warning / critical)
10. **Members** — the locality directory: name, trust badge, role only. Tapping someone offers
    "Vouch for them" (if you are vouched+) and "Message"
11. **Circles list** — interest groups, showing your join status
12. **Circle detail** — the circle's own feed, join or leave, and for private circles the pending
    requests if you are its admin
13. **Create circle** — vouched+ only; name, description, privacy and scope (both permanent)

## Market (classifieds)
14. **Browse** — grid of listings with photo, title, price, locality; category filter, text search
15. **Listing detail** — images, price, description, seller, "Message seller"
16. **Create / edit listing** — title, description, category, price, price kind, scope, photos
17. **My listings** — with controls to mark reserved, sold, or delete

## Services (the provider directory)
18. **Directory** — providers for your locality, verified ones first then by rating; category
    filter; each card shows name, verified badge, rating, review count
19. **Provider detail** — profile, categories, service areas, rating breakdown, reviews, and two
    actions: "Send enquiry" and "Write a review" (vouched+ only)
20. **Send enquiry** — message plus a preferred time window
21. **My enquiries** — two tabs, sent and received; status chips; advance the status
22. **Write / edit review** — 1–5 stars plus optional text
23. **Become a provider** — display name, bio, years of experience
24. **Provider settings** — edit profile, choose 1–5 categories, choose 1–10 service areas,
    pause or unpause, respond to a review (once only)

## Messages
25. **Conversations** — other person, last message, time, unread count
26. **Chat** — messages oldest first, composer, opening the screen marks them read

## Profile and settings
27. **Profile** — name, avatar, locality, trust tier with progress toward the next one
28. **Edit profile** — name, email, language, avatar upload
29. **Notifications** — the notification list, mark one or all read
30. **Notification settings** — per category: immediate, daily, weekly, or off
31. **Privacy and consent** — each purpose with a toggle; withdrawing must be as easy as granting
32. **Get verified** — apply for residency verification
33. **Report a problem** — the grievance form
34. **Legal** — the consent notice text and version
35. **Download my data** — calls `me/data_export`, offers the file
36. **Delete my account** — clear explanation of the 30-day grace period, then confirm

## Moderation (only for people whose role is moderator or admin)
37. **Reports queue** — open reports
38. **Report detail** — the action set: dismiss, remove, restore, warn

---

# 6. NAVIGATION AND STATE

- **Auth gate:** no token → onboarding. Token but `membership: null` → locality chooser.
  Token and membership → main tabs.
- **On launch:** call `me/profile_get` once. It returns the user, membership, locality, provider
  status and unread count in a single call — use it as the app's session state.
- **On any `401`:** clear the token and return to sign-in.
- **Cache** the feed, directory and conversations, and refresh on pull and on tab focus.
- **Optimistic updates** for reactions and comments; roll back if the call fails.

---

# 7. THE COMPLETE API REFERENCE

Format: `METHOD endpoint` · inputs · **→ response shape**
`*` marks a required field. All authenticated unless marked OPEN.

## vcnt-public (no token)

```
GET  /health                    OPEN  → { status, time }
GET  /localities_list           OPEN  city, pincode
                                      → { items: [locality], total }
GET  /categories_list           OPEN  → { items: [{ id, name, name_hi, slug, icon, sort }], total }
GET  /legal_notice              OPEN  → { notice_version,
                                          purposes: [{ key, required, description }] }
GET  /providers_search_public   OPEN  locality_id*, category_id
                                      → { items, total }
POST /grievance_create          OPEN  contact*, subject*, details*
                                      → { id, ack_due_at, resolve_due_at }
```

## vcnt-auth (no token)

```
POST /otp_request   phone*                → { ...  may include dev_code while SMS is stubbed }
POST /otp_verify    phone*, code*, name, age_confirmed, language
                    → { token, is_new, user: { id, name, phone, language } }
```

## vcnt-me

```
GET  /profile_get           → { user: { id, name, phone, email, avatar, language,
                                        is_platform_admin },
                                membership, locality, provider, unread_notifications }
POST /profile_update        name, email, language, avatar_file
                            → { id, name, email, language, avatar }
GET  /membership_get        → { membership, locality, vouches_received, vouch_threshold }
POST /membership_join       locality_id*, address_label
                            → { membership, locality }
GET  /consents_get          → { items: [{ purpose, status, notice_version, language,
                                          recorded_at }] }
POST /consent_update        purpose*, action*, language   → { purpose, status }
GET  /notifications_list    offset, limit    → { items, total, unread }
POST /notification_read     notification_id (0 = mark all)  → { marked }
GET  /notification_prefs_get → { items, defaults: { post_activity, reaction, comment_reply,
                                 event, enquiry, review, message, moderation, alert, system } }
POST /notification_prefs_set category*, mode*   → the updated row
POST /verification_apply    kind*, method*, evidence_meta   → the request row
GET  /data_export           → { exported_at, user, membership, consents, posts, comments,
                                listings, reviews, enquiries, messages_sent, provider_profile }
POST /account_delete_request → { scheduled_at, status }
```

## vcnt-community

```
GET  /feed              offset, limit, category, circle_id
                        → { items: [{ post,
                                      author: { id, name, avatar, trust_tier },
                                      my_reaction }],
                            total, offset, limit }
GET  /post_get          post_id*
                        → { post, author: { id, name, avatar, trust_tier },
                            detail, my_reaction }
POST /post_create       category*, body*, scope, title, language, circle_id,
                        incident_type, occurred_at, location_text, vehicle_desc,
                        property_desc, starts_at, ends_at, venue_text,
                        poll_options[], closes_at
                        → the created post
POST /post_delete       post_id*                    → { deleted: true }
GET  /comments_list     post_id*, offset, limit
                        → { items: [{ comment, author: { id, name, avatar } }], total }
POST /comment_create    post_id*, body*             → the created comment
POST /comment_delete    comment_id*                 → { deleted: true }
POST /reaction_set      post_id*, kind              → { reaction_count, my_reaction_kind }
POST /reaction_unset    post_id*                    → { reaction_count }
POST /event_rsvp_set    post_id*, status*           → { my_status, going_count, interested_count }
POST /poll_vote_cast    post_id*, option_key*       → { voted, tally, vote_count }
GET  /alerts_list       → { items, total }
POST /alert_create      severity, title*, body*, expires_at    (moderator only)
GET  /members_list      offset, limit
                        → { items: [{ user_id, name, avatar, trust_tier, role, joined_at }],
                            total }
POST /vouch_create      vouchee_user_id*            (vouched+ only)
```

## vcnt-circles

```
GET  /circles_list      → { items: [{ circle, my_status }], total }
POST /circle_create     name*, description, privacy, scope     (vouched+ only)
POST /circle_join       circle_id*                  → { status }
POST /circle_leave      circle_id*                  → { left: true }
POST /circle_approve    circle_id*, user_id*, approve*   → { approved }
```

## vcnt-market

```
GET  /listings_browse   category, q, offset, limit
                        → { items: [{ listing, seller: { id, name, avatar } }],
                            total, offset, limit }
GET  /listing_get       listing_id*
                        → { listing, seller: { id, name, avatar } }
POST /listing_create    title*, description*, category*, price, price_kind, scope
POST /listing_update    listing_id*, title, description, price, price_kind, scope
POST /listing_mark      listing_id*, status*        (active | reserved | sold)
POST /listing_delete    listing_id*                 → { status }
GET  /my_listings       → { items, total }
```

## vcnt-providers

```
GET  /providers_directory  locality_id, category_id, offset, limit
                           → { items: [{ id, display_name, bio, years_experience,
                                         verification_status, whatsapp_available,
                                         avg_rating, review_count, category_ids,
                                         verified_rank }],
                               total, locality_id }
GET  /provider_get         provider_id*
                           → { provider: { id, display_name, bio, years_experience,
                                           verification_status, whatsapp_available, status,
                                           avg_rating, review_count, subscription_status },
                               categories, areas, recent_reviews, total_reviews }
POST /provider_apply       display_name*, bio, years_experience
POST /provider_profile_update  display_name, bio, years_experience, phone_public,
                               whatsapp_available
POST /provider_categories_set  category_ids[]*      (1–5)   → { category_ids }
POST /provider_areas_set       locality_ids[]*      (1–10)  → { locality_ids }
POST /provider_pause           paused*              → { status }
GET  /reviews_list         provider_id*, offset, limit
                           → { items: [{ review, author: { id, name, trust_tier } }], total }
POST /review_create        provider_id*, rating*, body   → { review, aggregates }
POST /review_update        review_id*, rating, body      → { review, aggregates }
POST /review_respond       review_id*, response*         (provider, once only)
POST /enquiry_create       provider_id*, message*, category_id, preferred_window
POST /enquiry_respond      enquiry_id*, action*
GET  /enquiries_my         role, offset, limit
                           → { items: [{ enquiry, counterpart }], total }
```

## vcnt-messages

```
GET  /conversations_list  → { items: [{ conversation,
                                        other: { id, name, avatar },
                                        unread }],
                              total }
GET  /messages_list       conversation_id*, offset, limit    → { items, total }
POST /message_send        body*, conversation_id, other_user_id
POST /conversation_open   other_user_id*
```

## vcnt-moderation

```
POST /report_create   target_kind*, target_id*, reason*, details
                      → { reported: true, auto_hidden }
GET  /reports_queue   offset, limit          (moderator only)
POST /report_act      report_id*, action*, note     (moderator only)
```

---

# 8. VALUE SETS

```
trust_tier          member | vouched | resident_verified
role                member | moderator | admin
post category       update | help | ask_recommendation | safety | lost_found | event | poll
scope               locality | nearby | city
reaction kind       like | thanks | helpful
incident_type       theft | attempted_theft | vandalism | harassment | hazard | water |
                    power | traffic | animal | fire | other
RSVP status         going | interested | declined
listing category    furniture | electronics | appliances | vehicles | books | kids |
                    clothing | home_garden | sports | free | other
price_kind          fixed | negotiable | free
listing status      active | reserved | sold | expired | removed
circle privacy      open | private
enquiry status      new | responded | accepted | declined | completed | cancelled | expired
alert severity      info | warning | critical
consent purpose     account_service | community_content | provider_directory |
                    marketing | analytics
consent action      grant | withdraw
notification mode   immediate | daily | weekly | off
notification cat.   post_activity | comment_reply | reaction | event | enquiry | review |
                    message | moderation | alert | system
report reason       spam | harassment | hate_discrimination | profiling | misinformation |
                    unsafe | illegal | other
report target       post | comment | listing | review | user | provider | message
report action       dismiss | remove | restore | warn
verification kind   residency | provider_identity
verification method admin_confirm | document | digilocker
```

**Timestamps** are numeric (milliseconds). **A value of 0 means "not set"** — never render 0 as a
date. **Images** come back as full URLs, ready to use.

---

# 9. ERROR HANDLING

| Code | Meaning | What the user should see |
|---|---|---|
| 400 | invalid input | the specific field problem, inline |
| 401 | token missing or expired | sign out silently and return to sign-in |
| 403 | not allowed at this trust tier | explain what would unlock it |
| 404 | not found | "This is no longer available" |
| 429 | rate limited | "Too many attempts. Please wait a few minutes." |
| 500 | server problem | "Something went wrong. Please try again." plus a retry button |

**Never show a raw error code, stack trace, or JSON to the user.** Every list needs three states:
loading (skeletons, not spinners), empty (with a helpful suggestion), and failed (with retry).

Known rate limits: **3 code requests per phone per 15 minutes**, and 10 verification attempts per
phone per 15 minutes. The resend button must respect this with a visible countdown.

---

# 10. DESIGN DIRECTION

**Warm and neighbourly — not corporate.** This is a community noticeboard, not a banking app.

- Soft, friendly palette. A warm primary colour. Generous white space.
- Rounded corners, gentle shadows, no hard borders.
- Real photos and avatars wherever they help; coloured initials as the avatar fallback.
- Friendly, plain, human copy. "What's happening in your neighbourhood?" not "Create Post".
- Clear typographic hierarchy; comfortable, readable body text.
- Trust badges should feel like a small warm mark of belonging, not a security label.
- Smooth but restrained motion — no heavy animation.
- Full dark mode support.

---

# 11. LANGUAGE

English for now, **but every visible string must live in a single translations file** so Hindi can
be added later as a translation job rather than a rebuild.

**Never hard-code visible text inside a screen.** The backend already carries a `language` field on
each user and Hindi names on service categories (`name_hi`), so the structure must be ready.
When `name_hi` is present and the language is Hindi, prefer it.

---

# 12. TECHNICAL CONSTRAINTS

**About 92% of the intended users are on Android, much of it older low-memory devices on slow
connections.** This is a real constraint, not a nicety.

- Compress and lazily load all images; use thumbnails in lists, full size only in detail views
- Keep list items light; virtualise every long list
- Avoid heavy animation and large dependencies
- Handle slow and dropped connections gracefully; make retries obvious
- Cache aggressively and revalidate in the background
- Test the whole thing at a 3G speed

---

# 13. WHAT NOT TO BUILD

- **No backend, database, or data storage of any kind** (see section 1)
- **No password authentication** — phone and code only
- **No payments** — the provider directory takes zero commission by design
- **No live/realtime chat** — messages are fetched on open and on pull-to-refresh
- **No admin console** — platform administration is handled separately
- **No person-description field on safety posts** — deliberate (section 4)
- **No auto-granted marketing or analytics consent** — the backend refuses it

---

# 14. BUILD ORDER

Prove the chain works end to end before adding breadth:

1. API layer, token storage, auth gate, error handling
2. Onboarding → locality → feed *(when this works against the live backend, the architecture is proven)*
3. Post detail, comments, reactions, create post
4. Profile, notifications, consent screens
5. Market
6. Services — directory, provider, enquiries, reviews
7. Messages
8. Circles, alerts, members, vouching
9. Moderation
10. Polish — empty states, dark mode, accessibility, slow-network behaviour

**Use real API calls against the live backend from step 1 onward. Do not build against mock data
and wire it up later.**
