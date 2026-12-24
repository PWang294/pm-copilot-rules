# Steps 3 to 5: Test it, review it, let the owner try it

## 3. Test it
Run every check the project has (typecheck, lint, build, tests), then go through the slice's acceptance criteria one by one in the running product. Fill the Test results table in SPEC.md: criterion, how it was checked, pass or fail, date. "Not checked" is an honest entry; a guess is not. A failed row goes back to step 2.

Screens: also run the checks in `web-design-copilot`'s `references/quality.md` (accessibility, speed, phone size).

## 4. Review it
The person who built something reads what they meant, not what is there. So Production slices, and anything touching logins, payments or stored data, get a reviewer who hasn't seen the work: a helper agent with a fresh start.

Give it exactly this, and nothing about how you built it or what you think of it:
- **What to read:** SPEC.md, DESIGN.md if there are screens, and the change (the list of files or the diff).
- **What to do:** for each acceptance criterion, find proof in the code or by running it that it is met. Then look for ways to break it: another user's data, bad input, the same action twice, lost connection. For Production, also `references/security-production.md`.
- **What to return:** each problem with where it is, how to make it happen, and how serious it is. Criteria it could not confirm. No fixes, no edits.

Reproduce each finding before acting on it. Fix real ones and re-test. Record any you decide not to fix, with the reason. Other tiers: re-read the change yourself against "done". No helper agents available: do a separate read-only pass and say that it wasn't independent.

Never tell the owner that a person reviewed it.

## 5. The owner tries it (Approval 2)
Give 3-5 things to click, each with what they should see, including one thing going wrong ("try a card that's declined"). Record their feedback in SPEC.md before polishing. Then ask if it's right or what to change.
