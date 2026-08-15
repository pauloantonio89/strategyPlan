# Specification

## Goals

- Provide an internal dashboard for viewing support tickets.
- Allow filtering by status.
- Identify overdue tickets.
- Show basic indicators.

## Actors

- Support agent.
- Support manager.

## Capabilities

| Capability | Outcome | Priority |
|---|---|---|
| View tickets | Users see ticket list with key fields. | Must |
| Filter status | Users narrow list by status. | Must |
| Identify overdue | Users can see overdue tickets. | Must |
| View indicators | Managers see summary counts. | Should |

## Requirements

- The dashboard reuses existing authentication.
- The first version is read-only.
- The first version does not call external systems.
- Overdue behavior remains blocked until the overdue rule is confirmed.

## Acceptance Criteria

- Given authenticated internal users, when they open the dashboard, then they see a list of tickets.
- Given ticket statuses exist, when a user filters by status, then only matching tickets are shown.
- Given an overdue rule is configured, when a ticket violates it, then the dashboard marks it as overdue.
- Given tickets are visible, when a manager views indicators, then open and overdue counts are shown.

## Blockers

- Overdue rule is not yet defined.
