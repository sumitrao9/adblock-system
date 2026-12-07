#!/usr/bin/env bash
# Auto-update hosts file with StevenBlack blocklist
set -euo pipefail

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
sudo cp /etc/hosts "/etc/hosts.backup.$(date +%Y%m%d_%H%M%S)"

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
sudo cp "$TMP_NEW" /etc/hosts
sudo cat "$TMP_EXTRA" >> /etc/hosts
sudo dscacheutil -flushcache
sudo killall -HUP mDNSResponder || true

COUNT=$(grep -cE '^0\.0\.0\.0|^127\.0\.0\.1' /etc/hosts || true)
echo "[+] Updated: $COUNT domains blocked ($(date))"
