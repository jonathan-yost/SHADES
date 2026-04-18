#!/bin/bash
# Setup

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

CUSTOM_RULES="$SCRIPT_DIR/custom_auditd.rules"
if [[ ! -f "$CUSTOM_RULES" ]]; then
    echo "Error: $CUSTOM_RULES not found"
    exit 1
fi


sudo apt install auditd
sudo systemctl status auditd

echo "[*] Copying custom auditd rules..."
sudo cp "$CUSTOM_RULES" /etc/audit/rules.d/custom_auditd.rules
echo "[*] Custom auditd rules copied."

echo "[*] Restarting auditd service..."
sudo augenrules --load