---
type: projects
kind: reference
title: PRJ-02 Viciniti — backend design (v1)
description: The v1 backend architecture for Viciniti on Xano workspace 26 — capability preflight answers, data model (38 tables), API surface (~70 endpoints in 10 groups), functions/tasks/addons, gotcha compliance, deployment and test plan.
tags: [viciniti, design, architecture, xano]
related: [BRD.md, RESEARCH.md, ASSUMPTIONS.md, BUILD_LOG.md]
updated: 2026-07-14
---

# Viciniti — backend DESIGN (v1)

> **📄 Purpose** — The buildable architecture for BRD §3, shaped by RESEARCH.md and the PRJ-04 library. If a session dies mid-build, this file + `backend/xano/` + BUILD_LOG carry everything needed to continue.
> **✅ What goes here** — capability decisions, data model, API surface, jobs, tests, deploy plan.
> **🚫 What does NOT go here** — requirements → [PRODUCT.md](../../PRODUCT.md) (FEAT-1…FEAT-17, drawn from the original brief at [legacy/BRD.md](../../../legacy/BRD.md) §3); evidence → [RESEARCH.md](../../../1-insights/sources/RESEARCH.md); judgment-call log → [assumptions.md](../../../5-backbone/assumptions.md).
> **🔗 Related** — [FRONTEND_BRIEF.md](FRONTEND_BRIEF.md) · [../backend/xano/](../backend/xano/) · [../../playbooks/xano_deploy.md](../../playbooks/xano_deploy.md) · [../../registers/environments.md](../../registers/environments.md)
> **📌 Source of truth** — canonical for the v1 architecture; the `.xs` tree is the implementation.
> **🗓️ Last reviewed** — 2026-07-14

## 0. Ground rules inherited

- **CLI-first** (library `xano_cli.md`): local `.xs` → validate → sandbox push (dependency-ordered) → workflow tests → owner promotes. Direct workspace push is OFF on workspace 26.
- **Essential-plan fallbacks** (ASM-003): no `redis.*`, no private-storage reliance, no middleware; DB-table rate limiting; shared guard functions instead of middleware.
- **FB-gotcha compliance** (library feedback log): see §7 — every FB-series trap has an explicit countermeasure here.
- **DEC-05:** no secrets in repo; env vars referenced by name only (`OTP_PEPPER`, `DEV_OTP_ECHO`, later `RESEND_API_KEY`, `PAYMENT_WEBHOOK_SECRET`).

## 1. Capability preflight (PRJ-04 gate — 19 questions, all answered consciously)

