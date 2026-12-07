#!/usr/bin/env bash
# Auto-update hosts file with StevenBlack blocklist
# Usage: ./update_hosts.sh [--dry-run]
set -euo pipefail
DRY_RUN=0
if [ "${1:-}" = "--dry-run" ]; then DRY_RUN=1; fi

SRC_URL="https://raw.githubusercontent.com/StevenBlack/hosts/master/alternates/fakenews-gambling-porn-social/hosts"
TMP_NEW="$(mktemp)"
TMP_EXTRA="$(mktemp)"
trap 'rm -f "$TMP_NEW" "$TMP_EXTRA"' EXIT

echo "[*] Downloading StevenBlack hosts..."
if ! curl -fsSL "$SRC_URL" -o "$TMP_NEW"; then
    echo "[!] Download failed" >&2
    exit 1
fi
if [ ! -s "$TMP_NEW" ]; then
    echo "[!] Downloaded file is empty" >&2
    exit 1
fi

echo "[*] Backing up /etc/hosts..."
if [ "$DRY_RUN" -eq 0 ]; then sudo cp /etc/hosts "/etc/hosts.backup.$(date +%Y%m%d_%H%M%S)"; fi

cat > "$TMP_EXTRA" <<'EXTRAS'
# Additional ad/tracking domains
0.0.0.0 connect.facebook.net
0.0.0.0 ads.facebook.com
0.0.0.0 graph.facebook.com
0.0.0.0 googlesyndication.com
0.0.0.0 doubleclick.net
0.0.0.0 googletagmanager.com
0.0.0.0 googletagservices.com
0.0.0.0 googleadservices.com
0.0.0.0 pagead2.googlesyndication.com
0.0.0.0 tpc.googlesyndication.com
0.0.0.0 ad.doubleclick.net
0.0.0.0 stats.g.doubleclick.net
0.0.0.0 adclick.g.doubleclick.net
0.0.0.0 googleads.g.doubleclick.net
0.0.0.0 ads.youtube.com
EXTRAS

echo "[*] Applying new hosts file..."
if [ "$DRY_RUN" -eq 1 ]; then echo "[dry-run] downloaded OK, would apply"; exit 0; fi
sudo cp "$TMP_NEW" /etc/hosts
sudo cat "$TMP_EXTRA" >> /etc/hosts
sudo dscacheutil -flushcache
sudo killall -HUP mDNSResponder || true

COUNT=$(grep -cE '^0\.0\.0\.0|^127\.0\.0\.1' /etc/hosts || true)
echo "[+] Updated: $COUNT domains blocked ($(date))"
