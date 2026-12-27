# Spec: <Feature / Product Name>

What we're building and how we'll know it's done. How it looks is in `DESIGN.md`.

## User stories (must-haves)

- As a <role>, I want <action>, so that <outcome>. `[Verified | Assumption]`

## User journey (5-7 plain steps)

1.

## When things go wrong

- No internet / bad input / empty data / no permission / duplicate submit:

## Who can see and do what

| Kind of user | Can see | Can do | Server check |
| --- | --- | --- | --- |

## Data, connections and places it runs

- **Key entities & owner field (slice 1 only):** <entity -> ownerId / access rule>
- **Secret & env-var boundary:** <what stays server-only in env/Secret Manager vs. public client config>
- **Test copy vs. live & rollback:** <test URL/DB (never mixes with real data) | live URL/host | how to roll back in minutes>

## Acceptance criteria (yes or no)

- **AC1:**

## Tasks (riskiest first)

- [ ] 1. ... (AC1)

## Test results

| Criterion | How it was checked | Result | Date |
| --- | --- | --- | --- |

## Owner feedback (step 5)

## Review findings not fixed, and why

## Pre-Mortem (Production only)

- **Tigers (real threats that could sink launch):**
- **Paper Tigers (scary-sounding worries that are minor):**
- **Elephants (hard truths nobody wants to bring up):**

## Security and OWASP log (Production)

- ASVS 5.0 level & chapters in scope:
- Top 10:2025 review (A01–A10):
- API / Mobile / LLM checks (if applicable):
- HTTP security headers & DB rules / RLS check:
- Scans run and results (dependency, secret, ZAP):
- Accepted risks:
