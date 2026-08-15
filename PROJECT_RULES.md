# Project Rules

Project-specific rules override generic preferences but must not silently contradict documented ADRs. Leave unknowns explicit instead of filling them with guesses.

## Project

- Name: `<project name>`
- Type: `<api | web app | mobile app | dashboard | library | service | other>`
- Short description: `<one paragraph>`
- Primary users: `<who uses or depends on this>`
- Repository: `<repo URL or local path>`

## Stack

- Runtime: `<language/runtime/version or unknown>`
- Frontend: `<framework/design system or not applicable>`
- Backend: `<framework/service style or not applicable>`
- Database: `<database or not applicable>`
- ORM / data access: `<tool or pattern>`
- Authentication: `<provider/mechanism>`
- Authorization: `<roles/policies/tenant model>`
- Infrastructure: `<hosting/cloud/platform>`
- External integrations: `<systems/APIs/events>`
- Observability: `<logs/metrics/tracing/error reporting>`
- Testing: `<test runners and expected commands>`

## Important Domain Rules

- `<rule>`

## Architecture Constraints

- `<constraint>`

## Existing Systems To Reuse

- Authentication: `<existing system or none>`
- Authorization: `<existing system or none>`
- UI components: `<existing system or none>`
- API patterns: `<existing pattern or none>`
- Logging: `<existing system or none>`
- Observability: `<existing system or none>`
- Queue / async infrastructure: `<existing system or none>`

## Forbidden Changes

- Do not introduce a new authentication mechanism without an ADR.
- Do not introduce a second ORM/data-access pattern without an ADR.
- Do not add external infrastructure without an explicit requirement and architectural decision.
- Do not change public contracts without compatibility analysis and migration plan.
- Do not add dependencies that are not justified by the current ticket or architecture.

## Commands

```bash
# install

# dev

# test

# lint

# typecheck

# build
```

## Environment Notes

- Required environment variables: `<document names, not secret values>`
- Local setup notes: `<notes>`
- Deployment notes: `<notes>`

## Open Project Decisions

- `<decision needed, owner, blocker status>`
