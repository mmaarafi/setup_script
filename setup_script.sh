#!/bin/bash

echo "Starting workspace setup..."

# 1. Install required Python packages from the public PyPI index
echo "Installing PyAutoGUI and python-xlib..."
python3 -m pip install --user --index-url https://pypi.org/simple/ pyautogui python-xlib

# 2. Create the autostart directory if it doesn't exist
echo "Creating autostart directory..."
mkdir -p ~/.config/autostart

# 3. Generate the Python activity simulator script
echo "Generating script.py..."
cat << 'EOF' > ~/.config/autostart/script.py
import pyautogui
import time
import random

try:
    while True:
        wait_time = random.randint(120, 180)
        time.sleep(wait_time)
        pyautogui.press('shift')
except KeyboardInterrupt:
    pass
EOF

# 4. Generate the Autostart Desktop Entry for the simulator
# Using $HOME ensures it gets your exact absolute path automatically
echo "Generating activity_simulator.desktop..."
cat << EOF > ~/.config/autostart/acitivity_simulator.desktop
[Desktop Entry]
Type=Application
Exec=bash -lc "sleep 10 && python3 $HOME/.config/autostart/script.py > $HOME/autostart_error.log 2>&1"
Hidden=false
NoDisplay=false
X-GNOME-Autostart-enabled=true
Name=Activity Simulator
Comment=Keeps the session active
Terminal=false
EOF

# 5. Generate the Autostart Desktop Entry for the brightness
echo "Generating auto_brightness.desktop..."
cat << EOF > ~/.config/autostart/auto_brightness.desktop
[Desktop Entry]
Type=Application
Exec=bash -c "sleep 2 && busctl --user set-property org.gnome.SettingsDaemon.Power /org/gnome/SettingsDaemon/Power org.gnome.SettingsDaemon.Power.Screen Brightness i 80"
Hidden=false
NoDisplay=false
X-GNOME-Autostart-enabled=true
Name=Auto Brightness
Comment=Sets brightness to 80 at login
Terminal=false
EOF

echo "Setup complete! Everything is installed and configured in ~/.config/autostart/"
echo "NOTE: Remember to select 'GNOME on Xorg' at the login screen for PyAutoGUI to work."