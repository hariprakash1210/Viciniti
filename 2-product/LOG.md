---
type: projects
kind: log
title: PRJ-02 Viciniti — build log
description: Dated tracking surface for all work inside the Viciniti annex, newest first.
tags: [viciniti, build-log, tracking]
related: [README.md, BRD.md]
updated: 2026-07-14
---

# LOG — 2 · Product

> **📄 Purpose** — Append-only record of every working session and every change to this workspace. Newest first.
> **✅ What goes here** — date · what happened · by whom; session narrative where it helps.
> **🚫 What does NOT go here** — what shipped and when → [logs/releases.md](logs/releases.md); whether it actually works → [delivery/verification_status.md](delivery/verification_status.md); repo-structural changes → [../CHANGELOG.md](../CHANGELOG.md); product intent → [PRODUCT.md](PRODUCT.md).
> **🔗 Related** — [PRODUCT.md](PRODUCT.md) · [logs/releases.md](logs/releases.md) · [playbooks/xano_deploy.md](playbooks/xano_deploy.md) · [../CHANGELOG.md](../CHANGELOG.md)
> **📌 Source of truth** — canonical for this department's work history; append-only, never rewritten (guardrail 4).
> **🗓️ Last reviewed** — 2026-08-08

*This file was `BUILD_LOG.md` at the repository root until 2026-08-08, when the Business OS structure
was adopted. **Every entry below is unchanged.** References inside them to old paths — `backend/xano/`,
`BRD.md`, `ASSUMPTIONS.md` — were true when written; the map from old to new is in [../CHANGELOG.md](../CHANGELOG.md).*

## 2026-08-09 — The strategy day: what the product actually is

**No code touched.** The founder asked to set the existing build aside entirely and reason the
product out from scratch. That produced more change than any build day so far.

**The locality simulation** — [discovery/locality_simulation.md](discovery/locality_simulation.md).
One 700-household catchment, four named residents, one week walked without the product and then twice
with it (month 1 and month 12). It produced the segments, the problem hypotheses, the revenue
analysis, and belief P11.

**The framing that changed everything:** the feed and the directory are **not two products and
neither is a byproduct.** The **directory is the value engine** — high worth, used about once a month.
The **feed is the frequency engine** — low worth per use, and the only reason anyone opens the app on
a day nothing is broken. **Without the feed the directory is a phone book you forget; without the
directory the feed is a noticeboard you stop glancing at** — which is what Google Neighbourly was
when it died with ten million downloads.

**Product findings recorded:**
- **`BUG-1` confirmed by reading the code**: a paying provider receives **nothing**. `providers_directory`
  never reads the subscription field. The venture has a way to collect money and no reason to pay it.
- **Business tools are the wrong second product.** Justdial, Sulekha and Urban Company all sell
  *leads*; **not one sells software.** Providers pay for customers, not tools. This partly answers the
  long-open Vicinity/ServicePilot question.
- **Advertising is unsellable at one locality** — ~₹43,000/yr theoretical, and 500 users is not
  inventory any advertiser buys. Full arithmetic in [registers/unit_economics.md](registers/unit_economics.md).
- **`registers/unit_economics.md` now models the locality as the unit** — ₹150,000–300,000 per mature
  locality per year, 35–120 localities for ₹1 crore. **The cost side is still empty**, which is the
  most important gap in that file.

**Twelve product proposals** in [discovery/README.md](discovery/README.md) — nine front-end (doable
without backend work), three backend, three strategy. **A3, showing closeness rather than only
verification, is the highest-leverage change available** and is presentation-only.

## 2026-08-08 — Business OS adoption + the front end begins

