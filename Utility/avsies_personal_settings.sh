#!/bin/bash
sudo apt install -y fish zoxide
echo "exec fish" > ~/.bashrc
echo "set -g fish_greeting" >> ~/.config/fish/config.fish
echo "zoxide init fish --cmd cd | source" >> ~/.config/fish/config.fish
source ~/.config/fish/config.fish
exec fish