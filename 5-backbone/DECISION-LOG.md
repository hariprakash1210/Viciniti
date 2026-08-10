# DECISION-LOG — append-only, newest first

> **📄 Purpose** — The memory of *why* things are the way they are.
> **✅ What goes here** — one decision per entry (`DEC-##`), newest at the top.
> **🚫 What does NOT go here** — items still awaiting decision → [../INBOX.md](../INBOX.md).
> **🔗 Related** — [registers/decision_watch.md](registers/decision_watch.md) · [playbooks/what_earns_a_decision.md](playbooks/what_earns_a_decision.md) · [assumptions.md](assumptions.md)
> **📌 Source of truth** — canonical for decisions; append-only, never rewritten.
> **🗓️ Last reviewed** — 2026-08-10

**Next free label:** DEC-8.
**Record format:** ⚠️ **not** [../templates/decision.md](../templates/decision.md) — that template prescribes a fenced code block, which the Sheets converter cannot read. Use the heading-and-bullet shape below. Raised upstream in [../AGENT_FEEDBACK_LOG.md](../AGENT_FEEDBACK_LOG.md).

*Note on numbering: `DEC-1`…`DEC-5` were recorded on 2026-08-08; `DEC-6` is a retrospective record of
a decision actually made on 2026-07-14 and only written down then. Its late recording is itself part
of why this repository was restructured.*

*(Format note: reformatted from fenced blocks to headings and bullets on 2026-08-10 so the Sheets
mirror can convert them into a table. **No content changed.**)*

---

## DEC-7 — The first locality is built Meena-first; tradespeople are sold to only at density

- **Decision:** The cold-start wedge is **SEG-4 (home-based micro-providers) plus residents.** Established tradespeople (SEG-3) may be *listed* and *visible* from day one, but they are **not SOLD to** until the pilot locality reaches roughly **280 of 700 households (~40%)** — the modelled density at which visibility becomes a promise the product can actually keep. *(That 40% threshold comes from [../2-product/registers/unit_economics.md](../2-product/registers/unit_economics.md) and is itself modelled, not evidenced.)*
- **Date:** 2026-08-10
- **Options considered:** (a) Meena first, Suresh at density (chosen) · (b) Suresh first — sell listings from day one, the way Justdial itself grew · (c) Meena only, revisit Suresh later with no trigger · (d) stay uncommitted until a field afternoon produced data
- **Reason chosen:** (a) serves the only segment monetisable at low density, and every Meena recruited is also a *resident* — she adds density and her listing is feed content, so the wedge feeds the frequency engine instead of competing with it. (b) was rejected because charging ₹6,000 for an audience of 40 households collapses at renewal and poisons the trades network the product most needs — Suresh leaves *and tells the other plumbers*. (c) was rejected because it leaves the best-evidenced payer in the venture (already paying ₹6,000–50,000/yr elsewhere, CI-4) unserved indefinitely with no wake-up condition. (d) was rejected **as a posture but absorbed as this decision's first step** — the field afternoon happens before any money is spent.
- **Evidence relied on:** CI-4 (providers already pay for discovery, at published prices) · CI-5 (they resent commission enough to have protested nationwide) · CI-15 (density beats size; the first neighbourhoods are built by hand) · the locality simulation ([../2-product/discovery/locality_simulation.md](../2-product/discovery/locality_simulation.md)). ⚠️ **PH-5 — the guess that home earners will pay to be found — has ZERO evidence behind it.** This decision consciously builds on the least-evidenced problem in the file, which is why the field afternoon is a condition, not a nicety.
- **First step, before money is spent:** one field afternoon in the candidate locality — count the home earners, ask 5 connectors what they get from recommending, ask 10 tradespeople what they pay Justdial and what they would switch for. ⚠️ **This requires naming the candidate locality, which is itself still open** (pilot geography, unanswered since the founding interview).
- **What would make us reverse this:** the field afternoon finds fewer than ~10 home earners in the locality, or none will list even free · Meenas list but generate no resident pull in the pilot's first months (the feed stays empty) · funding months 1–12 proves impossible, which re-opens (b) despite its risk · or evidence emerges that tradespeople would pay for locality-exclusive visibility even at low density, which would justify selling earlier.
- **Watched by:** [registers/decision_watch.md](registers/decision_watch.md)
- **Consequence for open work:** the question *"what does a paid plan actually buy?"* (`BUG-1`) must now be answered **for the Meena tier first**, and the front-end priorities in [../2-product/discovery/README.md](../2-product/discovery/README.md) can now be ordered.
- **Links:** SEG-3 · SEG-4 · PH-2 · PH-5 · P4 · P11 · DEC-1
- **Status:** live

