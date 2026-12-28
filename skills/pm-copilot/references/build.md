# Step 2: Build one thin slice

Match the build order to whether people see screens:

- **UI-facing apps (screens exist):** Open `web-design-copilot` first so it
  shows 2–3 rendered directions (new product with no `DESIGN.md` only) of the first screen, saves the choice in
  `DESIGN.md` and builds a clickable prototype. Record owner feedback in
  `SPEC.md` before wiring backends or payments. Moving a button in a drawing
  takes minutes; moving it after payments are wired means testing payments
  again.
- **Headless APIs, scripts, automations & backend-only tools:** Settle the
  data model, input/output contracts and core logic first, backed by passing
  unit and integration tests, before connecting external triggers or schedules.

Then build the slice:

1. **One feature from start to finish** (screen, logic, stored data — or
   trigger, logic, output), the riskiest first. Settle only the data and
   connections this slice needs.
2. **One task at a time**, in `SPEC.md` order. For each: write the check for
   its acceptance criteria, build until it passes, run the project's other
   checks, tick it off.
3. **Save after each task** on a side branch, if the approved plan said so.
   Never straight to the main version.

## Changing how data is stored

Undoing code does not bring back lost data. When saved data already exists
(renaming, splitting, moving or removing a field or table), never change it in
place. Take a backup, rehearse on a copy, then ship in separate steps:

1. **Add** the new field or table beside the old one.
2. **Write both** from the app.
3. **Copy** existing records across in small batches, then compare counts and a
   sample.
4. **Switch reading** to the new one and watch it for a while.
5. **Remove the old one** in a later release, only after nothing uses it, with
   the owner's yes. This step cannot be undone without the backup.

Steps 1 to 4 must each be reversible. Adapted from "deprecation-and-migration"
in Agent Skills by Addy Osmani (MIT, see `../LICENSES/agent-skills-MIT.txt`).

Edit what exists; do not regenerate whole files unnecessarily. Change only
what the task needs. Before a big rework, make a recovery branch and say so.
Build every screen strictly from `DESIGN.md`; if it does not cover something,
add the new rule there first — do not improvise on one screen.

By tier:

- **Explore:** fastest working demo with local checkpoints once the owner has
  said yes to saving that way.
- **Build:** side branches, local checks, and a suggestion to run automatic
  tests on GitHub (CI).
- **Production:** protected `main` version, pull requests with automatic
  checks, dependency and secret scans, and `references/security-production.md`
  controls built into the slice (not bolted on later).

When deploying on Google Cloud / Firebase inside Antigravity, delegate
provisioning and rules authoring to `firebase-integration` and
`firebase-write-rules` rather than improvising manual setup commands.
