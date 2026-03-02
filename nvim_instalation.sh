#!/bin/sh

sudo apt remove -y neovim
sudo snap remove nvim 2>/dev/null

mkdir -p ~/apps/nvim
cd ~/apps/nvim

curl -LO https://github.com/neovim/neovim/releases/download/stable/nvim-linux-x86_64.appimage
chmod +x nvim-linux-x86_64.appimage

sudo ln -sf $HOME/apps/nvim/nvim-linux-x86_64.appimage /usr/local/bin/nvim
hash -r

nvim --version
