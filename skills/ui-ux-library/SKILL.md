---
name: ui-ux-library
description: >-
  Searchable library of interface styles, color palettes, font pairings, page
  layouts, chart types and usability rules, plus the shared design rules,
  quality checks and DESIGN.md template. Use when choosing or checking how any
  screen, page, dashboard or chart should look or work, when the owner asks
  for style, color, font or chart options, or when pm-copilot or
  web-design-copilot needs a design decision. Does not plan or build products.
license: MIT
metadata:
  version: "8.0.0"
  compatibility: "agentskills-v1 (Antigravity, Claude Code, Claude.ai)"
---

# UI/UX Library

A reference shelf, not a project manager. Look up what the task needs, decide
with the rules below, and hand the answer back. Never load the whole catalog.

## The catalog suggests; these rules decide

Search results are ideas, matched by keyword. They can be wrong for the
people using the screen. Before using one:

1. What the owner pinned (brand, colors, fonts) wins over everything.
2. An existing `DESIGN.md` wins over a new search.
3. Drop any result marked `risk:high` for accessibility, and any that breaks
   [references/design-system.md](./references/design-system.md) (contrast,
   the "AI-made" look).
4. Never add testimonials, statistics, client logos or badges the owner has
   not supplied, even when a layout calls for them.

If nothing fits, say so and use `references/design-system.md` alone.

## Look something up

Needs Python 3, nothing to install. `<here>` is this skill's folder; run from
anywhere. Use 2 to 5 plain words per search.

| Need | Command |
| --- | --- |
| A whole look for a new product | `python3 <here>/catalog/scripts/search.py "dentist family calm" --design-system -f markdown` |
| One thing | `python3 <here>/catalog/scripts/search.py "sales over time" --domain chart -n 3` |
| Advice for one code framework | `python3 <here>/catalog/scripts/search.py "form errors" --stack nextjs` |

Domains: `style`, `color`, `typography`, `google-fonts`, `landing`, `product`,
`chart`, `ux`, `icons`, `gsap` (motion), `web` (app interface).

For two or three directions, run separate searches with different moods and
take each from a different visual school in `references/design-system.md`. No
Python: use `references/design-system.md` and say the catalog was not searched.

## Files

- [references/design-system.md](./references/design-system.md): page modes,
  visual schools, color, lettering, wording, the "AI-made" look to avoid.
- [references/quality.md](./references/quality.md): usability, speed and
  accuracy checks on the finished screen.
- [templates/DESIGN.md](./templates/DESIGN.md): where chosen values are saved.
- `catalog/references/quick-reference.md` (full usability rules) and
  `catalog/references/pro-rules.md` (phone apps): open only for a detailed review.

## When the owner calls this directly

Show two or three options that differ in kind, each with a plain name, who it
suits and what it gives up. Recommend one. Change nothing in a project.

`catalog/` is from UI/UX Pro Max by Next Level Builder, used under the MIT
license in `catalog/LICENSE`.
