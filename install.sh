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

echo "config ready"