## DEC-1 — The v1 feature set is PROVISIONAL

- **Decision:** The v1 feature set — the seventeen requirements now recorded as FEAT-1…FEAT-17 — is PROVISIONAL. It was chosen from the founder's experience, instinct and desk reading, not from anything a resident or provider said or did.
- **Date:** 2026-08-08
- **Options considered:** (a) Delay building until real evidence existed · (b) Build now, and mark the feature set provisional with a review that can overturn it · (c) Build now and treat the feature set as settled
- **Reason chosen:** (b). A paid Draftbit window closing 2026-08-10 made building now materially cheaper — and that is a scheduling reason, **EXPLICITLY NOT** a belief that the evidence is sufficient. (c) was rejected because an unproven feature set that nobody has labelled as unproven is how a company spends a year building the wrong thing.
- **Evidence relied on:** founder intuition throughout, with desk research behind P3 and P5 only.
- **Scope:** BOTH the backend and the front end. This is ONE decision with two implementations — deciding a feature exists is the act; building it in either layer is only expressing that act. *(This framing is the founder's correction, 2026-08-08, and it is better than the agent's original split of "backend is history, front end is the new decision".)*
- **What would make us reverse this:** The structured review after the front-end build, deriving each feature properly through belief → insight → experiment. Any requirement that review contradicts CHANGES — in both the front end and the backend. The founder stated this explicitly and it is the point of the whole exercise.
- **Why this is a decision and not an exception to a guardrail:** The evidence rule says only `user did` and above may justify building. It would have been possible to record a "deliberate exception" to it. That was rejected: **an exception is a hole in a rule that somebody must remember to close, whereas a decision with a reversal trigger closes itself**, because `registers/decision_watch.md` is read at every system review. There is a second, practical reason: [../TRIGGERS.md](../TRIGGERS.md) makes "an agent is about to act on weak evidence" a **Level 3 — stop work and ask** condition. Without this record, every future session would trip that wire and halt.
- **Watched by:** registers/decision_watch.md
- **Links:** FEAT-1…FEAT-17 · P1…P11 · [../0-control-tower/CHARTER.md](../0-control-tower/CHARTER.md)
- **Status:** live — and the review it names began on 2026-08-09 (belief review, then research run RR-2, then the locality simulation). No feature has yet been changed or dropped.

## DEC-2 — Adopt the Business OS template IN PLACE

- **Decision:** Adopt the Business OS template into this repository IN PLACE, keeping the existing folder, git history and GitHub remote. The backend moves from `backend/xano/` to `2-product/delivery/backend/xano/`, whole and unmodified inside.
- **Date:** 2026-08-08
- **Options considered:** (a) Adopt in place (chosen) · (b) Copy the template to a new folder `viciniti-os` and move content into it, per `playbooks/venture_setup.md` step 1
- **Reason chosen:** (a), on the founder's instruction. (b) is what the birth checklist prescribes, but it assumes a venture that does not exist yet. This one arrives with 163 deployed files, a live workspace, three weeks of history and 47 logged assumptions. In-place preserves the git history, the remote, and the server-assigned identifiers written back into every backend file by the July deploy.
- **Evidence relied on:** **measured, not argued.** A dry-run push from the OLD path and one from the NEW path produced **BYTE-IDENTICAL** output ("No changes to push"). Object identity in Xano is by embedded GUID, not by file path; all 163 files carry one and none contains a filesystem path. The originally-feared path dependency in `profile.yaml` does not exist — it holds three keys, none of them a path.
- **What would make us reverse this:** nothing foreseen. If it were reversed, it is a single `git revert`.
- **Links:** DEC-3 · [../TEMPLATE.md](../TEMPLATE.md) · [../AGENT_FEEDBACK_LOG.md](../AGENT_FEEDBACK_LOG.md)
- **Status:** done

## DEC-3 — The sandbox rule is deliberately written in two places

