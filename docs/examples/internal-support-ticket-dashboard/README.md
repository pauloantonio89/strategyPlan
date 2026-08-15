# Internal Support Ticket Dashboard

This example validates the Engineering OS from IDEA through PLANNING without implementing an application.

## Idea

An organization wants an internal dashboard for support tickets.

## Users

- Support agents.
- Support managers.

## Initial Capabilities

- View tickets.
- Filter by status.
- Identify overdue tickets.
- Show indicators.
- No external integration in V1.
- Authentication already exists.

## Expected OS Flow

```text
IDEA
  -> DISCOVERY
  -> SPECIFICATION
  -> ARCHITECTURE
  -> DESIGN
  -> PLANNING
```

## Example Artifacts

- `CONTEXT.md`
- `PRODUCT.md`
- `DOMAIN.md`
- `SPEC.md`
- `ARCHITECTURE.md`
- `DESIGN.md`
- `TICKETS.md`
- `STATE-TRANSITIONS.md`
- `ORCHESTRATOR-TESTS.md`

## Result

The scenario should prove that `/project` can route work by phase, select relevant skills, produce canonical artifacts, run gates conceptually, and update state without writing application code.
