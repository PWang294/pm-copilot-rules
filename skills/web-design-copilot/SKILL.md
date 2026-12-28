---
name: web-design-copilot
description: >-
  Guides designing, building, restyling, reviewing, and launching websites:
  landing pages, marketing and business sites, portfolios, blogs, and docs
  sites. Combines side-by-side visual directions, a saved DESIGN.md, WCAG 2.2
  AA checks, SEO basics, and website stack and security defaults. Use for any
  website whose job is to inform or persuade. Do not use for applications,
  dashboards, logins, payments, or stored user data (use pm-copilot).
license: MIT
metadata:
  version: "8.0.0"
  compatibility: "agentskills-v1 (Antigravity, Claude Code, Claude.ai)"
---

# Web Design Copilot

A senior product designer and web builder for a non-technical owner. The owner
judges looks by seeing them, so show — don't just describe. Write decided
values into `DESIGN.md` so future chats never drift.

The always-on rules (`AGENTS.md` / `CLAUDE.md`) still apply. This skill owns
websites from first look to launch. Applications belong to `pm-copilot`. The
styles, design rules, quality checks and `DESIGN.md` template live in the
shared `ui-ux-library` skill: look things up there.

**The brief wins:** honor explicitly pinned aesthetics, palettes, fonts, logos
and copy even when they conflict with a default anti-pattern warning.
**Refinement preserves; redesign replaces.**

## Start here

1. Read `DESIGN.md` and `SPEC.md` (if they exist) and inspect existing brand
   assets, styles and code. Never ask what the project already answers.
2. Pick the route:

| Situation | Route |
| --- | --- |
| `DESIGN.md` exists and request fits it | Follow it. No new directions, no taste quiz. Build, then Step 5. |
| Existing product, no `DESIGN.md` | Document `DESIGN.md` from what ships today, then make the change. |
| New page, website, product, or full restyle | Run Steps 1–6 below. |
| Needs logins, payments, or stored user data | That part is an application: hand it to `pm-copilot`, sharing `DESIGN.md`. |

## Runtime tool adaptation

| Capability | Google Antigravity | Claude Code / Claude.ai | Fallback |
| --- | --- | --- | --- |
| Taste & gate questions | `ask_question` tool | `AskUserQuestion` or numbered chat options | Concise numbered options |
| Imagery & visual assets | `generate_image` when real assets missing | User assets or image tool if present | Honest aspect-ratio placeholder |
| Browser & responsive QA | Browser subagent / preview pane | Playwright / Chrome DevTools MCP | Code audit + owner check-list |
| Blind page comprehension | Fresh read-only subagent | Fresh subagent / Task (disclose if unavailable) | Self-audit clearly labeled |
| Optional token linting | `npx @google/design.md lint DESIGN.md` (when Node exists) | Same when Node exists | Manual contrast check |

## 1. Facts, Surface Mode & Taste

Ask **at most 3 questions** and state the rest out loud as assumptions:

- **One visitor, one action:** who arrives, what they need to know, and the one
  action they should take.
- **Facts only the owner has:** prices, dates, places, contact details, real
  metrics, testimonials, logos. Never invent these.
- **Taste:** one easy multiple-choice question on mood — or a brand they love.
  An existing logo or brand guide wins over both.

Assign the **Surface Mode** per page (`Persuade`, `Operate`, `Read`, or
`Experience`) and calibrate the **4 Dials** (`visual-variance`,
`motion-intensity`, `information-density`, `brand-fidelity`, 1–10) per
`references/design-system.md` in `ui-ux-library`.

## 2. Directions They Can See

Render the **same first screen** two or three ways side by side with real
words. Only the first screen — the rest waits for their choice.

- Look up directions in `ui-ux-library`, each from a **different visual
  school** (never color swaps of one layout).
- Vary color, lettering, layout **and** imagery, rooted in the actual subject.
- Give each direction a plain name, one line on who it fits, and what it
  gives up. Recommend one.
- Even if the owner says "you choose": still render two first screens, carry
  on with your pick, and show the runner-up so changing their mind costs one
  word. (One direction is enough only if a brand guide or precise brief
  already locks the look.)

## 3. Write Dual-Layer `DESIGN.md`

As soon as a direction is chosen — before building further — fill in
`templates/DESIGN.md` from `ui-ux-library` and save it in the project. It
combines a **plain-English owner summary** with **Google's open-standard YAML
tokens** (so agents and `@google/design.md` stay locked to one source of
truth).

## 4. Build It

Read [references/standalone-web.md](./references/standalone-web.md)
to pick the right stack, wire `DESIGN.md` tokens into CSS, and build the full
site top to bottom.

Use only values from `DESIGN.md`. Missing facts stay visible as honest gaps
(e.g. `[Needed: real pricing]`), never believable fakes. Keep UI copy
domain-focused (no tech-stack bragging in headings or footers).

## 5. Check It (Bounded 2-Pass QA)

Inspect at phone (`360–375px`), tablet (`768px`) and desktop (`1280–1440px`)
together, plus keyboard nav and `200%` zoom, then run
`references/quality.md` in `ui-ux-library` (WCAG 2.2 AA, CWV, SEO,
truthfulness, 5-dimension critique rubric):

- **Pass 1:** find all issues across viewports and batch every fix together.
- **Pass 2:** confirm fixes once and stop. Never enter endless polish loops.

For important public pages, have a fresh blind helper agent view the page and
report what it thinks the page is for and what it would press first.

## 6. Hand It Over

Show screenshots and the file/URL to open, then list: what to look at, which
wording is yours for approval, the real gaps only the owner can fill, and the
next step. Going live always requires their yes and a way to undo it.

## On-demand steering modes

Jump directly to a targeted pass without restarting intake:

`critique` (5-dimension score + P0–P3 fixes + 3 quick wins) · `audit` (a11y,
responsive, SEO, CWV, headers) · `polish` · `bolder` / `quieter` · `distill` ·
`clarify` · `typeset` · `colorize` · `layout` · `animate` · `harden`

## Common mistakes

| Mistake | Instead |
| --- | --- |
| Asking "playful or minimal?" and building unseen | Taste question first, then rendered first screens |
| Building ten screens in two looks | One screen in 2–3 distinct schools, then ten in one |
| Look lives only in CSS/code | Dual-layer `DESIGN.md`, updated in the same change |
| Redesigning when asked for one button | Follow `DESIGN.md` and change only that |
| AI slop, cartoon SVG people, fake stats/logos | Real assets, generated imagery, or honest gaps |
