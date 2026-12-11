#!/bin/sh
# Checks that this Mac matches the dotfiles repo. Read-only: changes nothing.

DOTFILES="$HOME/.dotfiles"
fail=0

ok() { printf '  ok    %s\n' "$1"; }
bad() { printf '  FAIL  %s\n' "$1"; fail=1; }

check_link() {
  if [ "$(readlink "$2" 2>/dev/null)" = "$1" ]; then
    ok "$2"
  else
    bad "$2 should link to $1"
  fi
}

echo "Symlinks"
check_link "$DOTFILES/.zshrc" "$HOME/.zshrc"
check_link "$DOTFILES/.gitignore" "$HOME/.gitignore"
check_link "$DOTFILES/mackup.cfg" "$HOME/.mackup.cfg"
check_link "$DOTFILES/agents/AGENTS.md" "$HOME/.claude/CLAUDE.md"
check_link "$DOTFILES/agents/AGENTS.md" "$HOME/.codex/AGENTS.md"
check_link "$DOTFILES/agents/AGENTS.md" "$HOME/.config/opencode/AGENTS.md"
check_link "$DOTFILES/agents/skills/commit" "$HOME/.claude/skills/commit"
check_link "$DOTFILES/agents/claude/statusline.sh" "$HOME/.claude/statusline.sh"

echo "Tools"
if brew bundle check --file="$DOTFILES/Brewfile" >/dev/null 2>&1; then
  ok "Brewfile dependencies installed"
else
  bad "Brewfile has missing items (run: brew bundle --file=$DOTFILES/Brewfile)"
fi
if gh auth status >/dev/null 2>&1; then
  ok "gh is logged in"
else
  bad "gh is not logged in (run: gh auth login)"
fi

echo "Repo"
if git -C "$DOTFILES" diff --quiet && git -C "$DOTFILES" diff --cached --quiet; then
  ok "no uncommitted changes in $DOTFILES"
else
  bad "uncommitted changes in $DOTFILES"
fi
secrets=$(git -C "$DOTFILES" ls-files | grep -E '(^|/)(\.env(\..*)?|.*\.pem|\.npmrc|\.aws/|\.railway/|\.mcp-auth/|\.claude\.json|history\.jsonl|settings\.local\.json)$' | grep -v '^\.env\.example$')
if [ -z "$secrets" ]; then
  ok "no secret-like files tracked"
else
  bad "secret-like files tracked:"
  printf '%s\n' "$secrets" | sed 's/^/        /'
fi

exit "$fail"
