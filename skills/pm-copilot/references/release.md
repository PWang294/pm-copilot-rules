# Step 6: Ship, then watch

## Before asking (Approval 3)

- Every acceptance criterion in scope has a `pass` in the Test results table.
- `README.md` says how to run it, put it live, and go back. `.env.example`
  lists every setting, with no real values.
- **Way back:** say how to return to the last working version and how long it
  takes. Try it on the test copy when data or a public product is involved.
- **Data:** a backup exists and has been restored once. Database changes can
  be undone, or the plan says what happens if not.
- **Auth & payments cutover (if used):** live domain added to OAuth authorized
  domains (e.g. Firebase Auth), production webhook endpoint verified `200 OK`,
  test keys swapped for live keys, and DB rules / RLS verified.
- **Launch & legal readiness (public products):** plain-English release notes
  drafted (no ticket jargon); Privacy Policy, Terms (and Refunds if commerce)
  linked where needed; reminder that regulated wording needs lawyer review.
- **First users (if anyone besides the owner will use it):** the first 10 to
  20 people, where to reach them, and a short message drafted for the owner to
  send. Use an installed marketing or outreach skill for the wording if there
  is one. Never invent an audience, a waitlist or a sign-up number.
- **Production:** everything in `references/security-production.md`.

Go through the list above and `references/security-production.md`, and write
everything missing into `PROJECT_STATE.md` under **Known issues and blockers**.

Then ask, in one message of about 350 words with these parts, in this order:

1. **Result:** ready or not, and the main reason, in 2–3 sentences.
2. **Not done or not checked:** the three gaps that could hurt people most,
   one sentence each with what could go wrong. Then one line naming all the
   others: "Also not done: security scan, error alerts, daily backups." Keep
   this part even when you recommend waiting, because a "go live now" option
   asks the owner to accept these risks. Nothing missing: say so.
3. **The way back:** one sentence, with how long it takes.
4. **First users** (if anyone besides the owner will use it): who hears about
   it first, where, and the message to send them, in 2–4 sentences. Nobody
   lined up yet: say so, and suggest where to start.
5. **Your call:** two options, 1–2 sentences each.
6. **PM lesson:** one sentence.

If you changed something after the owner tried it, say what, and have them
try that part again. Nothing goes live without a yes to this message: an
earlier "put it live" was for what they knew then.

## Straight after

Open the live product and walk the main journey once (HTTPS, no console
errors, security headers present via response header check, `robots.txt` /
`sitemap.xml` if public, primary form/login/payment flow). Say what you saw.
If something is broken for real users: tell the owner plainly, get a yes to go
back, then find the cause.

## First week & 30-day review

- **North Star number** that shows it is working (for example bookings per
  week), and where to see it.
- **Counter-metric (guardrail)** that catches hidden harm (for example
  signups up, did refund requests, errors or churn rise too?).
- **Errors reach a person**, plus a simple "is it up?" check.
- **Costs:** a monthly limit or alert on hosting and AI services.
- **First-week plan:** what you look at each day, and what would trigger a
  rollback.
- **Day-30 check-in:** review the North Star + counter-metric + open
  `[Assumption]` items in `PROJECT_STATE.md` and decide: **Ship more / Iterate
  / Kill**.

Move leftover ideas to the v2 Backlog, update `PROJECT_STATE.md` (status,
decision log, glossary, 2-line handoff), and suggest a fresh chat for the next
milestone.
