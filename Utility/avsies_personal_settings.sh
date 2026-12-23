#!/bin/bash
sudo apt install -y fish zoxide
echo "exec fish" >> ~/.bashrc

echo "set -g fish_greeting" > ~/.config/fish/config.fish
echo "zoxide init fish --cmd cd | source" >> ~/.config/fish/config.fish
#custom commands
echo 'alias meow_turn_off_oled = "python ~/MeowPiFour/Utility/turn_off_oled.py"' >> ~/.config/fish/config.fish
echo 'alias meow_update = "bash ~/MeowPiFour/Utility/UPDATE.sh"' >> ~/.config/fish/config.fish
source ~/.config/fish/config.fish
exec fish