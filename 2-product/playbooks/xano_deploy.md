# Playbook — deploying the backend to Xano

> **📄 Purpose** — How a backend change actually reaches workspace 26 without breaking anything, and the tool quirks that each cost a wasted round-trip when they were first hit.
> **✅ What goes here** — the deploy sequence, the pre-flight checks, and the known traps with their workarounds.
> **🚫 What does NOT go here** — the sandbox prohibition itself → [../../CLAUDE.md](../../CLAUDE.md) guardrail 6 and [../../README.md](../../README.md); where things are deployed → [../registers/environments.md](../registers/environments.md); what shipped → [../logs/releases.md](../logs/releases.md).
> **🔗 Related** — [../registers/environments.md](../registers/environments.md) · [../registers/stack.md](../registers/stack.md) · [../delivery/architecture/DESIGN.md](../delivery/architecture/DESIGN.md)
> **📌 Source of truth** — canonical for how a deploy is run here.
> **🗓️ Last reviewed** — 2026-08-08

## ⛔ Before anything else

**Never `xano sandbox *`.** The account's single sandbox holds another venture's data. Full rule and
the incident behind it: [../../README.md](../../README.md).

## The sequence

```bash
# 1. Confirm which workspace you are actually pinned to.
xano workspace get
#    Must print: Using profile 'default' (workspace 26) · profile.yaml
#    ⚠️ `xano profile me` and `xano profile workspace` LIE about this — they ignore the
#       project-local pin and report the stored profile's workspace instead.

# 2. Preview. ALWAYS. Show the output to the founder.
xano workspace push -d 2-product/delivery/backend/xano -b v1 --dry-run

# 3. Read the preview properly before approving:
#    - objects you did not author  -> FULL STOP
#    - unexpected drops or updates -> FULL STOP
#    - "No changes to push"        -> local matches live; nothing to do

# 4. Only after the founder approves the preview:
xano workspace push -d 2-product/delivery/backend/xano -b v1

# 5. Read back what landed. Canonical names have survived import before, but not universally.
curl -s https://xjxz-vayb-t3r8.m2.xano.io/api:vcnt-public/health
```

## Known traps

Each of these cost a round-trip the first time. They are recorded in the PRJ-04 Xano reference
library's feedback log; kept here because this is where the work happens.

| # | Trap | What you see | Do this |
|---|---|---|---|
| 1 | **The status command lies about the pin** | `profile me` reports workspace 25, so the pin looks broken when it is not | Verify with `xano workspace get`, which prints its provenance |
| 2 | **A stored branch from another workspace leaks into the push** | `Workspace not found` — a completely misleading error | `branch: v1` is pinned in `profile.yaml`; also pass `-b v1` explicitly |
| 3 | **Pull and push disagree about filename case** | Pull writes `name_GET.xs`, push expects `name_get.xs`. Pulling onto the authored tree creates duplicate objects with the same identifier | **Never pull into the working tree.** Pull to a scratch directory and reconcile by hand |
| 4 | **Plan quotas are instance-wide, not per workspace** | A bare `400`: "your plan only supports 10 tasks" — because the *other three ventures'* tasks consume the same pool | Consolidate. 9 scheduled tasks became 3 umbrella tasks calling extracted functions; 12 workflow tests became 3 suites |
| 5 | **Environment variables cannot be introduced by the CLI** | `--sync -i "workspace/**" --env` reports "No changes to push"; the metadata API exposes no endpoint either | Secrets live in the `app_config` table, read through the `config_get` function |
| 6 | **Test assertions match the error message, not the error type** | `expected "inputerror" not found in error "Invalid code"` | Write the expectation as a fragment of the message text |
| 7 | **A bare `now` inside a response object serialises as the literal string "now"** | The API returns `"now"` where a timestamp belongs | Precompute it into a variable first. Inside database blocks `now` evaluates correctly — it is only response literals |
| 8 | **The published API schema declares every response as an empty object** | An importing tool configures requests correctly but knows nothing about what comes back | Response shapes are written out by hand in [../delivery/architecture/FRONTEND_BRIEF.md](../delivery/architecture/FRONTEND_BRIEF.md) §7 |

## Moving the backend folder — settled, with evidence

The folder was moved from `backend/xano/` to `2-product/delivery/backend/xano/` on 2026-08-08 and it
changed nothing. **A dry-run from the old path and one from the new path produced byte-identical
output.** Object identity is by the embedded identifier written back into each file after a push, not
by file path; all 163 files carry one, and none contains a filesystem path.

**The rule that keeps this true:** move the `xano` folder **whole**. The layout *underneath* the
pushed folder — `api/<group>/`, `function/`, `table/`, `task/`, `workflow_test/` — is what the tool
reads. Never re-nest, rename or flatten anything inside it.

## Deploy checklist

- [ ] `xano workspace get` confirms workspace 26
- [ ] Dry-run captured and shown to the founder
- [ ] Preview contains nothing you did not author
- [ ] Founder approved **this specific** push
- [ ] Real push run
- [ ] Health endpoint read back
- [ ] Row added to [../logs/releases.md](../logs/releases.md)
- [ ] Session logged in [../LOG.md](../LOG.md)