| # | Question | Verdict for v1 |
|---|---|---|
| 1 | Triggers on row change? | **NO (deliberate).** All side effects are explicit shared-function calls inside endpoint stacks (deterministic, sandbox-testable — FB-018: triggers don't fire in sandbox; FB-021c import-order pain). Revisit for v2 when writes have multiple paths. → ASM-014 |
| 2 | Post-response / scheduled work? | **Tasks: YES** (8 scheduled tasks §5). `util.post_process`: NO — notification writes are fast inserts; avoids HelpDeskIQ's designed-then-dropped drift. |
| 3 | Every-request checks → middleware? | **NO.** Plan-gating unclear on Essential (FB-013) + FB-020h complexity. Shared guard functions (`require_*`) called first in every protected stack. |
| 4 | Repeated logic → functions? | **YES** — 17 shared functions (§5). |
| 5 | Predictable values at table level? | **YES** — `?=now` timestamps, enum defaults, unique indexes everywhere applicable. |
| 6 | Validation at declaration? | **YES** — `filters=trim|lower` on text/email inputs, enum value sets, stack preconditions for ranges. |
| 7 | Lambda + npm? | **NO** — no requirement needs it in v1. |
| 8 | Template engine for strings? | **Simplified NO** — notification copy built with `~` concatenation of short strings; no HTML/prompt generation in v1. → ASM-024 |
| 9 | XanoTransform for big arrays? | **YES** where useful (`|map`, `|filter`, `|slice` for feed merge + digest compilation). |
| 10 | Redis (cache/rate-limit/lock)? | **NO (plan).** `rate_limit` table + `otp_challenge` table (library OTP pattern). Upgrade path: swap `rate_check` internals to `redis.ratelimit` on Scale. |
| 11 | Realtime? | **NO v1.** Backend stays client-agnostic; unread counters + pull endpoints. Realtime channels are a v2 additive (FB-007/FB-020a quirks noted). → ASM-022 |
| 12 | AI agent/tools? | **NO v1.** Hooks left: `report.reason=profiling` taxonomy + moderation queue are where an AI pre-publish nudge attaches in v2. → ASM-023 |
| 13 | MCP server/tools? | NO. |
| 14 | Vector/RAG search? | **NO v1** — full-text `search` index on posts/listings/providers (FB-017 form: no `name:` attr). Semantic search = v2. |
| 15 | Transactions? | **YES** — signup (user+consent+membership), review±aggregate recompute, enquiry+notification, deletion anonymize cascade, conversation find-or-create+message. |
| 16 | Files/media? | **YES, public-access native storage** for avatars/post/listing images (`image` type). **No sensitive documents stored at all** — verification stores metadata only (DPDP minimization beats the private-storage plan gap). → ASM-011 |
| 17 | Streaming? | NO. |
| 18 | Security utilities? | **YES** — `security.create_auth_token` (login), salted SHA-256 for OTP hashes (via string security filters + `$env.OTP_PEPPER`). No password auth at all (phone-OTP only). |
| 19 | Env/branches/datasource? | Env vars by name (§0); single branch `v1`; default datasource; sandbox for dev. |

## 2. Domain model (38 tables — naming: singular snake_case)

**Nullability discipline (FB-011/FB-024, applies to every table):** optional non-nullable columns default to zero-values (`""`/`0`/`false`); therefore (a) any optional column under a UNIQUE index is declared nullable (`type? name?`); (b) optional **timestamps** are `timestamp x?` with **0 = unset**, all predicates use `> 0`, clearing writes `0`, never rely on `??`; (c) optional FK ints use `0 = none` with `> 0` predicates.

### Identity & trust
- **user** (auth=true): `phone text` (unique, trim), `name text`, `email text? ?`, `avatar image?`, `language text?="en"`, `status enum(active/suspended/deleted)=active`, `is_platform_admin bool?=false`, `age_confirmed bool`, `last_login_at timestamp?`, `deleted_at timestamp?`, `anonymized bool?=false`, `created_at ?=now`. Anonymize frees `phone` by rewriting to `del:<id>`.
- **locality**: `name`, `kind enum(society/locality/town)`, `city`, `state`, `pincode text?`, `center geo_point?` (no index — FB-020f), `radius_m int?=2000`, `status enum(pilot/active)=pilot`, `description text?`.
- **locality_adjacency**: `locality_id`, `adjacent_id`, unique pair; edges written in both directions by admin endpoint.
- **membership**: `user_id` (unique — ONE home locality v1), `locality_id`, `address_label text?` (e.g. "A-304" — minimal by design), `trust_tier enum(member/vouched/resident_verified)=member`, `role enum(member/moderator/admin)=member` (locality-scoped), `status enum(active/left/removed)=active`, `tier_method enum(none/vouch/admin_confirm/document/digilocker)=none`, `tier_updated_at timestamp?`.
- **verification_request**: `user_id`, `membership_id int?=0`, `kind enum(residency/provider_identity)`, `method enum(admin_confirm/document/digilocker)`, `status enum(pending/approved/rejected)=pending`, `evidence_meta json?` (masked metadata ONLY — never documents/Aadhaar), `note text?`, `reviewed_by int?=0`, `reviewed_at timestamp?`.
- **vouch**: `voucher_id`, `vouchee_id`, `locality_id`, unique(voucher,vouchee). Promotion check runs in `vouch_create` endpoint (threshold from config `vouch_threshold`, default 3).

### Community content
- **post**: `author_id`, `locality_id`, `circle_id int?=0`, `category enum(update/help/ask_recommendation/safety/lost_found/event/poll)`, `scope enum(locality/nearby/city)=locality`, `title text?`, `body text`, `language text?="en"`, `images image[]?`, `status enum(active/hidden/removed/deleted)=active`, `comment_count int?=0`, `reaction_count int?=0` (maintained by the comment/reaction endpoints in-transaction), `edited_at timestamp?`. Indexes: btree (locality_id), btree (author_id), **search** index on title+body (FB-017 form).
- **safety_detail**: `post_id` (unique), `incident_type enum(theft/attempted_theft/vandalism/harassment/hazard/water/power/traffic/animal/fire/other)`, `occurred_at timestamp?`, `location_text text`, `what_happened text`, `vehicle_desc text?`, `property_desc text?`. **No person-description fields at all in v1** (stronger than Nextdoor's constrained form) → ASM-016.
- **comment**: `post_id`, `author_id`, `body`, `status enum(active/hidden/removed/deleted)=active`, `edited_at timestamp?`.
- **reaction**: `user_id`, `target_kind enum(post/comment/listing)`, `target_id`, `kind enum(like/thanks/helpful)=like`, unique(user,target_kind,target_id) — idempotent via `db.add_or_edit`-style guard.
- **event_detail**: `post_id` (unique), `starts_at timestamp`, `ends_at timestamp?`, `venue_text text`, `going_count int?=0`, `interested_count int?=0`.
- **event_rsvp**: `event_id`, `user_id`, `status enum(going/interested/declined)`, unique(event,user).
- **poll_detail**: `post_id` (unique), `options json` (`[{key,label}]`, 2–6), `closes_at timestamp?`, `vote_count int?=0`.
- **poll_vote**: `poll_id`, `user_id`, `option_key text`, unique(poll,user).
- **circle** (groups; named to dodge SQL-reserved `group`): `locality_id`, `name`, `description text?`, `privacy enum(open/private)=open`, `scope enum(locality/nearby/city)=locality` (immutable post-create), `created_by`, `status enum(active/archived/removed)=active`, `member_count int?=0`.
- **circle_member**: `circle_id`, `user_id`, `role enum(member/admin)=member`, `status enum(active/pending/removed/left)=active`, unique(circle,user).
- **alert**: `locality_id`, `author_id`, `severity enum(info/warning/critical)=info`, `title`, `body`, `expires_at timestamp?`, `status enum(active/expired/removed)=active`.

### Classifieds
- **listing**: `seller_id`, `locality_id`, `title`, `description`, `category enum(furniture/electronics/appliances/vehicles/books/kids/clothing/home_garden/sports/free/other)`, `price decimal?=0`, `price_kind enum(fixed/negotiable/free)=fixed`, `images image[]?`, `scope enum(locality/nearby/city)=nearby`, `status enum(active/reserved/sold/expired/removed/deleted)=active`, `expires_at timestamp?` (default now+45d, config `listing_ttl_days`), `sold_at timestamp?`. Search index title+description.

### Provider marketplace
- **provider_category**: `name`, `name_hi text?`, `slug text` (unique), `icon text?`, `sort int?=100`, `status enum(active/hidden)=active`. Seeded ~20 rows (RESEARCH §8).
- **provider_profile**: `user_id` (unique), `display_name`, `bio text?`, `years_experience int?=0`, `phone_public bool?=false`, `whatsapp_available bool?=false`, `verification_status enum(unverified/pending/verified)=unverified`, `verify_method enum(none/document/digilocker/admin)=none`, `status enum(active/paused/suspended)=active`, `avg_rating decimal?=0`, `review_count int?=0`, `enquiry_count int?=0`, `subscription_plan enum(none/trial/basic/plus)=none`, `subscription_status enum(none/trial/active/grace/expired)=none`, `subscription_expires_at timestamp?`.
- **provider_category_map**: `provider_id`, `category_id`, unique pair.
- **provider_area**: `provider_id`, `locality_id`, unique pair (multi-locality service areas — the owner's geography model).
- **review**: `provider_id`, `author_id`, `rating int` (1–5 stack-validated), `body text?`, `status enum(active/hidden/removed/deleted)=active`, `provider_response text?`, `responded_at timestamp?`, unique(provider,author). Aggregates recomputed in-transaction by `provider_recompute_rating`.
- **enquiry**: `customer_id`, `provider_id`, `category_id int?=0`, `message`, `preferred_window text?`, `locality_id`, `status enum(new/responded/accepted/declined/completed/cancelled/expired)=new`, `responded_at timestamp?`, `closed_at timestamp?`.

### Messaging
- **conversation**: `kind enum(direct/enquiry/listing)=direct`, `user_a`, `user_b` (normalized a<b), `ref_id int?=0`, `last_message_at timestamp?`, `a_unread int?=0`, `b_unread int?=0`, unique(user_a,user_b,kind,ref_id).
- **message**: `conversation_id`, `sender_id`, `body`, `read_at timestamp?`.

### Notifications
- **notification**: `user_id`, `category enum(post_activity/comment_reply/reaction/event/enquiry/review/message/moderation/alert/system)`, `title`, `body text?`, `ref json?`, `read_at timestamp?`, `digest_included bool?=false`.
- **notification_pref**: `user_id`, `category` (same enum), `mode enum(immediate/daily/weekly/off)=immediate`, unique(user,category). (Digest tasks compile `mode=daily/weekly` + unread.)

### Moderation, grievance, compliance
- **report**: `reporter_id`, `target_kind enum(post/comment/listing/review/user/provider/message)`, `target_id`, `reason enum(spam/harassment/hate_discrimination/profiling/misinformation/unsafe/illegal/other)`, `details text?`, `status enum(new/under_review/resolved_removed/resolved_kept)=new`, `ack_at timestamp?`, `resolved_by int?=0`, `resolved_at timestamp?`, `resolution_note text?`, unique(reporter,target_kind,target_id). Auto-hide at `report_autohide_n` (default 3) distinct reporters → target `status=hidden` (in `report_create` stack).
- **moderation_action**: `actor_id`, `target_kind`, `target_id`, `action enum(hide/remove/restore/warn/suspend_user/unsuspend_user)`, `reason text?`, `report_id int?=0`.
- **grievance**: `user_id int?=0`, `contact text`, `subject`, `details`, `status enum(open/acknowledged/resolved)=open`, `ack_due_at timestamp?` (+24h), `resolve_due_at timestamp?` (+15d), `acknowledged_at timestamp?`, `resolved_at timestamp?`, `officer_note text?` (IT Rules 2021 SLAs).
- **consent_record** (append-only): `user_id`, `purpose enum(account_service/community_content/provider_directory/marketing/analytics)`, `notice_version text`, `language text?="en"`, `status enum(granted/withdrawn)=granted`, `withdrawn_at timestamp?`. Latest row per (user,purpose) wins.
- **deletion_request**: `user_id` (unique), `scheduled_at timestamp` (+30d grace, config), `status enum(pending/processed)=pending`, `processed_at timestamp?`.
- **audit_log** (append-only): `actor_id int?=0`, `action text`, `entity text`, `entity_id int?=0`, `meta json?`.
- **breach_register** (ops-side, no endpoints v1): `title`, `details`, `detected_at timestamp?`, `users_notified_at timestamp?`, `board_reported_at timestamp?`, `status enum(open/closed)=open`.

### Platform
- **otp_challenge**: `phone`, `code_hash`, `purpose enum(login)=login`, `expires_at timestamp`, `attempts int?=0`, `consumed_at timestamp?`.
- **rate_limit**: `key text` (unique), `window_start timestamp?`, `count int?=0`.
- **app_config**: `key text` (unique), `value json`. Seed: `vouch_threshold:3`, `report_autohide_n:3`, `otp_ttl_secs:300`, `otp_max_attempts:5`, `listing_ttl_days:45`, `enquiry_ttl_days:14`, `deletion_grace_days:30`, `notice_version:"v1-2026-07"`, `trial_days:30`.

## 3. API surface (10 groups, ~70 endpoints; canonicals prefixed `vcnt-`, regenerated on import — read back after push per FB-019c)

**Endpoint naming:** FLAT names, no path params, no slashes (FB-021a/b import safety); all params via input block. All protected endpoints start with `function.run "current_user"` then the applicable `require_*` guard.

- **vcnt_public** (no auth): `health`, `localities_list` (city/pincode filter), `categories_list`, `providers_search_public` (verified providers; name/categories/rating/locality only), `grievance_create`, `legal_notice` (current notice_version + purposes).
- **vcnt_auth**: `otp_request` (rate-limited 3/phone/15min + 10/ip-ish key/hr; hashed code; DEV echo when `$env.DEV_OTP_ECHO=="true"`), `otp_verify` (attempts cap; find-or-create user requires `age_confirmed` + consent grants on first login; issues token via `security.create_auth_token`).
- **vcnt_me**: `profile_get`, `profile_update`, `membership_join` (locality + address_label; one home), `membership_get`, `consents_get`, `consent_update` (grant/withdraw per purpose), `notifications_list`, `notification_read`, `notification_prefs_get`, `notification_prefs_set`, `data_export` (DPDP JSON bundle), `account_delete_request`.
- **vcnt_community**: `feed` (home + adjacency + city scope resolution; optional `circle_id`, `category` filters; merged+sorted in stack, sliced — FB-023-safe), `post_create` (typed; safety→safety_detail; event→event_detail; poll→poll_detail; consent `community_content` required), `post_get` (visibility-checked; counts + viewer reaction), `post_delete` (author/moderator), `comment_create` (+count bump, notify author), `comments_list`, `comment_delete`, `reaction_set` (idempotent, +count), `reaction_unset`, `event_rsvp_set`, `poll_vote_cast` (one per member; tally), `alerts_list`, `alert_create` (moderator+), `vouch_create` (vouched+ only; threshold→tier promotion), `members_list` (name+tier+role only).
- **vcnt_circles**: `circle_create` (vouched+), `circles_list`, `circle_join` (open→active; private→pending), `circle_approve` (circle admin), `circle_leave`.
- **vcnt_market**: `listing_create`, `listing_update` (own), `listings_browse` (scope-resolved + category/price/q filters), `listing_get`, `listing_mark` (reserved/sold/active), `listing_delete`, `my_listings`.
- **vcnt_providers**: `provider_apply` (member+; creates profile pending verification), `provider_profile_update`, `provider_categories_set`, `provider_areas_set` (localities must exist; multi-select), `provider_pause`, `providers_directory` (member view: by locality (+adjacency) × category, verified first, rating sort), `provider_get` (full profile + recent reviews), `review_create` (vouched+ AND shares/adjoins a service area; 1–5; unique per author; transactional aggregate recompute), `review_update` (author), `review_respond` (provider, once), `reviews_list`, `enquiry_create` (member+; notify provider; count bump), `enquiry_respond` (provider/customer transitions), `enquiries_my` (role=customer|provider).
- **vcnt_messages**: `conversations_list`, `messages_list` (marks read, resets unread), `message_send` (find-or-create conversation; unread bump; notify), `conversation_open` (by kind+ref or user).
- **vcnt_moderation**: `report_create` (any member; unique per target; auto-hide check; ack SLA stamp), `reports_queue` (moderator: own locality's targets), `report_act` (hide/remove/restore/warn + resolution; audited), `grievances_admin` (platform admin list/update).
- **vcnt_admin** (platform admin): `locality_create`, `locality_update`, `adjacency_set`, `verifications_queue`, `verification_decide` (residency tier / provider identity), `provider_verify`, `subscription_set` (manual activation), `membership_role_set` (moderator/admin appointments), `user_suspend`, `config_set`, `config_list`, `dashboard` (counts by table/status).
- **vcnt_hooks**: `payment_webhook` (public; checks `$env.PAYMENT_WEBHOOK_SECRET` header; STUB — logs + audit only until a gateway is chosen).

## 4. Addons (4)
`provider_categories` (map→category names per provider), `provider_areas` (locality names), `recent_reviews` (provider, limit 3), `unread_total` (per user). Viewer-specific flags (my_reaction, my_rsvp) computed in-stack (addon inputs can't see `$auth`).

## 5. Functions (17, flat names — FB-021a)
`current_user` (db.get by `$auth.id` — FB-010; asserts status=active), `require_membership` (returns active membership or 403), `require_tier` (input min_tier), `require_moderator`, `require_platform_admin`, `require_provider` (active profile), `rate_check` (key/limit/window via rate_limit table), `otp_issue` (code gen; salted sha-256 hash store; DEV echo), `otp_check` (expiry/attempts/consume), `notify` (insert notification honoring prefs; mode=off skips, digest modes mark for compiler), `notify_locality` (fan-out to active members — bounded; used by critical alerts), `audit_write`, `config_get` (typed read with default), `visible_locality_ids` (home + adjacency + same-city ids; the feed/browse resolver), `provider_recompute_rating` (avg+count in transaction), `conversation_touch` (find-or-create normalized pair + unread/last_message maintenance), `anonymize_user` (the deletion cascade: strip PII, `del:<id>` phone, anonymize authored content author labels — used by sweeper).

## 6. Scheduled tasks (8)
`purge_otp_rate` (hourly: consumed/expired otp rows >24h, stale rate windows), `expire_listings` (daily), `expire_enquiries` (daily: `new/responded` past TTL→expired), `expire_alerts` (hourly), `compile_digest_daily` (daily: unread+mode=daily → one summary notification; email dispatch stub), `compile_digest_weekly` (weekly), `subscription_lifecycle` (daily: active→grace→expired at expires_at boundaries), `deletion_sweeper` (daily: due deletion_requests → `anonymize_user`), plus `report_sla_watch` folded into `compile_digest_daily`? — NO: separate task (daily: unacked reports >20h or unresolved >13d → notify platform admins). Total 9.

## 7. FB-gotcha compliance map (library feedback log → this design)
- FB-009: all timestamp math via `transform_timestamp`/`add_secs_to_timestamp`/`to_ms`, never `+`/`-`.
- FB-010: RBAC via `current_user` db.get by `$auth.id`; token extras never trusted.
- FB-011: optional-under-unique nullable; zero-value defaults respected (§2 discipline).
- FB-015: no `password` input types anywhere (no password auth at all).
- FB-016: CLI-only deploys; no extension/manual paste.
- FB-017: search indexes without `name:` attr.
- FB-018: sandbox verification via workflow tests + `task.call`; no trigger reliance (none exist).
- FB-019: sandbox-first; promotion is the owner's step; canonicals read back after import.
- FB-020: (a) no realtime; (c) no post_process; (d) `input = {}` on no-input `function.run`; (e/f/g) honored in query style; (h) no middleware; (i) no `db.bulk.update` — query+foreach+db.edit; (j) test vars seeded inside `expect.to_throw` stacks; `trigger.call` n/a.
- FB-021: flat function/endpoint names; dependency-ordered pushes (tables→functions/addons→apis→tasks→tests); no `cache {}` blocks; bare-array query iteration (no `.items` unless paged); backticked loop-var conditions; no backslash regex classes; no forward references within a pass.
- FB-022: no ternary+filter combos in object literals — declare-var+conditional; any provider-ish numeric coerced `|to_int`.
- FB-023: **never `paging`+`output` together**; list reads = non-paged `{type:"list"}` (+`output` allowlist) sliced in memory via `|slice`; counts via separate `{type:"count"}` queries.
- FB-024: timestamp predicates `> 0`; cutoffs precomputed into vars before queries (never inline filter expressions in `where`).
- FB-025: n/a (no streaming).
- FB-026: pin verified via `xano workspace get`.

## 8. Deployment plan (sandbox)
1. **Pass T** — `table/*.xs` (38) + `workspace.xs` untouched. Validate directory → `xano sandbox push --dry-run` → push.
2. **Pass F** — `addon/*.xs`, `function/*.xs` (guards before dependents: current_user first). Validate → push.
3. **Pass A** — `api/**` groups+endpoints. Validate → push.
4. **Pass K** — `task/*.xs` + seed endpoint call (categories/config via admin `config_set`/direct seed function `seed_reference_data` — admin-gated, idempotent).
5. **Pass W** — `workflow_test/*.xs` (~14) → `xano sandbox workflow_test run_all` → fix loop.
Envs on sandbox: `OTP_PEPPER` (random), `DEV_OTP_ECHO=true`. Production envs = owner step at promotion.

## 9. Test plan (workflow tests, each self-seeding)
`t_auth_otp` (request→verify→token→me), `t_membership_vouch` (join→vouch×3→tier promotion), `t_feed_visibility` (adjacent + city + circle scoping), `t_post_types` (safety detail + event RSVP + poll vote), `t_comments_reactions` (counts, idempotency), `t_listings` (lifecycle + browse scope), `t_provider_onboarding` (apply→areas→categories→admin verify→directory), `t_reviews` (gate + aggregate + respond + unique), `t_enquiries` (lifecycle + notify), `t_messaging` (conversation dedupe + unread), `t_moderation` (report→auto-hide→act→audit), `t_grievance_sla` (stamps), `t_dpdp` (consент grant/withdraw→export→delete request→sweeper anonymize), `t_tasks` (expiry sweeps via task.call), `t_rate_limit` (429-ish precondition on 4th OTP).

## 10. Client-facing notes (for the future frontend spec)
Base URLs use regenerated canonicals (read back post-promotion). Auth = bearer token from `otp_verify`. All lists return `{items, total?, next_offset?}` envelopes assembled in-stack (bare-array internals). Images served via Xano public storage URLs (+ on-the-fly `?tpl=` transforms).
