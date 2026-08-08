# Playbook — running an experiment

> **📄 Purpose** — The fixed steps for testing a belief, so that the answer is decided by the result rather than by whoever reads it afterwards.
> **✅ What goes here** — the steps, the pre-registration discipline, and what must be written before the run starts.
> **🚫 What does NOT go here** — the experiments themselves → [../EXPERIMENTS.md](../EXPERIMENTS.md); what is queued → [../registers/experiment_backlog.md](../registers/experiment_backlog.md); the belief being tested → `0-control-tower/BELIEFS.md`.
> **🔗 Related** — [../EXPERIMENTS.md](../EXPERIMENTS.md) · [../registers/experiment_backlog.md](../registers/experiment_backlog.md) · [../../1-insights/registers/people_panel.md](../../1-insights/registers/people_panel.md) · [../../1-insights/playbooks/question_scripts.md](../../1-insights/playbooks/question_scripts.md)
> **📌 Source of truth** — canonical for how an experiment is run here.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

## Write these three things down BEFORE the run starts

This is the whole discipline. Everything else is logistics.

1. **The prediction.** What specifically do you expect to happen, in numbers. "I think people will
   like it" is not a prediction; "at least 4 of 15 will pay before Friday" is.
2. **The decision rule.** What each possible result will *cause*. Agreed now, while it is still
   genuinely uncertain — because a result with no pre-agreed consequence gets reinterpreted until it
   agrees with whatever was already believed.
3. **What would make this a bad test.** The sample being too small, the wrong people, a leading
   question, testing during an unusual week. Naming it now stops it becoming an excuse later.

**A result that arrives without a prediction written beforehand teaches nothing.** It only tells you
what you now think, which you already knew.

## The steps

1. **Pick from the backlog by cost-of-learning**, not by interest — cheapest kill-shot first. The
   experiment worth running is the one that could most cheaply prove you wrong about the thing that
   would hurt most. See [`../registers/experiment_backlog.md`](../registers/experiment_backlog.md).
2. **Name the belief it tests.** An experiment not attached to a `P##` in `BELIEFS.md` is an
   activity, not an experiment. Link both ways.
3. **Check for contamination.** [`../../1-insights/registers/people_panel.md`](../../1-insights/registers/people_panel.md)
   records who has already been asked or offered what. The same ten people cannot serve every test —
   once someone has seen the pitch, they can no longer give you a first reaction.
4. **Decide whether it is gated.** Does running it touch a real person, real money, or the outside
   world? Then it is guardrail 1 or 2 and needs the founder's approval for this specific run. A
   desk-research comparison is free to run; an offer to a real customer is not.
5. **Write the three things above into `EXPERIMENTS.md`** — then run it.
6. **Record the actual result**, including the awkward parts. An experiment that half-worked is the
   most informative kind and the most commonly rounded up.
7. **Disaggregate before concluding.** Split the result by the obvious cuts before writing anything
   down. An aggregate hides splits, and the split is very often the real finding — a headline number
   can look healthy while one half of it is quietly failing. Say in the record which cuts you checked.
8. **Route the conclusion** to the department that owns it, and record that the handoff happened in
   [`../../5-backbone/registers/routing.md`](../../5-backbone/registers/routing.md). Weak sign-up
   page → growth. Low retention → product. Wrong audience → insights. Poor margin → control tower.
9. **Check every live decision's reversal conditions.** This is the step that gets skipped. A new
   result can fire a condition attached to a decision made months ago — see
   [`../../5-backbone/registers/decision_watch.md`](../../5-backbone/registers/decision_watch.md).
10. **Feed the research log** with the concluded run and its recheck date, so nobody re-runs it next
    quarter without knowing it was already answered.

## Two rules about changing your mind

**New evidence reopens a decision. New reasoning does not.** Otherwise every decision stays open
forever and nothing is ever settled.

**Say when the sample is too small to conclude.** "We don't know yet" is a legitimate, publishable
result. Manufacturing a conclusion from four data points is not, and it is the failure this
department exists to prevent in everyone else.
