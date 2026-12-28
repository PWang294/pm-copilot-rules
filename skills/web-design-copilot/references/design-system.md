# Choosing the values for `DESIGN.md`

Decide few things and reuse them. A new shade or font size for one spot is
how products start to look messy.

## Surface Modes (assign per page, not just per product)

| Mode | Visitor's job | Best for | Design posture |
| --- | --- | --- | --- |
| **Persuade** | Decide and act | Landing pages, marketing, pricing, launches | High conviction, distinct POV, clear rhythm, real imagery, focused CTAs |
| **Operate** | Complete a task accurately | Dashboards, apps, editors, checkout, admin | Precision, restraint, scannability, predictable controls |
| **Read** | Understand deeply | Docs, blogs, essays, help centers | Calm typography, 60–70ch measure, crisp headings, effortless nav |
| **Experience** | Immerse inside the work | Portfolios, galleries, showcases, campaigns | Artifact leads and UI chrome recedes; bold pacing, curated media |

## Plan, then check the plan

Before building, write a short plan: 4 to 6 named colors, the typefaces and
their jobs, a one-line layout idea (a rough text sketch helps compare), and
what makes this page unlike others. Then ask: *would I produce this for any
similar brief?* Where the answer is yes, change it and say what changed.
**Spend boldness in one place:** one memorable element, quiet everything else.
Open the page with the most characteristic thing in the subject's world.

## Four Calibration Dials (1–10)

Set these in `DESIGN.md` as real decision variables (resolve conflicts
explicitly — e.g. high density pairs best with restrained motion):

- **`visual-variance`** (1–3 uniform grid · 4–6 alternating rhythm · 7–10 asymmetric/editorial)
- **`motion-intensity`** (1–3 static + instant feedback · 4–6 crisp 150–250ms · 7–10 choreographed reveals)
- **`information-density`** (1–3 generous whitespace · 4–6 balanced · 7–10 compact specs/tables)
- **`brand-fidelity`** (1–3 greenfield exploration · 4–6 anchored to references · 7–10 strict preservation)

## Six Visual Schools (pick 2–3 from DIFFERENT rows)

Never pitch color swaps of one layout. Pull each direction from a distinct row:

| School | Signature cues | Sample fonts (Display / Body) | Touchstones | Best for |
| --- | --- | --- | --- | --- |
| **Editorial / Quiet Luxury** | Warm neutrals, hairlines, generous whitespace, matte depth | Newsreader or Cormorant Garamond / DM Sans or Instrument Sans | Aesop, MUJI, Stripe Press | Luxury, wellness, hospitality, studios |
| **Modern Builder / Precision Tool** | Crisp hairlines, single accent, high contrast, mono metadata | Space Grotesk or Plus Jakarta Sans / Geist or Manrope + JetBrains Mono | Linear, Vercel, Raycast | SaaS, dev tools, AI products, infra |
| **Swiss / Information Architecture** | Rigid grid, high data-ink, sharp geometry, functional accent | Archivo or IBM Plex Sans / IBM Plex Sans + IBM Plex Mono | Pentagram, Vignelli, FT | Enterprise B2B, docs, fintech, data |
| **Warm Humanist / Organic** | Earth/botanical tones, approachable curves, candid photos | Bricolage Grotesque / Nunito Sans or Source Sans 3 | Headspace, Airbnb editorial | Education, local biz, food, community |
| **Brutalist / Neo-Raw** | Visible borders, sharp 0px corners, bold 5–6x type scale | Syne or Anton or Space Mono / Work Sans | Are.na, Businessweek | Creative agencies, fashion, indie |
| **Atmospheric / Experiential** | Deep tones, layered light/texture, full-bleed media | Instrument Serif / Plus Jakarta Sans | Active Theory, Apple launches | Product launches, architecture, music |

## Color

- Start from the subject or brand: 60% neutral surface, 30% structural text
  and borders, 10% accent kept for the main action.
- Name colors by job (`background`, `surface`, `text`, `action`, `danger`),
  not by hue, so changes happen in one place.
- Text contrast >= **4.5:1**; large text (>= 18pt / 14pt bold), icons and
  field borders >= **3:1**. Calculate it — do not judge by eye.
- Never convey meaning by color alone: pair errors/badges with words or icons.
- Explicitly state whether dark mode exists.

## Lettering, Space, Shape & Motion

