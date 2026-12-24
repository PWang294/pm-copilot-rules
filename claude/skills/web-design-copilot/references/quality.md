# Quality checks: usable, fast, findable

Run these on the real page, not from memory. Report each as passed, failed or not checked. An automatic scan finds only some accessibility problems, so do the hands-on checks too.

## Everyone can use it (WCAG 2.2 AA basics)
- Keyboard only: reach and use everything in a sensible order, always see where you are, never get stuck.
- Contrast meets the numbers in `design-system.md`, on every background actually used, including text over pictures.
- Every field has a label, every picture that means something has a description, decorative ones are marked as decoration.
- One main heading, then headings in order. Real buttons and links, not clickable boxes.
- Touch targets at least 24px, 44px for main actions.
- At 200% zoom nothing is cut off. Movement stops for people who ask for less motion.
- Run an automatic scan (axe) and fix what it finds.

## It fits
- Look at 360, 768 and 1280 pixels wide. No sideways scrolling, no broken words, main action visible without hunting on a phone.
- Try the longest real name, an empty list and a long list.

## It's fast
- Aim for: main content visible within 2.5 seconds, response to a tap within 200 milliseconds, layout shift under 0.1 (Google's "good" Core Web Vitals). A test on this machine is an estimate; real numbers come after launch.
- Pictures sized for where they appear, in a modern format, with width and height set. Load ones further down only when needed.
- No library for something the browser does itself.

## It can be found and shared (public pages)
- Clear page title and description, with the facts people search for.
- A share picture, title and description, so a link sent in a chat looks right.
- Language set, icon set, contact and legal links that work.

## It's true
- No invented facts, reviews, numbers or logos. Every gap is marked and on the owner's list.
- Every link and button goes somewhere real, or is marked as not ready.
