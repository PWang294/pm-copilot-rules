# Steps 3 to 5: Test it, review it, let the owner try it

## 3. Test it

Run every check the project has (typecheck, lint, build, tests), then go
through the slice's acceptance criteria one by one in the running product.
Fill the **Test results** table in `SPEC.md`: criterion, how it was checked,
pass or fail, date. "Not checked" is an honest entry; a guess is not. A failed
row goes back to step 2.

If people see screens: also run the checks in the `ui-ux-library` skill's
`references/quality.md` (WCAG 2.2 AA accessibility, speed, phone/tablet/desktop
sizes) using a **bounded 2-pass visual QA cap**:

- *Pass 1:* inspect desktop, tablet and mobile together, plus keyboard nav,
  `200%` zoom, console errors and primary flows; fix everything in one batch.
- *Pass 2:* confirm fixes once and stop. No open-ended polish loops.

## 4. Review it

The person who built something reads what they meant, not what is there. So
**Production** slices, and anything touching logins, payments or stored data,
get a reviewer who has not seen the work: a helper agent with a fresh start.
(For Firestore security rules in Antigravity, use the read-only
`firebase-rules-auditor` subagent and revise until it scores `>= 4/5`.)

Give the reviewer **exactly this**, and nothing about how you built it or what
you think of it:

- **What to read:** `SPEC.md`, `DESIGN.md` if there are screens, and the
  change (the list of files or the diff).
- **What to do:** for each acceptance criterion, find proof in the code or by
  running it that it is met. Then look for ways to break it: another user's
  data (IDOR), bad input, the same action twice (idempotency), lost connection.
  For Production, also check `references/security-production.md`.
- **What to return:** each problem with where it is, how to make it happen,
  and how serious it is. Any criteria it could not confirm. No fixes, no edits.

Reproduce each finding before acting on it. Fix real ones and re-test. Record
any you decide not to fix, with the reason, in `SPEC.md`. Other tiers: re-read
the change yourself against "done". If no helper agent is available in the
current host (for example Claude.ai), do a separate read-only pass and tell
the owner plainly that it was not independent.

Never tell the owner that a human reviewed it.

## 5. The owner tries it (Approval 2)

Give 3–5 concrete things to click or test, each with what they should see,
including **at least one thing going wrong** (for example "try a card that is
declined" or "submit with a blank email"). Record their feedback in `SPEC.md`
before polishing. Then ask if it is right or what to change.
