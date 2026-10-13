#!/usr/bin/env bash
set -e

BIN_DIR="$HOME/.local/bin"
AUTOSTART_DIR="$HOME/.config/autostart"
SYSTEMD_USER_DIR="$HOME/.config/systemd/user"

echo "=== ProtoArc EM11 NL Linux Remap Uninstaller ==="

# Stop and disable systemd service
if command -v systemctl &>/dev/null && [ -f "$SYSTEMD_USER_DIR/protoarc-remap.service" ]; then
    systemctl --user disable --now protoarc-remap.service 2>/dev/null || true
    rm -f "$SYSTEMD_USER_DIR/protoarc-remap.service"
    systemctl --user daemon-reload 2>/dev/null || true
    echo "[-] Removed systemd user service."
fi

# Stop daemon if running standalone
if [ -f "$BIN_DIR/protoarc-remap" ]; then
    "$BIN_DIR/protoarc-remap" --stop 2>/dev/null || true
    rm -f "$BIN_DIR/protoarc-remap"
    echo "[-] Removed $BIN_DIR/protoarc-remap"
fi

# Remove autostart desktop entry
if [ -f "$AUTOSTART_DIR/protoarc-remap.desktop" ]; then
    rm -f "$AUTOSTART_DIR/protoarc-remap.desktop"
    echo "[-] Removed $AUTOSTART_DIR/protoarc-remap.desktop"
fi

rm -f /tmp/protoarc-remap.pid

echo "[✓] Uninstallation complete."
