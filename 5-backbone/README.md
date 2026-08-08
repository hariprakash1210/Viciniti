# 5 · Backbone — the traceability spine

> **📄 Purpose** — The connective tissue: how every record links to the next, the decision log, and (later) agent governance.
> **✅ What goes here** — `DECISION-LOG.md`, `assumptions.md`, `registers/` (decision watch, routing), `playbooks/`. Heavier machinery (`agent_contracts/`, `schemas/`, `evals/`) grows in when earned. There is deliberately **no separate relationship register** — links live *on* the records themselves and point both ways, so a second copy would only drift (see [../SCHEMA.md](../SCHEMA.md)).
> **🚫 What does NOT go here** — the records themselves → their owning workspaces; this holds the LINKS and the decisions.
> **📌 Source of truth** — canonical for decisions and cross-record links.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

Kept **light**: plain markdown + Git first. Graduate to a small database and an immutable action log only when the links strain (a recorded founder decision).

The chain: evidence → insight → problem → opportunity → experiment → feature → value proposition → campaign → behaviour → metric → learning / decision.
