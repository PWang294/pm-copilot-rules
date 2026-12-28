# pm-copilot-rules

Release copy of PM Copilot v7.2.1. Contains instructions and one offline design search tool (Python). No keys, names or customer data.

- `AGENTS.md` and `CLAUDE.md`: the always-on rules (identical).
- `skills/`: `pm-copilot`, `web-design-copilot`, `explain-permissions`.

Cloud environments install one pinned, tested version with a short setup script (see `install.sh`).

To roll out: publish here, then update each environment's setup script.
Moving from v6 to v7 needs the whole new `install.sh`, not just a new version line, because the folders moved.
Later versions only need the version line changed.

On a computer that already has an older version, move old skill folders (such as `pm-copilot` or `proactive-pm`) out of `~/.claude/skills/` first. Installing never removes old files.

## Borrowed material

Licence texts sit inside each skill folder.

- Agent Skills by Addy Osmani (MIT): debugging, the bar for done, data changes.
- frontend-design by Anthropic (Apache 2.0): adapted design guidance.
- UI/UX Pro Max by Next Level Builder (MIT): interface rules and `ui-library/`.
