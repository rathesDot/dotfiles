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

# Symlink dotfiles and agent config into place (see scripts/link.sh)
sh "$HOME/.dotfiles/scripts/link.sh"

# Update Homebrew recipes
brew update

# Install all our dependencies with bundle (See Brewfile)
brew bundle

# Make ZSH the default shell environment
# chsh only accepts shells listed in /etc/shells, so add the Homebrew zsh first
ZSH_PATH="$(which zsh)"
grep -qx "$ZSH_PATH" /etc/shells || echo "$ZSH_PATH" | sudo tee -a /etc/shells > /dev/null
chsh -s "$ZSH_PATH"

# Create a Developer and Herd directories
mkdir -p "$HOME/Developer"
mkdir -p "$HOME/Herd"

# Set macOS preferences
# We will run this last because this will reload the shell
source .macos
