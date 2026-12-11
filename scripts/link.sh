#!/bin/sh
# Symlinks dotfiles into place. Safe to re-run.
# A real file or directory already in the way is moved to a timestamped backup first.

DOTFILES="$HOME/.dotfiles"

link_file() {
  mkdir -p "$(dirname "$2")"
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    mv "$2" "$2.bak.$(date +%Y%m%d%H%M%S)"
  fi
  ln -sfn "$1" "$2"
}

# Shell, git and backup config
link_file "$DOTFILES/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES/.gitignore" "$HOME/.gitignore"
git config --global core.excludesFile "$HOME/.gitignore"
link_file "$DOTFILES/mackup.cfg" "$HOME/.mackup.cfg"

# Shared agent instructions: Claude Code, Codex and OpenCode each read their own AGENTS.md path
link_file "$DOTFILES/agents/AGENTS.md" "$HOME/.claude/CLAUDE.md"
link_file "$DOTFILES/agents/AGENTS.md" "$HOME/.codex/AGENTS.md"
link_file "$DOTFILES/agents/AGENTS.md" "$HOME/.config/opencode/AGENTS.md"

# Claude Code skills and status line
link_file "$DOTFILES/agents/skills/commit" "$HOME/.claude/skills/commit"
link_file "$DOTFILES/agents/claude/statusline.sh" "$HOME/.claude/statusline.sh"

# Claude Code rewrites settings.json itself, so the template is only used when there is no settings file yet
if [ ! -e "$HOME/.claude/settings.json" ]; then
  mkdir -p "$HOME/.claude"
  cp "$DOTFILES/agents/claude/settings.template.json" "$HOME/.claude/settings.json"
fi
