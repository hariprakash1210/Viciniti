# OBLIGATIONS — what this venture owes, and to whom

> **📄 Purpose** — The standing picture of every duty the venture carries: statutory, contractual, and promised.
> **✅ What goes here** — the summary of what applies to this venture and why, what is confirmed versus assumed, and the known gaps.
> **🚫 What does NOT go here** — the dated rows → [registers/filings_calendar.md](registers/filings_calendar.md); the registrations themselves → [registers/registrations.md](registers/registrations.md); contracts → [registers/contracts_and_cover.md](registers/contracts_and_cover.md).
> **🔗 Related** — [registers/registrations.md](registers/registrations.md) · [registers/filings_calendar.md](registers/filings_calendar.md) · [registers/contracts_and_cover.md](registers/contracts_and_cover.md) · [playbooks/filing_run.md](playbooks/filing_run.md) · [../6-money/MONEY.md](../6-money/MONEY.md) · [../2-product/PRODUCT.md](../2-product/PRODUCT.md)
> **📌 Source of truth** — canonical for what applies. **The authority or the counterparty wins** on any question of what is actually required.
> **🗓️ Last reviewed** — 2026-08-08

## The three kinds of obligation

| Kind | Owed to | Example | Fails as |
|---|---|---|---|
| **Statutory** | an authority | tax registration and returns, business licences, sector permits | a penalty, backdated, plus interest |
| **Contractual** | a counterparty | a supplier agreement, a lease, a platform's terms, a customer's terms | a dispute or a terminated relationship |
| **Promised** | a customer | delivery windows, refund terms, anything said in marketing | a broken promise, which is a growth problem before it is a legal one |

> ⚠️ **Every row below is `unconfirmed`, and that is the honest state.** No qualified person has
> reviewed any of it. The product was *designed* against these duties during the July build — that is
> desk research by an agent, which is not the same as legal advice and must never be recorded as
> though it were (guardrail 5). **The whole of this department needs a professional's eye before
> Viciniti has a single real user.**

## What applies to this venture

| # | Obligation | Kind | Why it applies to us | Confirmed by | Status |
|---|---|---|---|---|---|
| O-1 | **Digital Personal Data Protection Act 2023** — consent for each purpose, the right to access, correct and erase, breach notification, purpose limitation | Statutory | The product holds personal data of Indian residents: phone numbers, names, addresses at label level, posts, private messages | nobody | `unconfirmed` |
| O-2 | **IT Rules 2021 — grievance mechanism.** A named grievance officer, acknowledgement within 24 hours, resolution within 15 days | Statutory | Viciniti is an intermediary hosting user-generated content | nobody | `unconfirmed` |
| O-3 | **A named grievance officer, published** | Statutory | Flows from O-2. The machinery exists in the product; **no person has been named** | nobody | `unconfirmed` — 🛑 **and unfilled** |
| O-4 | **Children's data — 18+ only** | Statutory | The data-protection act imposes verifiable parental consent and a total advertising and tracking ban for minors. The product excludes under-18s by declaration instead | nobody | `unconfirmed` |
| O-5 | **Breach notification** | Statutory | Follows from O-1. A breach register table exists in the backend with no interface onto it | nobody | `unconfirmed` |
| O-6 | **Consent notice, versioned and published** | Statutory | Version `v1-2026-07` is live and served by the API. **Nobody with legal training has read its wording** | nobody | `unconfirmed` |
| O-7 | **Business registration, tax registration and returns** | Statutory | Every operating business has some form of this | nobody | `unconfirmed` — ⚠️ **the legal entity behind Viciniti is not recorded anywhere** |
| O-8 | **Platform terms — Xano, Draftbit, GitHub, and the app stores** | Contractual | The product runs on all of them, and app stores impose their own content and privacy requirements | nobody | `unconfirmed` |

## What we have deliberately concluded does *not* apply

Recorded so the same question is not re-researched every few months — and so the reasoning can be
challenged when the venture changes shape.

| # | Obligation | Why it does not apply | Confirmed by | Would start applying if… |
|---|---|---|---|---|
| N-1 | Payment-services and money-handling rules | No money moves through the product at all. Zero commission is a design commitment, and provider subscriptions are activated by hand | nobody — reasoning only | Any payment gateway is integrated, or the platform ever holds money between two parties |
| N-2 | Identity-verification regulation around Aadhaar | The product stores verification **metadata only** — never a document image, never an Aadhaar number | nobody — reasoning only | Document storage or a DigiLocker integration is built |

**The last column is the important one.** Most obligations arrive not because the law changed but
because the business crossed a line — a turnover threshold, a new state, a first employee, a
different kind of customer.

## Known gaps

The honest list of what nobody has checked yet. **Better an admitted gap than a comfortable silence.**

| # | What is unknown | Why it matters | Who could answer it | Chase by |
|---|---|---|---|---|
| G-1 | **Who the grievance officer is** | A named person is legally required before real users. The product cannot launch without it | the founder | before the first real user |
| G-2 | **What legal entity operates Viciniti** | Nothing in O-7 can be assessed without it — registrations, returns, and even which financial year applies | the founder | before the first real user |
| G-3 | **Whether the consent notice wording is adequate** | It is live and serving; it was drafted by an agent from desk research | a data-protection lawyer | before the first real user |
| G-4 | **Whether an 18+ declaration is sufficient**, versus actual age verification | The penalty exposure around children's data is the largest in the act | a data-protection lawyer | before the first real user |
| G-5 | **App-store privacy and content requirements** | They can block a release outright, and they are usually discovered at submission | the founder, from the store consoles | before the first store submission |
| G-6 | **There is no backup of the live user data** | Not a legal duty on its own, but it becomes one the moment a breach or a loss has to be reported | the founder | before the first real user |
