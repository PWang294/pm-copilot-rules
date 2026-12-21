# Production standards (load for Production tier, security reviews and Stage 5)
Apply fully in Production and selectively in Build.

## Testing
- Unit tests for logic, integration tests for API and database paths, end-to-end tests for critical user flows.
- Start bug fixes with a failing test and keep it as a regression test. Test failure paths: invalid input, missing data, boundary values, timeouts, permission errors.
- Test that unauthenticated requests are rejected and that one user can't reach another user's data.
- Run typecheck, lint, build and the full suite before calling work done.
- Never delete a test or change its expected result to make it pass. If a test must change, explain why first.

## Security
- Check authorization on the server for every request and every record, not just that the user is logged in.
- Use proven auth libraries, never custom cryptography or auth. Hash passwords with Argon2id, bcrypt or scrypt.
- Validate input at the boundary, parameterized queries only, escape output, restrict CORS to known origins, rate-limit login and public endpoints.
- Generic error messages. Never log passwords, tokens or personal data.
- Collect only the data needed, encrypt in transit and at rest, and ask about retention, deletion and privacy rules that may apply (for example GDPR, CCPA).

## OWASP framework (customer-facing web, mobile or API)
Use these editions; if a newer one exists, check it and say so.
- Standard: OWASP ASVS 5.0 Level 2 (Level 3 for payments, health data or lots of personal data). In SPEC.md list the ASVS chapters that apply and turn requirements into testable acceptance criteria.
- Top 10:2025, item by item in the plan (how handled or why not applicable): A01 Broken Access Control, A02 Security Misconfiguration, A03 Software Supply Chain Failures, A04 Cryptographic Failures, A05 Injection, A06 Insecure Design, A07 Authentication Failures, A08 Software or Data Integrity Failures, A09 Security Logging and Alerting Failures, A10 Mishandling of Exceptional Conditions.
- APIs: OWASP API Security Top 10 (2023), especially object- and property-level authorization, resource limits, server-side request forgery.
- Mobile: OWASP MASVS tested with MASTG: secure on-device storage, no secrets in the app, verified network connections.
- AI features: OWASP Top 10 for LLM Applications (2025): treat prompts, uploads and model output as untrusted; limit the tools and data the model can reach; no secrets in prompts; cap usage and cost per user.
- Techniques: the OWASP Cheat Sheet Series (sessions, CSRF, file uploads, password storage...) instead of inventing one.
- Every build: dependency vulnerability scan and secret scan; fix high and critical findings before release.
- Before launch: map tests to ASVS requirements (OWASP WSTG as the guide), run a dynamic scanner such as ZAP against a staging copy, record results and accepted risks in SPEC.md. This does not replace a professional review.

## Reliability and operations
- Design for the expected load without over-engineering: connection pooling, sensible indexes, timeouts on every outside call, retries only where safe.
- Backups: automatic database backups, and one test restore before launch.
- Rollback: know how to put the previous version back in minutes, and write it in the README.
- Monitoring: error alerts that reach a person, a basic uptime check, and a monthly spend alert on hosting and AI APIs.
- Accessibility for customer-facing screens: WCAG 2.2 AA basics (contrast, keyboard, labels, alt text).
