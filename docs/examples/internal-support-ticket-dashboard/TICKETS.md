# Tickets

## TICKET-001: View Ticket List

Outcome: authenticated internal users can see a read-only ticket list.

Blocked by: none.

Acceptance criteria:

- Given an authenticated internal user, when they open the dashboard, then ticket rows are shown.
- Given no tickets exist, when the dashboard loads, then an empty state is shown.
- Given data loading fails, when the dashboard loads, then an error state is shown.

## TICKET-002: Filter Tickets By Status

Outcome: users can narrow the ticket list by status.

Blocked by: TICKET-001.

Acceptance criteria:

- Given tickets with multiple statuses, when a user selects a status filter, then only matching tickets are shown.
- Given no tickets match, when the filter is applied, then the empty state reflects the filter.

## TICKET-003: Mark Overdue Tickets

Outcome: users can identify overdue tickets once the overdue rule is defined.

Blocked by: overdue rule decision, TICKET-001.

Acceptance criteria:

- Given an overdue rule and matching tickets, when the list renders, then overdue tickets are marked accessibly.
- Given a ticket is not overdue, when the list renders, then it is not marked overdue.

## TICKET-004: Show Dashboard Indicators

Outcome: managers can see open and overdue counts.

Blocked by: TICKET-001 and TICKET-003 for overdue count.

Acceptance criteria:

- Given visible tickets, when the dashboard renders, then open count is shown.
- Given overdue tickets exist, when the dashboard renders, then overdue count is shown.
