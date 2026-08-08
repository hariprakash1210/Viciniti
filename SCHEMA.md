# SCHEMA — how records are written, linked, and found

> **📄 Purpose** — The rules that keep this venture's information retrievable as it grows: one home per fact, links on the records, few hops, and a clear path for *where to write* without reading everything first.
> **✅ What goes here** — the frontmatter contract, the linking rules, the write-routing tree, the retrieval algorithm, and the anti-drift rules.
> **🚫 What does NOT go here** — where each record type lives → [INDEX.md](INDEX.md); the rules of conduct → [CLAUDE.md](CLAUDE.md); the Sheets mirror → [SHEETS.md](SHEETS.md).
> **🔗 Related** — [INDEX.md](INDEX.md) · [CLAUDE.md](CLAUDE.md) · [SHEETS.md](SHEETS.md)
> **📌 Source of truth** — canonical for information structure. On any conflict about *how* to store something, this file wins.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## Why this file exists

A venture that dumps everything into one pile and asks an agent to "read it all and figure it out"
fails twice over: it burns context on irrelevant material, and it invents answers when the pile gets
too big to hold. **Structure is what replaces brute-force reading.** An agent that knows exactly
where a fact lives needs two or three files, not two hundred — and it can say "not recorded"
instead of guessing.

This is not tidiness. It is the difference between a venture that can still be understood at ten
thousand records and one that cannot.

## 1 · One home per fact

Every fact is written in exactly **one** file — its owning file. Everywhere else **points** at it.

- Never copy a fact to be helpful. A copy is a future contradiction: one side gets updated, the other quietly lies.
- If two files both seem to own something, the fact has been described at the wrong grain — split it. *(Example: "who we may ask" and "who we already asked" are one fact about a person, not two files.)*
- A roll-up or summary must be labelled as **a view**, and must name the file it summarises.

## 2 · Frontmatter first

Every record-bearing `.md` file opens with a Purpose Box (see `templates/purpose_box.md`). It is
read **before** the body, and it exists so an agent can decide *"is my answer in here?"* without
reading the file. A file whose Purpose Box does not describe its contents is a bug.

## 3 · Links live on the records, and point both ways

Every record carries its own links, by label, inside the record. There is **no separate link table**
— a second copy of the graph would drift from the first within weeks.

**Bidirectional rule:** if `FEAT-1` cites `PH-1`, then `PH-1` cites `FEAT-1` back. A one-way link is
half a link: it can be followed forwards but never discovered backwards, which is exactly the
direction you need when asking *"what depends on this belief I just disproved?"*

**Typed links** — say what the relationship is, not just that one exists:
`solves` · `justified by` · `measured by` · `tests` · `supports` · `contradicts` · `supersedes` · `routed to`

## 4 · The write-routing tree — where do I put this?

Answer in order; the first match wins. This is how an agent files something **without loading the repo**.

1. **Is it raw, high-volume operating data?** (rows per day) → the operations spreadsheet; its contract lives in that department's `logs/`.
2. **Is it a standing list of things we use, own, watch or pay for?** → that department's `registers/`.
3. **Is it how recurring work gets done?** → that department's `playbooks/`.

   *"Department", not "engine" — steps 1–3 route to the function tier (`6-money/`, `7-people/`,
   `8-obligations/`) exactly as they route to the engines. A subscription is a standing list; a
   monthly close is recurring work; the ledger is high-volume rows.*
4. **Is it a conclusion with a label** (`P##`, `SEG-##`, `CI-##`, `PH-##`, `FEAT-##`, `EXP-##`, `CAM-##`, `MET-##`, `DEC-##`)? → the owning truth file per [INDEX.md](INDEX.md).
5. **Is it a fork where judgement chose between live options and reversal is expensive?** → `5-backbone/DECISION-LOG.md` (test it against `5-backbone/playbooks/what_earns_a_decision.md`).
6. **Is it waiting on the founder?** → `INBOX.md`.
7. **Is it half-formed?** → that workspace's `working/`.
8. **Still unsure?** → `INBOX.md` with a one-line note saying what it is. **Never invent a new home.**

## 5 · The retrieval algorithm — how to find something fast

1. Start at [INDEX.md](INDEX.md) — the routing table names the owning file for every kind of fact.
2. Open that file; read its Purpose Box to confirm before reading the body.
3. Follow **labels**, not searches. Records cite each other by label; walk the links.
4. **Minimum hops.** If an answer takes more than about three files to reach, that is a structural
   defect, not a research problem — record it in `AGENT_FEEDBACK_LOG.md`.
5. **Sibling fallback:** if a fact is missing where it should be, check the sibling files in the same
   folder before searching the whole venture.
6. **Enumerate before counting**, and **never do arithmetic in your head** — list the items, then
   compute. Stated totals are checked, not trusted.
7. **"Not recorded" is a valid, valuable answer.** Never fill a gap with a plausible guess
   (guardrail 5 — never invent evidence).

## 6 · Never overwrite; version instead

Corrections are appended as new versions carrying **what changed and why**. The earlier wording stays
visible. A record that silently changed shape hides the fact that something was learned — and the
*reason* it changed is usually more valuable than the change.

## 7 · Anti-drift self-check (run at the end of any session that wrote something)

- Every link resolves, and its reverse link exists.
- No fact was duplicated into a second file.
- Every new file has a Purpose Box and is reachable from [INDEX.md](INDEX.md).
- The owning file, its engine's `LOG.md`, and `HANDOFF.md` are updated.
- Anything mirrored to Sheets matches the markdown (the markdown wins on conflict).
