#!/bin/env bash

if [[ "$EUID" -ne 0 ]] && ! id -nG "$(id -un)" | grep -qw sudo; then
    echo "You must be a member of the sudo group."
    echo "A root user can run:"
    echo "    usermod -aG sudo $(id -un)"
    echo "Then log out and back in, and rerun this installer."
    exit 1
fi

# Check Python 3
if command -v python3 >/dev/null 2>&1; then
    echo "OK: python3 is installed"
else
    echo "MISSING: python3"
    sudo apt install python3 python3-pip python3-venv
fi

# Check Tkinter for Python 3
if command -v python3 >/dev/null 2>&1 &&
   python3 -c "import tkinter" >/dev/null 2>&1; then
    echo "OK: tkinter is installed"
else
    echo "MISSING: tkinter"
    sudo apt install python3-tk -y
    sudo apt-get install python3-pil.imagetk -y
fi

# Check pip or pip3
if command -v pip3 >/dev/null 2>&1; then
    echo "OK: pip3 is installed"
else
    echo "MISSING: pip3"
    sudo apt install python3-pip -y
fi

echo "---------------------------------------"

cat << 'EOF'
-----------------------------
 Needed software for DeskChat
-----------------------------

Debian Linux
sudo apt install python3-pip python3-tk
sudo apt install -y libffi-dev
sudo apt install -y libjpeg-dev zlib1g-dev
sudo apt install -y build-essential python3-dev
sudo apt install -y python3-pil.imagetk

Arch
sudo pacman -S tk
sudo pacman -S pip

pip3 install -r requirements.txt

HIT CTRL-C TO QUIT OR ENTER TO CONTINUE

EOF
read -n 1

echo __________________________________
echo Begin installing needed packages
echo ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

# sudo apt install python3-pip python3-tk
# sudo apt install -y libffi-dev
# sudo apt install -y libjpeg-dev zlib1g-dev
# sudo apt install -y build-essential python3-dev
# sudo apt install -y python3-pil.imagetk

pip3 install -r requirements.txt --break-system-packages

sleep 2

python3 lsetup.py

cat << 'EOF'
__________________________________
You will need to set up environmant
keys to use the various AI API
modules. You can do that at the
AI company\'s website.

To use Ollama\'s local models download
the llama app from their website
__________________________________
use python3 swab.py
to start
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

EOF
