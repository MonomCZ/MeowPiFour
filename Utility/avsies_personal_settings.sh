#!/bin/bash
sudo apt install -y fish zoxide
echo "exec fish" > ~/.bashrc
exec fish
echo "set -g fish_greeting" > ~/.config/fish/config.fish
echo "zoxide init fish --cmd cd | source" > ~/.config/fish/config.fish
source ~/.config/fish/config.fish
touch ~/MeowPiFour/Utility/test.txt
echo "test" > ./test.txt