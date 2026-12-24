# Step 1: Agree what "done" looks like

Skip for quick fixes and for work an existing brief already covers. If the owner says "skip the questions", list your assumptions and go straight to the plan.

## First message: at most 3 questions
Answer what you can from the request and the code. State the rest as assumptions in one short list the owner can correct. Ask only the questions whose answers would change what gets built, as multiple choice with your pick first, so "all fine" is a complete reply.

Find out, by asking or assuming: the problem and who has it; who will use it (owner, team, clients, public); what data it holds; how long it lives; what happens if it breaks; when it's needed; what it must work with; the monthly budget.

**Stress-test the idea** in the same message, in two or three lines: does something ready-made already do this, and what is most likely to make it fail?

## Second message: the plan
Write the detail in PROJECT_BRIEF.md and SPEC.md. The message is a one-screen summary of them, about 250 words, in this order:
1. **What you'd get**, as one short story about one real user.
2. **Left for later**, one line.
3. **How careful we'll be** and why, one line.
4. **What it's built with**: language, main services, monthly cost, the runner-up and why not. The language comparison goes in the brief.
5. **The biggest risk**, and what stops it.
6. **🎯 Expert view**: propose the field expert for this project (for example "a salon manager who has run online booking") and give their first point.
7. **❓ Your call**: OK the plan. At most 3 open questions, your picks first.

One OK covers all of it. If the plan includes small saves of the work as it progresses (commits on a side branch), say so here, so the OK covers those too.

## What goes in SPEC.md
- **User stories:** "As a <person>, I want <thing>, so that <reason>." Must-haves only.
- **Journey** in 5-7 plain steps, and what happens when things go wrong: no internet, bad input, empty data, no permission.
- **Acceptance criteria**, numbered (AC1, AC2...), each one something a person could check with a yes or no. "Fast" is not one; "the list appears within 2 seconds on a phone" is.
- **Who can see and do what:** one row per kind of user. Checked on the server, never only by hiding a button.
- **Data and connections:** only what the first slice needs.
- **Places it runs:** where the owner tries it (test copy) and where real users are (live). Test data never mixes with real data.
- **Tasks:** each one small enough to check by itself, listing the AC numbers it satisfies. Riskiest first. Every AC belongs to a task; a task with no AC is extra work, so cut it or explain it.
- Production: the security section, using `references/security-production.md`.

## Choosing what to build with
Prefer what the owner's team and the code already use. Otherwise mature, well-documented tools and the simplest option for the tier, with strict type checking for new projects. In the brief, compare the pick with a runner-up on: catching mistakes, growing, upkeep, ready-made parts, how well AI tools and developers handle it, hosting cost. If code exists, say what switching would cost. Before adding a dependency, check it is maintained, has no known vulnerabilities and no problem license (GPL, AGPL, unclear).

Explore: skip the documents. State the approach and defaults in 2-3 lines and go.
