# pm-copilot-rules

Release copy of the PM Copilot rules (the master copy is in a separate private project).
`claude/` mirrors `~/.claude/`: `CLAUDE.md` (always-on rules) and `skills/` (`pm-copilot`, `web-design-copilot`, `explain-permissions`).
Contains instructions only: no keys, names or customer data.

Cloud environments install one pinned, tested version with a short setup script (see `install.sh`).
To roll out a new version: publish it here, then change only the version line in each environment's setup script.
