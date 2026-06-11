#!/bin/bash
set -e

echo "updating system packages library"
sudo apt-get update -qq
sudo apt-get install -y \
  neovim \
  git \
  gcc \
  gdb \
  make \
  curl \
  ripgrep \
  nodejs \
  npm \
  clangd \
  python3 \

echo "linking configuration"
mkdir -p ~/.config
ln -sf ~/dotfiles/nvim ~/.config/nvim

echo "installing plugins"
nvim --headless "+Lazy install" + qa 2>/dev/null

echo "config ready"
