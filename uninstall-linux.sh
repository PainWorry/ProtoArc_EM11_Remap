#!/usr/bin/env bash
set -e

BIN_DIR="$HOME/.local/bin"
AUTOSTART_DIR="$HOME/.config/autostart"

echo "=== ProtoArc EM11 NL Linux Remap Uninstaller ==="

# Stop daemon if running
if [ -f "$BIN_DIR/protoarc-remap" ]; then
    "$BIN_DIR/protoarc-remap" --stop || true
    rm -f "$BIN_DIR/protoarc-remap"
    echo "[-] Removed $BIN_DIR/protoarc-remap"
fi

if [ -f "$AUTOSTART_DIR/protoarc-remap.desktop" ]; then
    rm -f "$AUTOSTART_DIR/protoarc-remap.desktop"
    echo "[-] Removed $AUTOSTART_DIR/protoarc-remap.desktop"
fi

rm -f /tmp/protoarc-remap.pid

echo "[✓] Uninstallation complete."
