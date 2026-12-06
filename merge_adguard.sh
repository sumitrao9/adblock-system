#!/bin/bash
# Convert AdGuard filters to hosts format and merge

cd /Users/macbook/adguard_filters

# Extract domains from AdGuard filter format (||domain^ -> 0.0.0.0 domain)
cat adguard_dns.txt adguard_base.txt adguard_tracking.txt adguard_social.txt adguard_annoyance.txt adguard_mobile.txt 2>/dev/null | \
grep -E '^\|\|[^|]+\^' | \
sed -E 's/^\|\|([^|]+)\^.*/0.0.0.0 \1/' | \
sort -u > /tmp/adguard_hosts.txt

echo "AdGuard domains extracted: $(wc -l < /tmp/adguard_hosts.txt)"

# Merge with existing hosts (keep original + add new)
cat /etc/hosts /tmp/adguard_hosts.txt | sort -u > /tmp/merged_hosts.txt

# Apply
echo "9901" | sudo -S cp /etc/hosts /etc/hosts.backup.$(date +%Y%m%d)
echo "9901" | sudo -S cat /tmp/merged_hosts.txt > /etc/hosts
echo "9901" | sudo -S dscacheutil -flushcache
echo "9901" | sudo -S killall -HUP mDNSResponder

echo "Total domains blocked: $(grep -c '^0.0.0.0\|^127.0.0.1' /etc/hosts)"
