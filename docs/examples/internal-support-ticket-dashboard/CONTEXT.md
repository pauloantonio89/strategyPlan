# Context

## Organization Context

The organization has an existing support operation and wants better visibility into ticket load, status, and overdue work.

## Existing Environment

- Authentication already exists and should be reused.
- No external support-system integration is in scope for the first slice.
- The dashboard is internal.

## Constraints

- Keep V1 internal and read-oriented.
- Do not introduce a new authentication mechanism.
- Avoid external integrations until a source system contract is documented.

## Assumptions

- Ticket data is already available from an internal data source.
- Support managers need aggregate indicators; support agents need ticket lists and filters.

## Open Questions

- What exact rule defines "overdue"?
- What statuses exist in the current support process?

## Shared Vocabulary

| Term | Definition |
|---|---|
| Ticket | A support request tracked by status, owner, timestamps, and priority. |
| Overdue ticket | A ticket whose age exceeds the agreed service target for its status or priority. |
| Indicator | A summarized metric shown to managers, such as open count or overdue count. |