Two pieces of work. **(1) Front end:** a complete API contract was compiled from the backend source
into [delivery/architecture/FRONTEND_BRIEF.md](delivery/architecture/FRONTEND_BRIEF.md) — every
endpoint, input and **response shape**, the last of these read out of the `.xs` files because Xano's
published schema declares every response as an empty object. Draftbit app `baf77054fa` was configured
and generated a first version. **(2) Structure:** this repository was restructured into the Business
OS template `v3.0`, in place. `backend/xano/` moved to `delivery/backend/xano/` — **proven inert by
two dry-runs producing byte-identical output** (`DEC-2`). Full detail in [../CHANGELOG.md](../CHANGELOG.md).

**Found along the way, and more important than either:** the live backend has **no localities**, so
no user can complete signup. Verified by calling the live endpoint. Recorded in
[delivery/verification_status.md](delivery/verification_status.md) as blocker B-1.

## 2026-07-14 — Continuity / preservation pass (Central_governance wrap-up session)

A parent Central_governance session (Opus 4.8) ran a continuity pass at the owner's request — "make sure our discussion is captured so any agent that lands here later can resume." **No backend or code touched.** Actions: (1) committed the pending `BRD.md` edit — the locality-philosophy walkthrough (the "extended home" concept + trust spectrum under §2 Q2) was uncommitted and at risk of loss; now preserved + pushed to origin. (2) Refreshed the stale README body line (it still read "nothing can be designed or built until the owner answers the founding interview" — false since the backend is deployed) → now a "Current state (2026-07-14)" pointer to this log + ASSUMPTIONS + BRD. (3) **Parent-side DEC-14 hygiene** (the step ASM-002 deferred to a Central session): added `7_projects/PRJ-02_viciniti/` to the parent's `.gitignore` and untracked the 4 files the parent still had in its index — the folder is now fully owned by this repo, parent keeps only the registry roll-up. (4) Rolled the parent records to reality (project_registry, CURRENT_STATUS, HANDOFF, OPEN_QUESTIONS Q6 + new Q7 on the shared-Xano-account scaling blocker, CHANGELOG, dept log, QUICK_REFERENCE). **Resume state is unchanged:** next actions = the LAUNCH CHECKLIST (below) + the ASSUMPTIONS.md post-build review with the owner.

## 2026-07-14 — DEC-14 ACTIVATED: own git + GitHub remote; sandbox HARD RULE enshrined

Owner ordered git activation: this folder is now its own repository pushed to **github.com/hariprakash1210/Viciniti** (private). Greeter flipped to "git freely"; README house rules updated; `.gitignore` added (secrets classes only — repo carries none). **New ⛔ HARD RULE at the top of README house rules (owner, 2026-07-14):** never use `xano sandbox *` for this project — the account's single sandbox belongs to declut.ai's builder; deployment = direct workspace push (enabled on 26) with `--dry-run` always first. Parent-side steps (Central_governance `.gitignore` entry + registry row roll-up) are the parent session's per DEC-14 — owner confirms the parent "knows".

## 2026-07-14 — DEPLOYED TO WORKSPACE 26, ALL TESTS PASS, LIVE ON PUBLIC HTTP ✅

