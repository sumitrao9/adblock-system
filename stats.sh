#!/usr/bin/env bash
set -euo pipefail
echo "Domains blocked: $(grep -cE '^0\.0\.0\.0|^127\.0\.0\.1' /etc/hosts || echo 0)"
echo "Hosts file size: $(wc -l < /etc/hosts) lines"
echo "Backups: $(ls /etc/hosts.backup.* 2>/dev/null | wc -l)"
