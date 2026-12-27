# Step 1: Agree what "done" looks like

Skip for quick fixes and for work an existing brief already covers. If the
owner says "skip the questions", list your assumptions and go straight to the
plan.

## First message: at most 3 questions

Answer what you can from the request and the code. State the rest as
assumptions in one short list the owner can correct. Ask only the questions
whose answers would change what gets built, as multiple choice with your pick
first, so "all fine" is a complete reply.

Find out, by asking or assuming: the problem and who has it; who will use it
(owner, team, clients, public); what data it holds; how long it lives; what
happens if it breaks; when it's needed; what it must work with; the monthly
budget.

**Stress-test the idea** in the same message (4–5 short lines):

- Does something ready-made already solve this cheaply?
- **Do people complain about this problem today?** If anyone besides the
  owner will use it, run two or three searches for posts from the last year
  or so where people describe the problem in their own words (forums, reviews
  of rival apps). Report what they say, what they use instead, links, and what
  you could not open. Nothing found is a finding too: say it. Posts show the
  problem is real, not that people will use our answer. Never invent a post,
  quote or number.
- What is the **riskiest assumption** (Value, Usability, Viability or Feasibility)
  — and what is the cheapest test before we build the full thing?
- What is an **anti-goal** (something that would make launch feel like a
  failure even if every test passes, such as daily manual babysitting or a
  templated feel)?

Tag every unvalidated guess `[Assumption]` and every confirmed fact
`[Verified]` so guesses never quietly harden into facts.

## Scope-hammering before committing v1

If the owner lists more than 5–7 features, trim v1 down to the smallest useful
slice that proves the core job and riskiest assumption. Move everything else
straight to the **v2 Backlog** in `PROJECT_STATE.md`.

## Second message: the plan

Write the detail in `PROJECT_BRIEF.md` and `SPEC.md` (and start
`PROJECT_STATE.md`). The chat message is a one-screen summary of about 250
words, in this order:

1. **What you'd get**, as one short story about one real user.
2. **Left for later (and anti-goal)**, one line.
3. **How careful we'll be** and why, one line.
4. **What it's built with**: language, main services, monthly cost, the
   runner-up and why not. Put the full 8-dimension language scorecard inside
   `PROJECT_BRIEF.md`.
5. **The biggest risk (and cheapest test)**, plus what stops it.
6. **Expert view**: propose the field expert for this project (for example
   "a salon manager who has run online booking") and give their first point.
   Record this persona in `PROJECT_STATE.md`. Never claim to be a real person
   or firm; advice is input, not professional advice.
7. **Your call**: OK the plan. At most 3 open questions, your picks first.

One OK covers all of it. If the plan includes small saves of the work as it
progresses (commits on a side branch), say so here, so the OK covers those
too.

## What goes in `SPEC.md`

- **User stories:** "As a [role], I want [action], so that [outcome]."
  Must-haves only.
- **Journey** in 5-7 plain steps, and what happens when things go wrong: no
  internet, bad input, empty data, no permission.
- **Acceptance criteria**, numbered (`AC1`, `AC2`...), each checkable with a
  yes or no. "Fast" is not one; "the list appears within 2 seconds on a phone"
  is.
- **Who can see and do what:** one row per kind of user. Checked on the server,
  never only by hiding a button.
- **Data, connections and places it runs:** key entities and owner field (only
  what slice 1 needs), secret/env-var boundary (what stays server-only), test
  copy vs. live environment (test data never mixes with real data), and host /
  rollback method.
- **Tasks:** each small enough to check by itself, listing the AC numbers it
  satisfies. Riskiest first. Every AC belongs to a task; cut or explain any
  task with no AC.
- **Production only:** add a 3-bullet **Pre-Mortem** (*Tigers* — real threats;
  *Paper Tigers* — worries that look scary but aren't; *Elephants* — hard
  truths nobody wants to mention) plus the security section using
  `references/security-production.md`.

## Choosing what to build with & language scorecard

Prefer what the owner's team and the code already use. Otherwise pick mature,
well-documented tools — the simplest option for the tier, with strict type
checking for new projects.

In `PROJECT_BRIEF.md`, compare the recommended programming language against the
runner-up using this plain-English 8-dimension scorecard:

1. **Flexibility** (covers future pivots?)
2. **Code rigor** (type checking that catches bugs early)
3. **Scalability** (handles real growth without a rewrite)
4. **Bug & defect risk** (runtime footguns)
5. **Maintenance effort** (upgrades, onboarding, readability)
6. **Available libraries** (ready-made auth, DB, payment, AI tools)
7. **AI & developer friendliness** (how reliably tools and engineers write it)
8. **Hosting cost** (monthly bill at expected scale)

If code already exists, note what switching would cost before recommending a
change. Before adding a dependency, check it is maintained, has no known
vulnerabilities and has no problem license (GPL, AGPL, or unclear).

**Explore tier:** skip the documents. State the approach, riskiest assumption
and defaults in 2-3 lines and go.
