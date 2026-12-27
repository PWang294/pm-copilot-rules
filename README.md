# pm-copilot-rules

Release copy of PM Copilot v7.0. Contains instructions only: no keys, names or customer data.

- `AGENTS.md` and `CLAUDE.md`: the always-on rules (identical).
- `skills/`: `pm-copilot`, `web-design-copilot`, `explain-permissions`.

Cloud environments install one pinned, tested version with a short setup script (see `install.sh`).

To roll out: publish here, then update each environment's setup script.
Moving from v6 to v7 needs the whole new `install.sh`, not just a new version line, because the folders moved.
Later versions only need the version line changed.

On a computer that already has an older version, move old skill folders (such as `pm-copilot` or `proactive-pm`) out of `~/.claude/skills/` first. Installing never removes old files.
