# bugs_and_tech_debt.md

> **📄 Purpose** — Known defects and deferred work in the codebase.
> **✅ What goes here** — one row per item, labelled `BUG-##`, with severity and status.
> **🚫 What does NOT go here** — feature intent → [../PRODUCT.md](../PRODUCT.md); whether something works at all → [verification_status.md](verification_status.md).
> **🔗 Related** — [../PRODUCT.md](../PRODUCT.md) · [verification_status.md](verification_status.md) · [../registers/environments.md](../registers/environments.md)
> **📌 Source of truth** — canonical for known defects / tech debt.
> **🗓️ Last reviewed** — 2026-08-09

**Next free label:** BUG-4.

| id | what | severity | status | linked feature |
|---|---|---|---|---|
| BUG-1 | **A paid subscription buys the provider nothing.** `providers_directory` never reads the subscription field — it ranks verified first, then by rating. A paying provider gets no better position, no priority, no extra capability. The only visible difference is a badge on their own profile page | **high — it is the entire revenue model** | open · design gap, not a defect | FEAT-15 |
| BUG-2 | **No locality exists in the live system**, and no platform administrator exists to create one. Signup cannot be completed by anyone, so ~35 of the 38 app screens have never been exercised against real data | **blocking** | open | FEAT-2 |
| BUG-3 | **The test login bypass is on.** `dev_otp_echo` is `true`, returning each login code in the API response. Correct today — it is what makes testing possible without an SMS provider — and unacceptable the moment a real user exists, because anyone who knows a phone number could sign in as that person | **critical before launch, harmless now** | open · deliberate | FEAT-1 |

## On BUG-1, because it is easy to misread

**Nothing is broken.** Every line of code does what it was written to do. The gap is that *what to
sell* was never specified — so the machinery to take money was built, and the thing being bought was
not.

It matters because **P4** — *providers will pay a subscription for discovery* — cannot be honestly
tested until there is something to buy. Any test run today would be measuring willingness to pay for
a badge.

Three obvious candidates for what a paid plan could actually deliver, none chosen, all needing the
founder: priority position in the directory, more service areas than a free provider, or the ability
to respond to enquiries faster or in greater volume. → [../../INBOX.md](../../INBOX.md)