Owner said "Yes, proceed" → executed the recommended path end-to-end:
1. **Direct push enabled** via `xano workspace edit -w 26 --allow-push` ([CRITICAL] flag; owner-confirmed this turn). 
2. **Red herring solved:** first pushes failed "Workspace not found" — cause was the stored profile's **branch v13 (declut's)** leaking into push resolution; fixed by `branch: v1` in profile.yaml + explicit `-b v1` (FB-029).
3. **Plan quotas hit twice (instance-wide on this tier — FB-028):** "plan only supports 10 tasks" → consolidated 9 tasks → **3** (`maintenance_hourly`, `maintenance_daily`, `digest_weekly`) with logic extracted to `sweep_hourly`/`sweep_daily` functions; then "10 workflow tests" → consolidated 12 tests → **3 suites** (platform / trust / market-ops), scenarios preserved.
4. **Pushes green:** 160 docs (31s) + 3 test suites; GUIDs synced back into all local files; canonicals read back — they held as authored (`vcnt-*`).
5. **Env-var dead end → config-driven secrets (ASM-046):** CLI can't diff the workspace `env` attr and the Meta API exposes no env endpoint, so `otp_pepper` (random, seeded once, never in repo/transcript) + `dev_otp_echo` + `payment_webhook_secret` moved to app_config with `config_get`; env-var override = launch upgrade.
6. **Workflow tests: 3/3 PASS** (after learning `expect.to_throw`'s `exception` matches the error MESSAGE substring, not error_type — FB-029). Coverage proven: seed, OTP round-trip + lockout, rate limiter, geography visibility incl. denial, 3-vouch tier promotion, consent enforcement, rating aggregates, conversation dedupe, notification prefs + digest, DPDP anonymize cascade, live api.call HTTP layer, maintenance_daily end-to-end (listing expiry, deletion processing, subscription grace).
7. **Tests run on an ephemeral datasource** — live tables stayed clean; live seed executed via `xano function run seed_reference_data --branch v1` (20 categories, 11 configs + pepper).
8. **Live public verification:** `GET /api:vcnt-public/health` → ok + real timestamp (after fixing a response-literal `now` serialization quirk — FB-029); `categories_list` → 20; `legal_notice` → v1-2026-07. Base URL: `https://xjxz-vayb-t3r8.m2.xano.io/api:vcnt-<group>/<endpoint>`.

**LAUNCH CHECKLIST (owner, before real users):** set `dev_otp_echo=false` (config_set) · pick SMS vendor + wire otp dispatch · pick payment gateway (webhook stub ready) · name the grievance officer · DEC-14 git activation · parent-repo commit (Central session) · consider per-project Xano account or Scale plan (instance quotas: 10 tasks / 10 workflow tests are shared across ALL workspaces).

## 2026-07-14 — Deployment HALTED at the dry-run gate (owner action needed)

Sandbox flow executed by the book: `xano sandbox get` (ske6-c2kj-7bdf) → tests staged out (FB-021c) → **`sandbox push --dry-run`**. The preview exposed **cross-workspace residue**: the account's ONE personal sandbox still holds declut.ai state — 6 same-name tables (user, conversation, message, notification, audit_log, app_config) would receive UPDATEs + **26 DROP_FIELDs**, and "api_group auth" collides. No CLI mismatch warning fired (logged as **FB-027** in the library). Stop conditions hit (unexpected destructive preview; possibly another agent's sandbox state) → **no push executed**. Tests restored into the tree. **Owner gate, two options:** (1) *recommended* — enable **"Allow Direct Workspace Push"** on workspace 26 (Workspace Settings → CLI) and I deploy to the empty workspace (all-CREATE preview, zero destructive surface; FB-019 precedent); or (2) authorize **`xano sandbox reset`** (wipes the declut sandbox state — confirm the declut builder no longer needs it). Also pending owner: set workspace env vars `OTP_PEPPER` (secret) + `DEV_OTP_ECHO=true` (dev only) before tests. ASM-036…044 logged. Everything else is DONE: 175/175 files validated, workflow tests written, docs current.

## 2026-07-14 — Backend AUTHORED: 175 .xs files, all validator-clean

Full v1 backend written to `backend/xano/`: **38 tables** (trust ladder, typed posts + satellites, circles, listings, provider marketplace, messaging, notifications, moderation/grievance, DPDP compliance set, platform), **21 functions** (guards, OTP pair, notify/digest, visibility resolver, vouch_apply, anonymize cascade, seeder), **95 API files** = 10 groups / 73 endpoints (auth, public, me, community, circles, market, providers, messages, moderation, admin, hooks), **9 scheduled tasks**, **12 workflow tests**. All FB-series gotchas applied (nullability discipline, no paging+output, flat names, loop-var backticks, no bulk.update, timestamp filters, etc.). Validation: 175/175 clean (4 real errors caught and fixed along the way: sort filter signature ×2, create_auth_token extras, create_image filename; plus |contains→|some on arrays ×2). Next: sandbox deploy in dependency-ordered passes (tests pushed after endpoints — FB-021c), env vars, run_all.

