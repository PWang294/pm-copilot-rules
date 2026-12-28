# Standalone Website Build & Launch Guide

Load this reference when `web-design-copilot` is building a **standalone
website** (marketing, portfolio, brochure, blog or docs site with no custom
app backend). If logins, payments or stored user data enter scope, hand that
part to `pm-copilot`.

## 1. Adaptive Stack Matrix (present 2 options, recommend 1)

| Site type | Default stack | Choose when | Avoid when |
| --- | --- | --- | --- |
| Ultra-simple microsite (1–3 pages) | **Vanilla HTML + CSS + modern JS** | Minimal JS, zero build upkeep, max speed | Shared multi-page layouts, CMS/MDX, auth |
| Content, marketing, portfolio, blog, docs | **Astro + TypeScript + Tailwind CSS v4** (+ MDX / tiny islands) | SEO & Core Web Vitals top priority; content-first | Highly stateful authenticated dashboards |
| Full-stack SEO web app / commerce | **Next.js (App Router) + TS + Tailwind CSS v4** (pair with `pm-copilot`) | SSR/ISR/SEO + auth + server routes/Stripe | Simple brochures where Astro ships far less JS |
| Google Cloud / Firebase interactive site | **Vite + React + TS + Express + Firebase/Cloud Run** (pair with `pm-copilot`) | Deploying to GCP/Starter Tier, Google Sign-In | Pure static docs/blog with no backend |

*Note:* If the site is purely static/marketing and has no custom backend, you
may state the chosen stack + runner-up in 2 lines with expected monthly cost
(often `$0` on Cloudflare Pages / Vercel / Netlify free tiers) and get a quick
OK before building.

## 2. Token-to-Code Wiring (`DESIGN.md` -> CSS)

Wire tokens once — never scatter raw hex codes across components:

- **Tailwind CSS v4:** export or mirror `DESIGN.md` YAML tokens into
  `src/styles/theme.css` (`@theme { --color-background: ...; }`). Optional CLI:
  `npx @google/design.md export --format css-tailwind DESIGN.md > src/styles/theme.css`
- **Vanilla CSS:** map tokens into `:root { --bg-canvas: ...; --fg-primary: ...; --action: ...; }`
  plus `[data-theme="dark"]` if dark mode is enabled.
- Load fonts explicitly (`font-display: swap`) with matched fallback metrics.

## 3. Standalone Website Security Baseline (Level 1 & Level 2)

- **Level 1 (Static):** HTTPS/HSTS, `rel="noopener noreferrer"` on external
  `_blank` links, `npm audit --omit=dev` (when using Node), zero secrets in
  repo, no unreviewed third-party scripts, SRI hashes on CDN scripts.
- **Level 2 (Contact / newsletter / waitlist forms; run with `pm-copilot`):** server-side validation
  (e.g. Zod or managed form endpoint like Formspree/Resend), body-size limit,
  honeypot field + Turnstile or rate limit, generic error messages, zero PII
  logged to browser console.

### Baseline HTTP Security Headers

Extend origins strictly to services actually used (never wildcard `*` scripts
or `unsafe-eval`):

```text
Content-Security-Policy: default-src 'self'; script-src 'self'; style-src 'self' 'unsafe-inline' https://fonts.googleapis.com; font-src 'self' https://fonts.gstatic.com; img-src 'self' data: https:; connect-src 'self'; frame-ancestors 'none'; base-uri 'self'; form-action 'self'; upgrade-insecure-requests
Strict-Transport-Security: max-age=31536000; includeSubDomains
X-Content-Type-Options: nosniff
Referrer-Policy: strict-origin-when-cross-origin
Permissions-Policy: camera=(), microphone=(), geolocation=(), payment=()
X-Frame-Options: DENY
```

Configure in `public/_headers` (Cloudflare Pages / Netlify), `vercel.json`
(Vercel), `next.config.*` `headers()` (Next.js), or Express `helmet`.

## 4. Privacy, Legal & Go-Live Smoke Test

- **Legal & trust basics:** Privacy Policy linked in footer (if collecting any
  emails/analytics), Terms (if commercial), cookie banner **only** if using
  non-essential tracking cookies (prefer privacy-safe cookieless analytics),
  working contact route, clear owner identity. Flag regulated wording for a
  lawyer.
- **Before going live:** owner explicitly approves publish; document rollback
  (instant host deploy rollback or git revert); verify custom domain DNS
  (`A`/`CNAME`/`TXT`) + HTTPS + canonical `www`/apex redirect + `301` redirect
  map on redesigns.
- **After going live (smoke test):** open live URL on mobile & desktop, verify
  zero console errors, check security headers (`curl -sI https://<domain>`),
  confirm `robots.txt` & `sitemap.xml` return `200 OK` (no `Disallow: /`),
  verify `og:image` share preview, and submit one test contact form if present.
