# Menus, charts and phone apps

Load for dashboards, apps, anything with a menu or chart. Contrast, forms and
keyboard rules live in `quality.md` and `design-system.md`.

## Navigation

- One main menu in one place on every page; show where the person is. Do not
  mix tabs, sidebar and bottom bar at the same level.
- Large screens: sidebar or top bar. Small screens: at most 5 bottom items,
  each with a label.
- Back is predictable and keeps scroll position, filters and typed input.
- Every important screen has its own link.
- Pop-ups have an obvious close and are never the main way to get around.
- Keep delete account and log out apart from normal menu items.
- Deeper than two levels on the web: show a breadcrumb trail.

## Charts and data

- Trend: line. Comparison: bar. Share of a whole: pie only up to 5 parts.
- Label axes and units; format money, dates and numbers for the reader.
- Never rely on color alone (avoid red against green only); offer a table or a
  one-line summary of what the chart shows.
- Show exact values on hover, tap and keyboard focus.
- Design the loading, no-data and failed states. Never draw invented data.
- On phones, simplify (fewer ticks, horizontal bars) instead of shrinking.

## Phone apps (installed, not web pages)

- Respect safe areas: nothing under the notch, status bar or home indicator,
  and no content hidden behind fixed bars.
- Tap targets at least 44x44pt (iPhone) or 48x48dp (Android), with visible
  pressed feedback within about 150ms.
- iPhone: bottom tab bar; support swipe back. Android: top app bar; support the
  system back gesture. Every swipe or drag also has a button.
- Support large system text, reduced motion and, if offered, dark mode tested
  on its own.
- One vector icon family, no emoji as icons.
- Test a small phone, a large one and a tablet, upright and sideways.

Adapted from UI/UX Pro Max by Next Level Builder (MIT, see
`../ui-library/LICENSE`).