## 2026-07-14 — Research + design phase complete

Both research agents returned (Nextdoor mechanics; India landscape/DPDP/verification/provider economics) → distilled into **RESEARCH.md** (10 design directives; thesis: utility-first verified trust graph + provider discovery — chat is not the product). **BRD §3** drafted: R1–R17 + explicit v1 exclusions. **DESIGN.md** written: 19-question capability preflight (all conscious), 38-table data model with FB-gotcha nullability discipline, ~70 flat-named endpoints in 10 API groups, 17 functions, 4 addons, 9 tasks, 15 workflow tests, 5-pass sandbox deployment plan. **ASSUMPTIONS.md grew to ASM-035** — every product/India/architecture/legal fork logged for the owner review. Next: author `backend/xano/` (Pass T: tables).

## 2026-07-14 — Xano connected + BUILD DIRECTIVE received; build session begins

**Connection:** owner created workspace **'Viciniti' (ID 26)**; session verified CLI 1.0.5, found the workspace read-only (`xano workspace list`), pinned THIS folder via `xano profile use default -w 26` (token-free profile.yaml; no .gitignore). Gotcha: `xano profile me`/`profile workspace` ignore the project-local pin — true verification is `xano workspace get` ("Using profile 'default' (workspace 26) · profile.yaml"); logged as **FB-026** in the library's feedback log (its sanctioned write). Fresh workspace shows **Allow Push: false** (FB-019 pattern) — sandbox-first at build; owner toggle for direct push later. No pull run; no git run (parent commits).

**Directive (BRD §1a):** owner ordered the FULL BACKEND build now — Nextdoor-inspired but India-tailored via research (internet allowed), launch strategy deferred, every assumption/option-fork logged for post-build joint review. Session scaffolding: BRD updated (status → BUILD AUTHORIZED; Q3 settled by directive; Q6 backend=Xano; Q7 parallel/no DEC-10 change), **ASSUMPTIONS.md** register created (ASM-001…004 seeded: sandbox-first, DEC-14 deferred to wrap-up, Essential-plan fallbacks, DEC-10 untouched), README map/house rules updated (connection block, new files: ASSUMPTIONS/RESEARCH/DESIGN/backend tree). Two research agents dispatched (Nextdoor mechanics; India landscape/DPDP/verification). Next: research synthesis → capability preflight → DESIGN.md → .xs build → sandbox + workflow tests.

*(The Purpose Box for this file is at the top, where SCHEMA.md requires it. It used to sit here,
below the entries — moved 2026-08-08 during the Business OS adoption. No entry was altered.)*

## 2026-07-14 — Founding interview session 1: prior-agent brief landed

Owner opened the interview by pasting the concept brief developed earlier with another agent. Recorded verbatim as BRD.md §5 (appendix); §2 answers distilled from it — Q1 (vision) and Q5 (business model) ✅ answered; Q2 (geography model, pilot open), Q4 (Vicinity/ServicePilot relationship, formal call open), Q8 (trust model, MVP mechanism open) 🟡 partial; Q3 (MVP cut), Q6 (tech shape), Q7 (priority vs DEC-10) still ⚠️ open. Interview continues one question at a time. Folder is parent-tracked — commit happens from a Central_governance session, not here.

## 2026-07-14 — Kickstart (Tier 0 → 1)

Owner instructed the kickstart. Central_governance session upgraded the placeholder to a Tier-1 working set (DEC-16/17): reception README (map, house rules, growth check), BRD.md skeleton carrying the 8-question founding interview (⚠️ awaiting owner — tracked as Q6 centrally), this BUILD_LOG, disposable CLAUDE.md greeter. Folder stays parent-tracked until build activation (DEC-14). Next step: owner answers BRD.md §2.
