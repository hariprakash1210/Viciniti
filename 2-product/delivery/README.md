# delivery/ — build it reliably (the code lives here)

> **📄 Purpose** — The product codebase and its documentation, documented in place, beside the code it describes.
> **✅ What goes here** — `architecture/`, `frontend/`, `backend/`, `database/`, `releases/`, plus [verification_status.md](verification_status.md) and [bugs_and_tech_debt.md](bugs_and_tech_debt.md). (Create the code folders when delivery begins.)
> **🚫 What does NOT go here** — whether-to-build questions → [../discovery/README.md](../discovery/README.md); strategy → the truth files.
> **📌 Source of truth** — the code is truth for product behaviour; on conflict with intent, log the mismatch in `5-backbone/`.
> **🗓️ Last reviewed** — <YYYY-MM-DD>

Every feature built here links back to its problem, evidence, success metric, and decision — the links live on the feature record itself (see [../PRODUCT.md](../PRODUCT.md) and [../../SCHEMA.md](../../SCHEMA.md)). If external tooling manages the code layout (for example a backend platform), keep that layout and document it here.
