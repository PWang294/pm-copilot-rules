# Quality checks: usable, fast, findable, true

Run these on the real rendered page, not from memory. Report each as `passed`,
`failed` or `not checked`. Cap visual polish at **2 bounded passes** (inspect
all viewports -> single batched fix -> confirm once -> stop).

## Everyone can use it (WCAG 2.2 AA basics)

- Keyboard only: reach and use everything in logical order, always see
  `:focus-visible`, never get trapped.
- Contrast meets `references/design-system.md` (4.5:1 text; 3:1 large text,
  icons, borders) on every background actually used, including text over images.
- Every field has a visible `<label>`; informative images have descriptive
  `alt` text; decorative images use `alt=""`.
- Exactly **one `<h1>` per page**, then headings in order (`h1 -> h2 -> h3`).
  Real `<button>` and `<a>` elements, not clickable `<div>`s.
- Touch targets on the web >= 24px minimum, **44x44px** for mobile primary
  actions (installed phone apps: see `interface-rules.md`).
- At **200% zoom** nothing is clipped or overlapping. Animations stop or soften
  under `@media (prefers-reduced-motion: reduce)`.
- Run an automated scan (e.g. `axe`) when available, plus hands-on checks.

## It fits (responsive reflow)

- Inspect **`360–375px`**, **`768px`**, and **`1280–1440px`** together in Pass 1.
  No horizontal scrolling, no clipped labels, main action clear without hunting.
- Test the longest realistic name/title (`overflow-wrap: anywhere` on long
  URLs/IDs), an empty state, and a long list.

## It's fast (Core Web Vitals budget)

- **LCP `< 2.5s`**: preload hero image (`fetchpriority="high"`), WebP/AVIF,
  eliminate render-blocking JS/CSS, avoid heavy hero videos.
- **CLS `< 0.1`**: explicit `width`/`height` or `aspect-ratio` on images and
  embeds; `font-display: swap` with matched fallback metrics.
- **INP `< 200ms`**: minimal client JS (Astro islands / Server Components),
  debounce search, no heavy main-thread animation loops.
- No library for something the browser already does natively.

## It can be found and shared (public pages)

- Unique `<title>` (`<= 60` chars) and `<meta name="description">` (`120–160`
  chars) on every route.
- Semantic HTML landmarks (`<header>`, `<nav>`, `<main>`, `<article>`, `<footer>`).
- `<link rel="canonical">` using the live production domain.
- Open Graph (`og:title`, `og:description`, `og:image` `1200x630`, `og:url`)
  and Twitter Card (`summary_large_image`) tags.
- `robots.txt` (verify no accidental staging `Disallow: /`!) and `sitemap.xml`.
- Structured data (`application/ld+json` matching visible copy) where relevant.
- **AI assistants can read it:** `robots.txt` and the host's bot settings let
  AI *search* crawlers in (some hosts block bots by default; check current
  docs). Letting AI companies *train* on the site is a separate choice: ask the
  owner. Key facts (what, where, hours, prices, contact) are in the page's HTML
  without scripts. Never promise that an assistant will recommend the site.
- Favicon (`svg` + fallback), `apple-touch-icon`, web manifest, custom `404`.
- Redesigns: **301 redirect map** verified so existing URLs/SEO do not break.

## It's true & blind comprehension check

- No invented facts, reviews, stats, customer logos or fake product shots.
  Every missing real item is visibly marked and listed for the owner.
- Every link and button goes somewhere real or is explicitly marked pending.
- **Important public pages:** ask a fresh blind helper agent (or clearly label
  a self-check if no subagent exists) *"what do you think this page is for,
  and what would you press first?"* before launch.
