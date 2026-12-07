#!/usr/bin/env bash
set -euo pipefail
LATEST=$(ls -t /etc/hosts.backup.* 2>/dev/null | head -1)
if [ -z "$LATEST" ]; then
    echo "[!] No backup found" >&2
    exit 1
fi
echo "[*] Restoring from $LATEST"
sudo cp "$LATEST" /etc/hosts
sudo dscacheutil -flushcache
sudo killall -HUP mDNSResponder || true
echo "[+] Restored"
