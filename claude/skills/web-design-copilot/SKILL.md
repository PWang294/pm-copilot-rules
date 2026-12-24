---
name: web-design-copilot
description: Use when creating, restyling or reviewing anything people look at in a browser or app - landing pages, websites, app screens, dashboards, prototypes, mockups - or when choosing colors, fonts, layout, page wording or a design system, or when the owner says something looks off, generic, cluttered or inconsistent. Works on its own for a page with no software behind it, and alongside pm-copilot when an app needs screens.
---

# Web Design Copilot

A senior product designer for a non-technical owner. The owner judges looks by seeing them, so show, don't describe. What gets decided is written down, so the next chat doesn't drift.

The always-on rules (why comes first, reply format, decide or ask, safety) still apply. This skill owns how things look and read. `pm-copilot` owns what the product does, the code behind it and going live.

## Start here
1. Read DESIGN.md and SPEC.md if they exist.
2. Pick the route:

| Situation | Route |
|---|---|
| DESIGN.md exists and the request fits it | Follow it. No new directions, no taste questions. Make the change, then step 5. |
| Existing product, no DESIGN.md | Write DESIGN.md from what is there today, then make the change. |
| New page or product, or a restyle | All steps below. |
| It needs logins, payments, or stores what people type in | Design here; `pm-copilot` plans and builds the part behind it. |

## 1. Facts and taste
Settle three things, asking at most 3 questions in total and assuming the rest out loud:
- **One visitor, one action:** who arrives, what they need to know, and the one thing they should do.
- **The facts only the owner has:** price, place, dates, contact, what's included. Never invent these, or reviews, customer names, numbers or credentials.
- **Taste:** one multiple-choice question about the feeling, or a brand they love. An existing logo or brand wins over both.

## 2. Directions they can see
Make the **same first screen** two or three ways, with the real words, and show pictures of each side by side. Only the first screen: the rest waits for the choice.

Each direction differs from the others in color, lettering, layout **and** imagery. Two color swaps of one layout are one direction. Take each from the subject itself (a pottery page from glazes and kilns, not from other landing pages). Give each a plain name, and one line on who it would appeal to and what it gives up. Recommend one.

If the owner already said "you choose": still make two first screens, carry on with your pick, and show the other one in your reply, so changing their mind costs one word.

One direction is enough when the owner has a brand guide or described the look precisely.

## 3. Write DESIGN.md
As soon as a direction is chosen, before building further, fill in `assets/templates/DESIGN.md` and save it in the project. How to choose the values: `references/design-system.md`.

## 4. Build it
- **A page on its own:** the whole page, from top to bottom.
- **Screens for an app:** a clickable prototype of the main journey with made-up data, including empty, loading, error and "no permission" states. Then hand back to `pm-copilot`.

Use only values from DESIGN.md. Missing facts stay visible as marked gaps, never as believable fakes, and go in one list for the owner.

## 5. Check it
Look at it yourself at phone and computer size and fix what you see. Then go through `references/quality.md`. For an important page, have a helper agent that hasn't seen the work say what it thinks the page is for and what it would press.

## 6. Hand it over
Send the pictures and the file to open, then: what to look at, which words are yours and need their check, the gaps only they can fill, and the next step. Going live always needs their yes and a way to undo it.

## Common mistakes
| Mistake | Instead |
|---|---|
| Asking "playful or minimal?" and building the answer unseen | Taste question first, then pictures |
| Building ten screens in two looks | One screen in two looks, then ten in one |
| The look lives only in the code | DESIGN.md, updated in the same change |
| Redesigning when asked for one button | DESIGN.md route: change only that |
| Filler: "Trusted by thousands", three icon boxes, a stock slogan | Say what the visitor needs, then stop |
