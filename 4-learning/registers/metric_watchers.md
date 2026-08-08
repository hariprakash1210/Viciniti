# Metric watchers — thresholds, and who is actually watching

> **📄 Purpose** — Turn metrics from numbers into alarms: each one gets a threshold, a named watcher, and the **event** that makes it get checked.
> **✅ What goes here** — one row per watched metric: its alert threshold, who checks it, what triggers the check, what happens when it breaches.
> **🚫 What does NOT go here** — the metric's definition → `../METRICS.md`; the resulting decision → `../../5-backbone/DECISION-LOG.md`.
> **🔗 Related** — [../METRICS.md](../METRICS.md) · [../../0-control-tower/playbooks/system_review.md](../../0-control-tower/playbooks/system_review.md) · [../../5-backbone/registers/decision_watch.md](../../5-backbone/registers/decision_watch.md)
> **📌 Source of truth** — canonical for what is being watched, by whom.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

**A number nobody watches is decoration.** Every metric in `METRICS.md` should either appear here
with a watcher, or be retired. Metrics that inform no decision and trigger no alarm are vanity —
countable, comforting, and useless.

**Thresholds are written before the number arrives**, for the same reason experiment predictions
are: afterwards, any result can be made to feel acceptable.

## Watched metrics

| # | Metric | Healthy range | Alert threshold | Watcher (named agent/person) | Checked on | On breach, do this |
|---|---|---|---|---|---|---|
| _(none yet)_ | | | | | session end | |

**"Checked on" takes an event or a threshold, never a weekday** (see [../../TRIGGERS.md](../../TRIGGERS.md)):
`session end` · `after each release` · `when N new data points land` · `on return from a gap`.

## Breaches

| Date | Metric | Value | Threshold | Action taken | Led to |
|---|---|---|---|---|---|
| _(none yet)_ | | | | | |
