# Domain Model

## Core Entities

| Entity | Description | Source Of Truth |
|---|---|---|
| Ticket | Support request with status, owner, priority, and timestamps. | Existing internal ticket data source. |
| Status | The lifecycle state of a ticket. | Support operations policy. |
| Indicator | Aggregated measurement derived from tickets. | Dashboard query layer. |

## Business Rules

- A ticket has exactly one current status.
- A ticket can be overdue only when an overdue rule exists for its status or priority.
- Indicators must be derived from the same filtered ticket set shown to the user when filters apply.

## State Transitions

```text
Open -> In Progress: agent starts work
In Progress -> Waiting: blocked on requester or dependency
Waiting -> In Progress: blocker clears
In Progress -> Resolved: issue is handled
Resolved -> Reopened: requester reports unresolved issue
```

## Open Domain Questions

- Confirm canonical status names.
- Confirm overdue thresholds by status or priority.
