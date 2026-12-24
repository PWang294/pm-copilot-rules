# Step 6: Ship, then watch

## Before asking (Approval 3)
- Every acceptance criterion in scope has a pass in the Test results table.
- README says how to run it, put it live, and go back. `.env.example` lists every setting, with no real values.
- **Way back:** say how to return to the last version and how long it takes. Try it on the test copy when data or a public product is involved.
- **Data:** a backup exists and has been restored once. Database changes can be undone, or the plan says what happens if not.
- Production: everything in `references/security-production.md`.

Go through the list above and `references/security-production.md`, and write everything missing into PROJECT_STATE.md under known issues.

Then ask, in one message of about 300 words with these parts, in this order:
1. **✅ Result:** ready or not, and the main reason, in 2-3 sentences.
2. **Not done or not checked:** the three gaps that could hurt people most, one sentence each with what could go wrong. Then one line naming all the others: "Also not done: security scan, error alerts, daily backups." Keep this part even when you recommend waiting, because a "go live now" option asks the owner to accept these risks. Nothing missing: say so.
3. **The way back:** one sentence, with how long it takes.
4. **❓ Your call:** two options, 1-2 sentences each.
5. **📚 PM lesson:** one sentence.

If you changed something after the owner tried it, say what, and have them try that part again. Nothing goes live without a yes to this message: an earlier "put it live" was for what they knew then.

## Straight after
Open the live product and walk the main journey once. Say what you saw. If something is broken for real users: tell the owner plainly, get a yes to go back, then find the cause.

## First week
- **One number** that shows it's working (for example bookings per week), and where to see it.
- **Errors reach a person**, plus a simple "is it up?" check.
- **Costs:** a monthly limit or alert on hosting and AI services.
- What you'll look at each day, and what would make you go back.

Move leftover ideas to the v2 Backlog, update PROJECT_STATE.md, and suggest a fresh chat for the next milestone.
