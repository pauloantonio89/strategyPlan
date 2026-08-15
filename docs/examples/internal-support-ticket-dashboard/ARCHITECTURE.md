# Architecture

## System Context

Internal users access a read-only dashboard that reads ticket data from an existing internal data source and uses existing authentication.

## Components

| Component | Responsibility |
|---|---|
| Dashboard UI | Render ticket list, filters, overdue marks, and indicators. |
| Ticket Query Interface | Provide read-only ticket and indicator data to the UI. |
| Existing Authentication | Identify internal users. |

## Decisions

- Reuse existing authentication.
- Keep V1 read-only.
- Do not introduce external integration.

## ADRs

No ADR required yet because the current choices are low-risk and dictated by project constraints. An ADR becomes necessary if a new data source, authentication mechanism, or external integration is introduced.

## Risks

- Overdue calculation can become inconsistent if the business rule is not defined centrally.
- Data source performance is unknown.

## Observability

- Log dashboard data-load failures.
- Track basic query latency when implementation begins.
