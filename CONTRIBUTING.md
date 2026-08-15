# Contributing

This repository is an Engineering OS template. Contributions should improve repeatability, quality, safety, or clarity without making the template stack-specific.

## Before Changing The Template

1. Identify the observed problem or inconsistency.
2. Check `AGENTS.md`, `.project/STATE.md`, workflows, quality gates, and existing docs.
3. Prefer the smallest change that fixes the problem.
4. Keep stack, cloud, database, and framework choices out of core unless the template explicitly documents them as placeholders.

## Quality Bar

- Preserve separation between constitution, workflows, skills, roles, docs, ADRs, gates, and scripts.
- Keep skills focused and composable.
- Keep workflows phase-oriented and gate-driven.
- Do not add process that does not pay rent.
- Run `bash scripts/check.sh` before proposing the change.

## Pull Requests

Use `.github/pull_request_template.md`. Include validation results and call out risks or intentional deferrals.
