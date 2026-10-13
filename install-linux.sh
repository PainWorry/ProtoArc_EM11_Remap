#!/usr/bin/env bash
set -e

# ProtoArc EM11 NL Linux Installer
# Configures mouse action buttons: Front -> Copy (Ctrl+C), Back -> Paste (Ctrl+V)

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
AUTOSTART_DIR="$HOME/.config/autostart"
SYSTEMD_USER_DIR="$HOME/.config/systemd/user"

echo "=== ProtoArc EM11 NL Linux Remap Installer ==="

# Check Python 3
if ! command -v python3 &>/dev/null; then
    echo "[-] Python 3 is required. Please install python3."
    exit 1
fi

# Check python3-xlib
if ! python3 -c "import Xlib" &>/dev/null; then
    echo "[*] Installing required dependency: python3-xlib..."
    if command -v apt-get &>/dev/null; then
        sudo apt-get update && sudo apt-get install -y python3-xlib
    else
        python3 -m pip install --user python-xlib
    fi
fi

# 1. Install executable
mkdir -p "$BIN_DIR"
cp "$REPO_DIR/protoarc-remap" "$BIN_DIR/protoarc-remap"
chmod +x "$BIN_DIR/protoarc-remap"
echo "[+] Installed executable to $BIN_DIR/protoarc-remap"

# 2. Install desktop autostart entry (Cinnamon / GNOME)
mkdir -p "$AUTOSTART_DIR"
cp "$REPO_DIR/protoarc-remap.desktop" "$AUTOSTART_DIR/protoarc-remap.desktop"
echo "[+] Installed autostart entry to $AUTOSTART_DIR/protoarc-remap.desktop"

# 3. Install & enable systemd user service (Bulletproof startup & auto-restart)
mkdir -p "$SYSTEMD_USER_DIR"
cp "$REPO_DIR/protoarc-remap.service" "$SYSTEMD_USER_DIR/protoarc-remap.service"
echo "[+] Installed systemd user service to $SYSTEMD_USER_DIR/protoarc-remap.service"

if command -v systemctl &>/dev/null; then
    systemctl --user daemon-reload
    systemctl --user enable --now protoarc-remap.service
    echo "[+] Systemd user service enabled and started."
fi

echo "[✓] Installation complete! The background daemon is active and set to run on startup."
echo "    Front Side Button (9) -> Copy  (Ctrl + C / Ctrl + Shift + C in terminals)"
echo "    Back Side Button  (8) -> Paste (Ctrl + V / Ctrl + Shift + V in terminals)"
