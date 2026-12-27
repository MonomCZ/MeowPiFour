#!/bin/bash

sudo apt update
sudo apt upgrade -y
sudo apt install -y python3 python3-pip python3-venv python3-pil i2c-tools python3-flask dnsmasq iptables python3-pil python3-flask
#fonts i put it seperate cause i can idc
sudo apt install -y fonts-firacode fonts-jetbrains-mono fonts-hack fonts-terminus ttf-mscorefonts-installer

cd ~/MeowPiFour

#sets up the python path for the project (i think so atleast)
#echo 'PYTHONPATH=/home/avsie/MeowPi-3' | sudo tee -a /etc/environment
source /etc/environment
#installs pip packages
pip3 install --break-system-packages adafruit-blinka adafruit-circuitpython-ssd1306

sudo raspi-config nonint do_i2c 0

#fix kitty terminal when ssh-ing
echo export TERM=xterm-256color > ~/.bashrc
#custom command
echo 'alias meow-turn_off_oled="python ~/MeowPiFour/Utility/turn_off_oled.py"' >> ~/.bashrc
echo 'alias meow-update="bash ~/MeowPiFour/Utility/UPDATE.sh"' >> ~/.bashrc
echo 'alias meow-run="PYTHONPATH=~/MeowPiFour python ~/MeowPiFour/Main/main.py"' >> ~/.bashrc
echo "meow-help() { printf '%s\\n' 'meow-turn_off_oled: clears the display obv' 'meow-update: pulls from git (you HAVE to be somewhere under the MeowPiFour dir)' 'meow-run: runs main.py with the right pythonpath'; }" >> ~/.bashrc
cat << 'EOF'
                           ╱|、
                          (˚ˎ 。7
                          |、˜〵        
                          じしˍ,)ノ
EOF
echo "Setup complete :3"
#source
source ~/.bashrc
echo 'RUN meow-help TO SEE CUSTOM COMMANDS'
echo 'RUN meow-help TO SEE CUSTOM COMMANDS'
echo 'RUN meow-help TO SEE CUSTOM COMMANDS'
