# Production standards (load for Production tier, security reviews and Step 6)

Apply fully in Production and selectively in Build.

## Testing

- Unit tests for logic, integration tests for API and database paths,
  end-to-end tests for critical user flows.
- Start bug fixes with a failing test and keep it as a regression test. Test
  failure paths: invalid input, missing data, boundary values, timeouts,
  permission errors.
- Test that unauthenticated requests are rejected and that one user cannot
  reach another user's data (IDOR / BOLA).
- Run typecheck, lint, build and the full suite before calling work done.
- Never delete a test or change its expected result to make it pass. If a test
  must change, explain why first.

## Security

- Check authorization on the server for every request and every record, not
  just that the user is logged in. Never trust client-sent `userId`, `role`,
  `price` or `isAdmin`.
- Use proven managed auth libraries (Firebase Auth, Clerk, Auth.js, Supabase
  Auth), never custom cryptography or DIY JWT cookies. If password auth is
  unavoidable, hash with Argon2id, bcrypt or scrypt.
- Validate all input at the boundary (e.g. Zod), enforce request body-size and
  `Content-Type` limits, use parameterized queries only, escape output,
  restrict CORS to known origins (never `*` with credentials), and rate-limit
  login, form and public endpoints.
- Forms & abuse defense: honeypot field plus Turnstile/reCAPTCHA or rate limit
  on public forms; sanitize any user-supplied HTML (e.g. DOMPurify).
- Payments & webhooks: use hosted Stripe Checkout / Lemon Squeezy (never raw
  card numbers); compute prices/totals strictly server-side; verify HMAC
  webhook signatures; authorize live domains in OAuth provider and switch test
  keys to live keys before launch.
- File uploads: signed direct uploads to object storage with strict MIME/size
  allowlists; never execute or serve untrusted uploads from public web roots.
- Generic error messages to clients. Never log passwords, tokens, cookies,
  card numbers or personal data.
- Collect only the data needed, encrypt in transit and at rest, and ask about
  retention, deletion and privacy laws that may apply (for example GDPR, CCPA).

## Database rules & access verification

- **Firestore:** deny-by-default `firestore.rules` with schema/type/size
  bounds, owner immutability, query-compatible filters (`isPublic` /
  `ownerId`), and `allow write: if false;` on server-owned collections. In
  Antigravity, use `firebase-write-rules` -> `firebase-rules-auditor`
  (must score `>= 4/5`) -> `firebase-rules-deploy`.
- **PostgreSQL:** enable Row-Level Security (RLS) on every user-accessible
  table; test policies as owner, non-owner and anonymous roles.
- **Backend tokens:** verify ID tokens cryptographically (`verifyIdToken`);
  never decode JWT payloads without signature verification.

## HTTP security headers baseline

Extend origins strictly to services actually used (never add wildcard `*`
scripts or `unsafe-eval`):

```text
Content-Security-Policy: default-src 'self'; script-src 'self'; style-src 'self' 'unsafe-inline' https://fonts.googleapis.com; font-src 'self' https://fonts.gstatic.com; img-src 'self' data: https:; connect-src 'self'; frame-ancestors 'none'; base-uri 'self'; form-action 'self'; upgrade-insecure-requests
Strict-Transport-Security: max-age=31536000; includeSubDomains
X-Content-Type-Options: nosniff
Referrer-Policy: strict-origin-when-cross-origin
Permissions-Policy: camera=(), microphone=(), geolocation=(), payment=()
X-Frame-Options: DENY
```

*(Add `Cross-Origin-Opener-Policy: same-origin-allow-popups` if popup OAuth
sign-in flows require it. Configure via `next.config.*` `headers()`, Express
`helmet` with `x-powered-by` disabled, Cloudflare/Netlify `public/_headers`,
or `vercel.json`.)*

## OWASP framework (customer-facing web, mobile or API)

Use these editions; if a newer edition exists, check it and say so.

- **Standard:** OWASP ASVS 5.0 Level 2 (Level 3 for payments, health data or
  lots of personal data). In `SPEC.md`, list the ASVS chapters that apply and
  turn requirements into testable acceptance criteria.
- **Top 10:2025, item by item in the plan** (how handled or why not
  applicable): A01 Broken Access Control, A02 Security Misconfiguration, A03
  Software Supply Chain Failures, A04 Cryptographic Failures, A05 Injection,
  A06 Insecure Design, A07 Authentication Failures, A08 Software or Data
  Integrity Failures, A09 Security Logging and Alerting Failures, A10
  Mishandling of Exceptional Conditions.
- **APIs:** OWASP API Security Top 10 (2023), especially object- and
  property-level authorization, resource limits and SSRF.
- **Mobile:** OWASP MASVS tested with MASTG: secure on-device storage, no
  secrets shipped in the app, verified network connections.
- **AI features:** OWASP Top 10 for LLM Applications (2025): treat prompts,
  uploads and model output as untrusted; limit tools and data the model can
  reach; no secrets in prompts; cap usage and cost per user.
- **Techniques:** OWASP Cheat Sheet Series (sessions, CSRF, file uploads,
  password storage...) instead of inventing one.
- **Every build:** dependency vulnerability scan (`npm audit --omit=dev` or
  equivalent) and secret scan; fix high and critical findings before release.
- **Before launch:** map tests to ASVS requirements (OWASP WSTG as the guide),
  run a dynamic scanner such as ZAP against a staging copy, record results and
  accepted risks in `SPEC.md`. This does not replace a professional review.

## Reliability, cloud handoff and operations

- Design for expected load without over-engineering: connection pooling,
  sensible indexes, timeouts on every outside call, retries only where safe.
- **Backups:** automatic database backups, and one test restore before launch.
- **Rollback:** know how to put the previous version back in minutes, and
  write the steps in `README.md`.
- **Monitoring:** error alerts that reach a person, a basic uptime check, and
  a monthly spend alert on hosting and AI APIs.
- **Accessibility:** WCAG 2.2 AA basics on customer-facing screens (contrast,
  keyboard, labels, alt text, `prefers-reduced-motion`).
- **Google Cloud / Antigravity handoff:** when deploying on GCP/Firebase with
  Antigravity cloud skills installed, delegate to `get-project`,
  `canonical-location`, `firebase-integration`, `firebase-write-rules`,
  `firebase-rules-auditor`, `firebase-rules-deploy` and `cloud-run-deploy`.
  Keep servers portable (`PORT` env, `0.0.0.0` in Cloud Run / `127.0.0.1`
  locally, `node` start script, `.gitignore` + `.gcloudignore`, no Dockerfile
  unless asked or required).
