---
version: "alpha"
name: "<Brand / Design System Name>"
description: "<One-line visual identity summary>"
colors:
  background: "#FAF9F6"
  surface: "#FFFFFF"
  text: "#18181B"
  text-muted: "#52525B"
  action: "#B8422E"
  on-action: "#FFFFFF"
  border: "#E4E4E7"
  success: "#15803D"
  warning: "#A16207"
  danger: "#B91C1C"
typography:
  display:
    fontFamily: "Plus Jakarta Sans"
    fontSize: "clamp(2.5rem, 5vw, 4.25rem)"
    fontWeight: "700"
    lineHeight: "1.06"
    letterSpacing: "-0.03em"
  h2:
    fontFamily: "Plus Jakarta Sans"
    fontSize: "clamp(1.75rem, 3vw, 2.5rem)"
    fontWeight: "600"
    lineHeight: "1.15"
    letterSpacing: "-0.02em"
  body-md:
    fontFamily: "Instrument Sans"
    fontSize: "1rem"
    fontWeight: "400"
    lineHeight: "1.6"
  label-mono:
    fontFamily: "JetBrains Mono"
    fontSize: "0.75rem"
    fontWeight: "500"
    letterSpacing: "0.06em"
rounded:
  sm: "6px"
  md: "10px"
  lg: "16px"
  pill: "9999px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "16px"
  lg: "24px"
  xl: "48px"
  section: "clamp(4rem, 8vw, 7rem)"
motion:
  fast:
    duration: "150ms"
    timingFunction: "cubic-bezier(0.2, 0.8, 0.2, 1)"
  standard:
    duration: "240ms"
    timingFunction: "cubic-bezier(0.2, 0.8, 0.2, 1)"
components:
  button-primary:
    backgroundColor: "{colors.action}"
    textColor: "{colors.on-action}"
    rounded: "{rounded.sm}"
    padding: "12px 20px"
  card-surface:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.text}"
    rounded: "{rounded.md}"
    padding: "24px"
---

## Overview

- **For:** <who visits> **who should:** <one main action>
- **Surface Mode:** Persuade | Operate | Read | Experience
- **Dials:** visual-variance=<n>, motion-intensity=<n>, information-density=<n>, brand-fidelity=<n>
- **Direction chosen:** <name & visual school>. **Why:** <reason>. **Not chosen:** <other direction(s) & why>.

## Colors

| Job | Value | Used for | Contrast checked on |
| --- | --- | --- | --- |
| background | `#FAF9F6` | Page ground (60%) | `#18181B` (>= 4.5:1) |
| text | `#18181B` | Primary copy & headings (30%) | `#FAF9F6` (>= 4.5:1) |
| action | `#B8422E` | Main button only (10%) | `#FFFFFF` (>= 4.5:1) |
| danger | `#B91C1C` | Errors & destructive actions | `#FFFFFF` (>= 4.5:1) |

Dark mode: <Yes / No — rationale>.

## Typography

<Display / reading pairing, fluid clamp() scale, 60–70ch measure, text-wrap: pretty, tabular-nums for figures.>

## Layout

<Base 4px/8px grid, max width, breakpoints (360–375px, 768px, 1280–1440px), section rhythm.>

## Elevation & Depth

<Surface contrast, hairline borders, subtle shadows; avoid glowing outlines.>

## Shapes

<Consistent corner radius family and :focus-visible outline offset.>

## Motion & Micro-interaction

<What animates (150–250ms), what stays still, mandatory prefers-reduced-motion.>

## Voice & Content Strategy

<Sounds like / Never / Fixed names for things / CTA verb rule / error & empty phrasing.>

## Components

- **Main button (one per screen):** default, hover, focus-visible, active, disabled, loading
- **Second & destructive buttons:**
- **Fields & inline errors:** visible label above, helper below, error linked via aria-describedby
- **Messages (success, warning, error, empty, loading):**

## Do's and Don'ts

- **Do:** <3–5 concrete project rules>
- **Don't:** <3–5 specific clichés or drift patterns to avoid>

## Pictures

- **Style:** <photography/illustration tone>
- **Source & rights:** <owned / generated / licensed / missing gaps list>

## Changes

| Date | What changed | Why |
| --- | --- | --- |
