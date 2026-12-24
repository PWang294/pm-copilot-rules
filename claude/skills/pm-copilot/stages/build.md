# Step 2: Build one thin slice

1. **Screens first, if people will see any.** Open `web-design-copilot`: it shows directions, saves the choice in DESIGN.md and makes a clickable prototype. Record the owner's feedback in SPEC.md. Moving a button in a drawing takes minutes; moving it after payments are wired in means testing payments again.
2. **One feature from start to finish** (screen, logic, stored data), the riskiest first. Settle only the data and connections this slice needs.
3. **One task at a time**, in SPEC.md order. For each: write the check for its acceptance criteria, build until it passes, run the project's other checks, tick it off.
4. **Save after each task** on a side branch, if the approved plan said so. Never straight to the main version.

Edit what exists; don't regenerate it. Change only what the task needs. Before a big rework, make a recovery branch and say so. New screens use DESIGN.md; if it doesn't cover something, add the new rule there, don't improvise in one screen.

By tier: Explore, the fastest working demo with local checkpoints once the owner has said yes to saving that way. Build, side branches and a suggestion to run automatic tests on GitHub. Production, a protected main version, pull requests with automatic checks, dependency and secret scans.
