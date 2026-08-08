# Playbook — releasing something

> **📄 Purpose** — The fixed steps for putting a change in front of real people, so that nothing ships unverified and nothing ships silently.
> **✅ What goes here** — the steps, the gates, and what must be written down afterwards.
> **🚫 What does NOT go here** — what shipped and when → [../logs/releases.md](../logs/releases.md); whether a feature actually works → [../delivery/verification_status.md](../delivery/verification_status.md); the feature's reasoning → [../PRODUCT.md](../PRODUCT.md).
> **🔗 Related** — [../logs/releases.md](../logs/releases.md) · [../delivery/verification_status.md](../delivery/verification_status.md) · [../registers/environments.md](../registers/environments.md) · [../../3-growth/playbooks/claim_to_proof.md](../../3-growth/playbooks/claim_to_proof.md)
> **📌 Source of truth** — canonical for how a release is done here.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## The gate before anything else

**A release reaches the outside world, so it is guardrail 2 — always.** It needs the founder's
explicit approval for *this specific release*. Approval for the last one never carries to the next.
An agent may prepare everything up to the moment of shipping; it may not ship.

## The steps

1. **Say what is shipping, in one sentence a customer would recognise.** If it cannot be said that
   way, it is not ready to be described to anyone, which means it is not ready to ship.
2. **Check it against its own spec.** Every feature in `PRODUCT.md` states how success will be
   measured. Confirm the thing being shipped still matches what was specified — designs drift into
   code quietly, and the drift is discovered by customers if it is not discovered here.
3. **Update `verification_status.md` honestly.** Use the ladder — `claimed` → `partial` → `proven`.
   **`claimed` is not a failure state**; writing `proven` for something merely built is. A status
   nobody trusts is worse than no status.
4. **Check what it promises.** If anything customer-facing describes this release, run
   [`../../3-growth/playbooks/claim_to_proof.md`](../../3-growth/playbooks/claim_to_proof.md) over
   the wording first. Every promise must trace to a capability that is `proven`, not `claimed`.
5. **Confirm where it is going.** Check `registers/environments.md` — releasing to the wrong
   environment is the cheapest mistake on this list to prevent and one of the more expensive to
   discover.
6. **Get the founder's approval.** Show what ships, to whom, and what would make you roll it back.
7. **Ship it.**
8. **Write the row** in [`../logs/releases.md`](../logs/releases.md): what, when, to whom, and the
   rollback condition. A release nobody recorded cannot be correlated with the metric that moves
   three days later — and that correlation is usually the whole point.
9. **Tell the departments that need to know.** A release changes what growth may claim and gives
   learning a dated event to measure against. Record the handoff in
   [`../../5-backbone/registers/routing.md`](../../5-backbone/registers/routing.md).

## After a release that went wrong

Append the correction; never edit the original row (guardrail 4). A release log with no bad releases
in it is not a clean record — it is an incomplete one, and it teaches nobody anything.
