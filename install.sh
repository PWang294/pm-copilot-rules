# PM Copilot rules: installs one pinned, tested version into ~/.claude for every new chat.
# To update: change only the V= line to the new version code, then approve.
V=VERSION
mkdir -p "$HOME/.claude"
curl -fsSL --retry 3 "https://codeload.github.com/PWang294/pm-copilot-rules/tar.gz/$V" \
  | tar xz -C "$HOME/.claude" --strip-components=2 "pm-copilot-rules-$V/claude" \
  && echo "PM Copilot rules $V installed" \
  || echo "WARNING: PM Copilot rules not installed (GitHub unreachable). Start a new chat to retry."
true
