#!/usr/bin/env bash
# Convert AdGuard filters to hosts format and merge with existing
set -euo pipefail

FILTER_DIR="${ADGUARD_FILTER_DIR:-/Users/macbook/adguard_filters}"
TMP_AG="$(mktemp)"
TMP_MERGED="$(mktemp)"
trap 'rm -f "$TMP_AG" "$TMP_MERGED"' EXIT

if [ ! -d "$FILTER_DIR" ]; then
    echo "[!] Filter dir not found: $FILTER_DIR" >&2
    exit 1
fi

echo "[*] Extracting domains from AdGuard filters..."
cat "$FILTER_DIR"/adguard_*.txt 2>/dev/null | \
    grep -E '^\|\|[^|]+\^' | \
    sed -E 's/^\|\|([^|]+)\^.*/0.0.0.0 \1/' | \
    sort -u > "$TMP_AG"

AG_COUNT=$(wc -l < "$TMP_AG")
echo "[+] AdGuard domains extracted: $AG_COUNT"

echo "[*] Backing up /etc/hosts..."
sudo cp /etc/hosts "/etc/hosts.backup.$(date +%Y%m%d_%H%M%S)"

echo "[*] Merging..."
cat /etc/hosts "$TMP_AG" | sort -u > "$TMP_MERGED"
sudo cp "$TMP_MERGED" /etc/hosts
sudo dscacheutil -flushcache
sudo killall -HUP mDNSResponder || true

TOTAL=$(grep -cE '^0\.0\.0\.0|^127\.0\.0\.1' /etc/hosts || true)
echo "[+] Total domains blocked: $TOTAL ($(date))"
