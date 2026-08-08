# Priorities — what we are doing, and what is deliberately parked

> **📄 Purpose** — The one current focus, and everything consciously *not* being done.
> **✅ What goes here** — the single primary focus (one at a time); the parked list with each item's wake-up condition; what was dropped and why.
> **🚫 What does NOT go here** — the reasoning behind a fork → `../../5-backbone/DECISION-LOG.md`; beliefs → `../BELIEFS.md`; the vision → `../CHARTER.md`.
> **🔗 Related** — [../CHARTER.md](../CHARTER.md) · [../../5-backbone/DECISION-LOG.md](../../5-backbone/DECISION-LOG.md) · [../../INBOX.md](../../INBOX.md)
> **📌 Source of truth** — canonical for "what are we working on right now".
> **🗓️ Last reviewed** — 2026-08-08

**The anti-thrash rule applies here:** one primary focus at a time. A second "urgent" focus is a
sign the first was never resolved.

## Current focus (exactly one)

| Focus question | Why this one now | Depends on belief | Started | Ends when |
|---|---|---|---|---|
| ⚠️ **DRAFT, awaiting the founder** — *Does the trust ladder actually work? Will residents of one locality verify themselves and vouch for each other in numbers high enough to make reviews credible?* | Everything the product bets on hangs off it. If neighbours will not vouch, the review layer has no foundation and the provider directory is just another listings site | **P1** (people will verify) and **P5** (named-neighbour reviews are worth more) | not started | A real locality has been seeded and the vouching rate is known |

**Choosing the focus is the founder's call, not the agent's.** Drafted so there is something concrete
to accept or replace. → [../../INBOX.md](../../INBOX.md)

## What is actually in flight right now

Not the focus — the focus is a *question*. This is the work.

| What | Why it is happening now | Ends when |
|---|---|---|
| Refining the front end in Draftbit | The paid window closes 2026-08-10, and it is the cheapest time to do it | The founder is satisfied with the screens |
| Unblocking end-to-end testing | No locality exists, so nothing past the second screen can be exercised | Localities exist and a full signup completes |

## Parked — with wake-up conditions

| What | Parked on | Wake up when… | Raised by |
|---|---|---|---|
| **The structured evidence loop** — belief → insight → experiment → decision, re-deriving each of the seventeen features properly | 2026-08-08 | The front end is finished. This is the review that `DEC-1` names as its reversal trigger, and it is the most important parked item here | the founder |
| **Reviewing the 47 logged assumptions** with the founder | 2026-07-14 | Same moment. Every verdict column is still empty | the founder (it was his instruction to log them) |
| **The converge-or-separate decision against PRJ-05** | 2026-07-14 | The founder decides whether Viciniti and ServicePilot are one product, two linked products, or one is shelved | the founding interview, question 4 |
| **Choosing the pilot geography** | 2026-07-14 | Before real users. The geography *model* is settled; the specific city and neighbourhood are not | the founding interview, question 2 |
| **Payment gateway and provider billing** | 2026-07-14 | Providers actually want to subscribe. A webhook stub is already in place | `FEAT-15` |
| **The Drive and spreadsheet mirror** (setup steps 8–12) | 2026-08-08 | The founder decides it is worth it. For a venture centred on 163 code files, it may be a poor fit | W-2 |
| **Push notifications, realtime, AI moderation** | 2026-07-14 | Volume justifies them. Attach points are deliberately left in the design | `DEC-6` |

## Dropped

| What | Dropped on | Why | Reversible if… |
|---|---|---|---|
| Sandbox-based deployment | 2026-07-14 | The account's single sandbox holds another venture's data, and a dry-run showed it would destroy 26 fields of it | The account ever gets per-workspace sandboxes |
| Storing verification documents | 2026-07-14 | Data minimisation, plus the plan has no private storage. Metadata only, never a document, never an Aadhaar number | Never, by intent |
| Commission on transactions | 2026-07-07 | A positioning commitment, not a phase | Never, by intent |
