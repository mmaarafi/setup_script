# Auto-Session Configurator

This script automates the setup of a custom Fedora workspace environment. It installs required Python dependencies locally and creates background tasks that automatically run every time you log in.

## ✨ Features
1. **Activity Simulator (Anti-Idle):** Runs silently in the background and virtually taps the `Shift` key every 2 to 3 minutes. This keeps your computer awake and prevents the screen from locking while watching videos, without interrupting your workflow.
2. **Auto-Brightness:** Automatically sets the screen brightness to 80% shortly after you log in.
3. **No Root Required:** Installs Python packages to your local user directory (`~/.local/`) and bypasses restricted local network repositories by downloading directly from PyPI.


## 🚀 How to Install and Run
1. Save `setup_workspace.sh` to your computer.
2. Open a terminal in the same folder as the script.
3. Make the script executable:
   ```bash
   chmod +x setup_script.sh
   setup_script.sh