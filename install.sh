# PM Copilot rules: installs one pinned, tested version into ~/.claude for every new chat.
# To update: change only the V= line to the new version code, then approve.
# Works for v7.0 and later. Older versions use the older script (different folder layout).
V=VERSION
mkdir -p "$HOME/.claude/skills"
T=$(mktemp -d)
curl -fsSL --retry 3 "https://codeload.github.com/PWang294/pm-copilot-rules/tar.gz/$V" \
  | tar xz -C "$T" --strip-components=1 \
  && cp "$T/CLAUDE.md" "$T/AGENTS.md" "$HOME/.claude/" \
  && cp -R "$T/skills/." "$HOME/.claude/skills/" \
  && echo "PM Copilot rules $V installed" \
  || echo "WARNING: PM Copilot rules not installed (GitHub unreachable or wrong version). Start a new chat to retry."
rm -rf "$T"
true
