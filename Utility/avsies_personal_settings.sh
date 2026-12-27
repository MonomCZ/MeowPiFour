#!/bin/bash
#this just sets fish and zoxide as the default
sudo apt install -y fish zoxide
echo "exec fish" >> ~/.bashrc

echo "set -g fish_greeting" > ~/.config/fish/config.fish
echo "zoxide init fish --cmd cd | source" >> ~/.config/fish/config.fish
#custom commands
echo 'alias meow-turn_off_oled="python ~/MeowPiFour/Utility/turn_off_oled.py"' >> ~/.config/fish/config.fish
echo 'alias meow-update="bash ~/MeowPiFour/Utility/UPDATE.sh"' >> ~/.config/fish/config.fish
echo 'alias meow-run="PYTHONPATH=~/MeowPiFour python ~/MeowPiFour/Main/main.py"' >> ~/.config/fish/config.fish
echo 'function meow-help
    printf "%s\n" "meow-turn_off_oled: clears the display obv" "meow-update: pulls from git (you HAVE to be somewhere under the MeowPiFour dir)" "meow-run: runs main.py with the right pythonpath"
end' >> ~/.config/fish/config.fish
source ~/.config/fish/config.fish
exec fish