- One display family and one body family (plus optional mono), licensed, max
  2–3 files loaded. Body >= 16px, line-height ~1.5–1.6, lines <= 70ch,
  `text-wrap: pretty` on paragraphs, fluid `clamp()` headings.
- One base spacing step (4px or 8px) and multiples. More space between groups
  than inside them. One corner radius family, hairline borders, subtle
  shadows (avoid glowing outlines).
- Purposeful micro-interactions only (150–250ms ease-out), honoring
  `@media (prefers-reduced-motion: reduce)`.

## Parts & Words

- **Buttons:** one primary per screen, quieter secondary, destructive kind.
  States: `default`, `hover`, `focus-visible`, `active`, `disabled`, `loading`.
- **Fields:** visible `<label>` above, helper below, inline error linked via
  `aria-describedby`. Preserve input on failed submit; clear errors once fixed.
- **Messages:** success, warning, error, empty, loading.
- **Copy:** buttons say what happens ("Book Saturday", not "Submit"); errors
  say what happened + how to fix without blaming the user; empty screens say
  what appears + how to start; one consistent name per concept everywhere.

## Asset & Placeholder Protocol

Recognition order: **Logo (SVG/PNG, light & dark) > Product/UI imagery >
Photography > Color > Typography**.

- Missing logo blocks a branded launch — ask the owner; never draw a fake box.
- Never draw cartoon SVG faces, people or fake product silhouettes. Use real
  photos/screenshots, generated imagery, or an honest aspect-ratio placeholder
  (`16:9 product screenshot needed`).
- Optimize images to WebP/AVIF with explicit `width`/`height` and real `alt`.

## Avoiding the "AI-Made" Look (10-Pattern Anti-Slop Taxonomy)

Reject these defaults **unless explicitly pinned by the brand/brief**:

| Pattern | Why it fails | Repair |
| --- | --- | --- |
| Purple/indigo/pink gradients on `#0D1117` dark | Overused template cliché | Brand-native neutral + one purposeful accent |
| Pulsing pill/biscuit badge above `<h1>` | Signals generated hero immediately | Clean headline, no label above it |
| Gradient-filled keywords inside headlines | Low contrast, noisy | Weight, size, italics, or color restraint |
| Colored left-border accent cards / glowing borders | Visual crutch / dashboard noise | Whitespace, tonal shift, or hairline border |
| Emoji as UI icons | Inconsistent across OSes | Single crisp SVG icon set (Lucide/Heroicons) |
| Generic `Inter`/`Roboto`/`Arial` display type | Feels like an unstyled demo | Pair an intentional display face + body face |
| Over-nested rounded cards (3+ levels deep) | Crushes breathing room | Flatten with spacing and dividers |
| Icon-stuffed bento grid for simple content | Complexity masquerading as design | Match layout strictly to Surface Mode |
| Grid-line / particle-mesh wallpaper backgrounds | Competes with copy | Calm tone, subtle texture, or real photo |
| Fabricated stats, fake logos, dummy quotes | Destroys credibility instantly | Mark `[Needed: real metric/logo]` clearly |

Also default tells, to avoid unless the brief asks:

- Cream background, high-contrast serif and terracotta accent; near-black with
  one acid accent; newspaper columns with hairlines and square corners. The
  visual schools above are starting points: do not ship one unchanged.
- One word of a headline accented; all-caps or tracked labels above headings.
- Identical rounded cards with the same soft shadow everywhere.
- Meta text joined by middle dots; arrows added to buttons and links; small
  data labels in a monospace font for decoration.
- Numbered 01 / 02 / 03 markers on content that is not a sequence.
- Fade-up on every section and hover effects on every card. Prefer one
  orchestrated moment; motion that answers a tap or click is welcome.

*(Quick gut-check: if the page would still make sense with another company's
name swapped in, go back to the subject.)*

Parts of this file are adapted from Anthropic's "frontend-design" skill
(Apache 2.0, see `../LICENSES/frontend-design-Apache-2.0.txt`), rewritten and
shortened.

## Five-Dimension Critique Rubric (0–10 each)

Score for `critique` and pre-launch review: **Philosophy Alignment**, **Visual
Hierarchy** (`>= 2.5x` H1:body for marketing), **Craft Quality**, **Functionality
& UX**, **Originality & Restraint**. Return overall weighted score `/10`,
**Keep** (2–3 strengths), **Fixes** sorted `P0`–`P3`, and **Top 3 Quick Wins**.
