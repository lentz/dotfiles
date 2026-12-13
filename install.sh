#!/bin/bash -eu

export XDG_CONFIG_HOME="$HOME/.config"

mkdir -p $XDG_CONFIG_HOME
ln -nsf ~/.dotfiles/config/tmux "$XDG_CONFIG_HOME/tmux"
ln -nsf ~/.dotfiles/config/nvim "$XDG_CONFIG_HOME/nvim"
ln -nsf ~/.dotfiles/config/ghostty "$XDG_CONFIG_HOME/ghostty"
ln -nsf ~/.dotfiles/config/git "$XDG_CONFIG_HOME/git"
ln -nsf ~/.dotfiles/config/homebrew "$XDG_CONFIG_HOME/homebrew"

ln -sf ~/.dotfiles/zshrc ~/.zshrc
ln -sf ~/.dotfiles/aliases.sh ~/.aliases.sh
ln -sf ~/.dotfiles/git-prompt.sh ~/.git-prompt.sh

mkdir -p ~/.copilot
ln -sf ~/.dotfiles/AGENTS.md ~/.copilot/copilot-instructions.md

brew bundle --global

echo "Setup FZF shell integration"
/opt/homebrew/opt/fzf/install --no-bash --no-fish --no-update-rc

echo "Installing Language Servers"
/opt/homebrew/bin/npm install --global \
  @microsoft/compose-language-service \
  dockerfile-language-server-nodejs \
  vscode-langservers-extracted \
  typescript \
  @angular/language-server

echo "Complete!"
