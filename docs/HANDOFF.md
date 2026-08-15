# Handoff

Handoff preserves continuity when context is large, another session must continue, or work changes agent.

It never replaces canonical documents, tickets, ADRs, release notes, or `.project/STATE.md`.

## When To Handoff

- Context is too large for the next agent to reconstruct safely.
- Work pauses mid-phase with important decisions or blockers.
- A different agent/session will continue implementation, validation, or release.
- The user explicitly asks for handoff.

## What To Include

- Current phase and status from `.project/STATE.md`.
- Current ticket, if any.
- Work completed.
- Decisions made and where they are recorded.
- Files changed or relevant artifacts.
- Quality gate results.
- Blockers, risks, and next action.
- Suggested skills for the next session.

## What Not To Include

- Secret values.
- Large duplicated content already captured in canonical docs.
- Speculation presented as fact.
- A replacement for updating state.

## Recommended Location

Use upstream `handoff` when installed. Its default behavior writes to the operating system temporary directory. If a project needs persistent handoffs, save short curated notes under `docs/handoffs/` and link to canonical artifacts instead of copying them.
