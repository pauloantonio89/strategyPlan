# Security Checklist

Use risk-based security review. Do not turn every project into enterprise compliance, but do not skip real trust-boundary risk.

## Required

- [ ] Authentication behavior is unchanged or explicitly reviewed.
- [ ] Authorization is enforced at the correct boundary.
- [ ] Inputs are validated at trust boundaries.
- [ ] Sensitive data is not exposed in logs, errors, responses, or analytics.
- [ ] Secrets are not committed or printed.
- [ ] Dependencies and external calls are justified by requirements.

## When Applicable

- [ ] Tenant isolation is preserved.
- [ ] Injection risks are addressed.
- [ ] XSS, CSRF, and SSRF risks are addressed.
- [ ] File uploads validate type, size, storage, and access.
- [ ] External callbacks/webhooks verify authenticity.
- [ ] Rate limits or abuse controls exist for exposed surfaces.
- [ ] Privilege boundaries and admin paths are reviewed.
- [ ] Sensitive data retention and deletion behavior are documented.
