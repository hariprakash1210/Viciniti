# SETTINGS — the choices a venture makes once

> **📄 Purpose** — The handful of facts that are true of *this* venture and would otherwise get hard-coded into a dozen files: its currency, where it operates, how it takes money, which platforms it uses.
> **✅ What goes here** — one-time choices, filled at birth and rarely changed. Each one is referenced elsewhere rather than repeated.
> **🚫 What does NOT go here** — anything with a value that changes (balances, prices, plans) → the owning register; credentials of any kind → never in a tracked file (guardrail 3); the entity's legal registration → [8-obligations/registers/registrations.md](8-obligations/registers/registrations.md).
> **🔗 Related** — [playbooks/venture_setup.md](playbooks/venture_setup.md) (step 1b fills this) · [6-money/](6-money/CLAUDE.md) · [8-obligations/](8-obligations/CLAUDE.md)
> **📌 Source of truth** — canonical for these choices. Any file needing one links here instead of restating it.
> **🗓️ Last reviewed** — 2026-08-08

> ⚠️ **Half of this file is unanswered, deliberately.** The template's own migration note says to
> fill this from what the venture already does rather than leave placeholders — so anything the
> product itself proves is filled in below. The rest are **business** facts that only the founder
> knows, and guardrail 7 forbids inventing them. `⚠️ ask` means exactly that.
> → [INBOX.md](INBOX.md)

## Money

| Setting | Value | Used by |
|---|---|---|
| Currency name | ⚠️ **ask** — the product prices listings in a plain decimal with no currency attached, so nothing here proves it | `6-money/` throughout |
| Currency symbol | ⚠️ **ask** | every amount written anywhere |
| Financial year runs | ⚠️ **ask** — depends on the legal entity, which is not recorded | [6-money/playbooks/monthly_close.md](6-money/playbooks/monthly_close.md), the filings calendar |
| Payment rails in use | ⚠️ **ask** — none in the product; there is deliberately no payment gateway (`FEAT-15`) | [6-money/registers/accounts.md](6-money/registers/accounts.md) |

## Where it operates

| Setting | Value | Used by |
|---|---|---|
| Country / state | **India** — country established beyond doubt by the product itself: it is built to India's data-protection act and IT Rules, stores pincodes, seeds Indian home-service categories with Hindi names, and targets Indian city tiers. **State: ⚠️ ask** — the pilot geography is still an open question | [8-obligations/](8-obligations/CLAUDE.md) — determines almost every dated duty |
| Timezone | **Asia/Kolkata** | every date and deadline in the system |
| Language(s) customers use | **English and Hindi.** The backend carries a language field per user and Hindi labels on every service category. The first front end ships English-only, structured so Hindi can be added without touching screens | [1-insights/playbooks/question_scripts.md](1-insights/playbooks/question_scripts.md), [3-growth/](3-growth/CLAUDE.md) |

## Tools this venture actually uses

Fill these as they are adopted, not in advance. Each also gets a full row in the register that owns
it — this table is only the "which one did we pick" answer.

| Kind | Chosen | Its register |
|---|---|---|
| Backend / hosting | **Xano** — workspace `Viciniti` (26), instance `xjxz-vayb-t3r8`, branch `v1` | [2-product/registers/stack.md](2-product/registers/stack.md) |
| Front end builder | **Draftbit** — organisation `Viciniti`, app `baf77054fa` | [2-product/registers/stack.md](2-product/registers/stack.md) |
| Version control | **GitHub** — `hariprakash1210/Viciniti`, private | [2-product/registers/stack.md](2-product/registers/stack.md) |
| SMS delivery | ⛔ **not chosen** — login codes cannot be delivered to real users until it is | [2-product/registers/stack.md](2-product/registers/stack.md) |
| Analytics | none | [4-learning/registers/analytics_stack.md](4-learning/registers/analytics_stack.md) |
| Advertising platform(s) | none | [3-growth/registers/ad_accounts.md](3-growth/registers/ad_accounts.md) |
| Payments | **none, by design** — zero commission, and provider subscriptions are activated by hand until a gateway is chosen | [6-money/registers/accounts.md](6-money/registers/accounts.md) |

**The environment file mirrors this table.** `.env.example` lists a placeholder per tool named here —
and the real values live only in `.env`, which is git-ignored. **A credential never appears in a
tracked file, in any form, ever** (guardrail 3).

## The one rule about this file

**Nothing here is evidence.** These are administrative choices, not findings. Changing the currency
does not change what a customer said, and no belief may cite this file as a source.
