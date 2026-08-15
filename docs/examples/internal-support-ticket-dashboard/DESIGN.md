# Design

## UX Principles

- Prioritize scanning and filtering over decorative layout.
- Make overdue work visible without hiding normal queue context.

## User Flows

```text
Open dashboard -> scan indicators -> filter by status -> inspect overdue tickets
```

## Views

| View | Purpose | Primary Actions | States |
|---|---|---|---|
| Ticket Dashboard | Show tickets, filters, overdue markers, and indicators. | Filter status, scan overdue tickets. | Loading, empty, error, success, validation not applicable. |

## States

- Loading: show stable loading state for tickets and indicators.
- Empty: explain that no tickets match current filters.
- Error: show data-load failure and retry affordance.
- Success: show indicators and ticket list.
- Partial/degraded: show available data and note unavailable indicator if one query fails.

## Accessibility

- Filters must be keyboard reachable.
- Overdue state must not rely on color alone.
- Indicators need accessible labels.