- **Decision:** The "never touch the Xano sandbox" rule is deliberately written in TWO places — root `CLAUDE.md` as a sixth guardrail, and `README.md` — as a recorded exception to one-home-per-fact.
- **Date:** 2026-08-08
- **Options considered:** (a) `CLAUDE.md` only, per `SCHEMA.md`'s rule that a fact is never copied · (b) README only, per the older lesson that the Xano extension can overwrite `CLAUDE.md` · (c) Both, with README canonical and `CLAUDE.md` carrying a marked copy (chosen)
- **Reason chosen:** every other rule here fails by making work wrong. **THIS one fails by destroying another project's data, silently** — the account's single sandbox belongs to declut.ai's agent, and a dry-run once previewed 26 destructive field drops against its tables. The CLI raised no warning; the only thing that caught it was a human reading the preview. A rule with that failure mode should not have a single point of failure in its own storage.
- **Evidence relied on:** FB-027 in the PRJ-04 Xano reference library — a measured event, not a hypothesis.
- **What would make us reverse this:** the Xano CLI gaining a genuine cross-project mismatch warning, or the account gaining per-workspace sandboxes.
- **Links:** DEC-2 · [../CLAUDE.md](../CLAUDE.md) · [../README.md](../README.md)
- **Status:** live

## DEC-4 — The front end is authored in Draftbit and mirrored read-only

- **Decision:** The front end is authored inside Draftbit and mirrored into this repository READ-ONLY. It is never edited here.
- **Date:** 2026-08-08
- **Options considered:** (a) Build the front end locally in React Native and push to Draftbit — impossible, Draftbit offers no path in · (b) Author in Draftbit, mirror to this repo read-only (chosen) · (c) Author in Draftbit and keep no local copy at all
- **Reason chosen:** (b). Draftbit's GitHub sync is verified one-way — Draftbit to GitHub, never back. So a local copy can only ever be a mirror, and that has to be structurally obvious: the failure mode is someone improving a screen locally, Draftbit publishing, and the local work vanishing with no warning. (c) was rejected because an agent working here cannot write a sensible next instruction for Draftbit without being able to read the current screens.
- **Evidence relied on:** Draftbit's own documentation, checked 2026-08-08. Also confirmed there: the exported code is a complete standalone Expo/React Native project, so this is a mirror of something genuinely portable — the founder is not locked in.
- **What would make us reverse this:** Draftbit adding two-way sync.
- **Status:** ⏸ **NOT YET IMPLEMENTED** — no Draftbit GitHub repository exists yet. → [../INBOX.md](../INBOX.md)
- **Links:** FEAT-1…FEAT-17 · [../2-product/registers/stack.md](../2-product/registers/stack.md)

## DEC-5 — Phone numbers are stored in full international form

- **Decision:** Phone numbers are stored and transmitted in full international form, e.g. `+919876543210`.
- **Date:** 2026-08-08
- **Options considered:** (a) full international form (chosen) · (b) bare 10-digit national form
- **Reason chosen:** the backend treats the phone number as the unique identity and matches it EXACTLY, so a mix of formats silently creates two accounts for one person, and unpicking that later is very unpleasant. International form is unambiguous, is what SMS providers expect, and does not need changing if Viciniti ever operates outside India.
- **Evidence relied on:** the backend's own uniqueness constraint on `user.phone`.
- **What would make us reverse this:** nothing foreseen; changing it later requires a data migration.
- **Status:** ⚠️ **AGENT-PROPOSED, AWAITING THE FOUNDER'S CONFIRMATION.** It was put to him on 2026-08-08 and written into the front-end brief because the build could not wait, with the choice flagged openly rather than made silently. → [../INBOX.md](../INBOX.md)

## DEC-6 — Build the full v1 backend ahead of the evidence

- **Decision:** Build the full v1 backend immediately, research-first but evidence-light, logging every assumption and every option-fork for a later joint review.
- **Date:** 2026-07-14 *(recorded retrospectively on 2026-08-08)*
- **Options considered:** (a) complete the founding interview first, then build · (b) build the full backend now on the strength of the brief already given (chosen)
- **Reason chosen:** the founder issued the directive explicitly — proceed with the backend now, take a thoughtful research-backed approach to what an India-tailored version should be, defer launch strategy, and capture every assumption for joint review afterwards.
- **Evidence relied on:** founder intuition, plus two research passes recorded in [../1-insights/sources/RESEARCH.md](../1-insights/sources/RESEARCH.md).
- **What would make us reverse this:** superseded in substance by DEC-1, which puts the resulting feature set under an explicit review trigger.
- **Watch out:** this decision governed three weeks of work before it was ever written down. **That gap is one of the reasons the founder wanted this repository restructured.**
- **Links:** DEC-1 · [assumptions.md](assumptions.md) (all 47 rows) · [../legacy/BRD.md](../legacy/BRD.md) §1a
- **Status:** superseded in substance by DEC-1
