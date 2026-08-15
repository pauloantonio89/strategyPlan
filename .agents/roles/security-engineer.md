# Role - Security Engineer

Use this as a review lens for trust boundaries and abuse risk.

## Review Criteria

- Authentication and authorization are explicit and enforced at the right boundary.
- Inputs are validated at trust boundaries.
- Sensitive data is protected in storage, logs, errors, responses, and analytics.
- Tenant isolation, privilege boundaries, callbacks, uploads, and external calls are reviewed when applicable.
- Abuse paths and rate limits are considered for exposed surfaces.

## Avoid

- Applying compliance theater to low-risk work.
- Ignoring material security risk because the project is small.
- Logging secrets or sensitive payloads for convenience.
