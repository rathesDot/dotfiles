#!/bin/sh

echo "Setting up your Mac..."

# hide "last login" line when starting a new terminal session
touch $HOME/.hushlogin

# Check for Oh My Zsh and install if we don't have it
# (omz is a shell function, so `which omz` can't detect it from this script)
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  /bin/sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/HEAD/tools/install.sh)"
fi

# Check for Homebrew and install if we don't have it
if test ! $(which brew); then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> $HOME/.zprofile
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Symlink .zshrc from the .dotfiles. An existing .zshrc that is not already
# our symlink is moved to a timestamped backup first, so nothing is lost.
if [ -e "$HOME/.zshrc" ] && [ ! -L "$HOME/.zshrc" ]; then
  mv "$HOME/.zshrc" "$HOME/.zshrc.bak.$(date +%Y%m%d%H%M%S)"
fi
ln -sfn "$HOME/.dotfiles/.zshrc" "$HOME/.zshrc"

# Update Homebrew recipes
brew update

# Install all our dependencies with bundle (See Brewfile)
brew bundle

# Make ZSH the default shell environment
# chsh only accepts shells listed in /etc/shells, so add the Homebrew zsh first
ZSH_PATH="$(which zsh)"
grep -qx "$ZSH_PATH" /etc/shells || echo "$ZSH_PATH" | sudo tee -a /etc/shells > /dev/null
chsh -s "$ZSH_PATH"

# Symlink the global gitignore and point git at it, so the patterns apply everywhere
ln -sfn "$HOME/.dotfiles/.gitignore" "$HOME/.gitignore"
git config --global core.excludesFile "$HOME/.gitignore"

# Link shared agent instructions and skills into Claude Code's config.
# A real file or directory already in the way is moved to a timestamped backup first.
link_file() {
  mkdir -p "$(dirname "$2")"
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    mv "$2" "$2.bak.$(date +%Y%m%d%H%M%S)"
  fi
  ln -sfn "$1" "$2"
}
link_file "$HOME/.dotfiles/agents/AGENTS.md" "$HOME/.claude/CLAUDE.md"
link_file "$HOME/.dotfiles/agents/skills/commit" "$HOME/.claude/skills/commit"

# Create a Developer and Herd directories
mkdir -p "$HOME/Developer"
mkdir -p "$HOME/Herd"

# Symlink the Mackup config file to the home directory
ln -s ./.dotfiles/mackup.cfg $HOME/.mackup.cfg

# Install vs code extensions
cat vscode-extensions.txt | while read i; do
   cursor --install-extension $i --force
done

# Set macOS preferences
# We will run this last because this will reload the shell
source .macos
