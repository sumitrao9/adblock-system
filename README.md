# System-Wide Ad Blocker

Complete ad/tracking/malware blocking at DNS level via `/etc/hosts`.

**357,449+ domains blocked** combining:
- StevenBlack unified hosts (fakenews, gambling, porn, social)
- AdGuard DNS filter (base, tracking, social, annoyance, mobile)
- Custom extra blocks for Facebook, Google, YouTube, TikTok, Twitter

## Features
- Works system-wide: all browsers, all apps, all network traffic
- No proxy, no VPN, no browser extensions needed
- Auto-updates weekly (LaunchAgent)
- Manual update: `./update_hosts.sh`
- Integrates AdGuard filter lists converted to hosts format

## Install
```bash
sudo cp hosts /etc/hosts
sudo dscacheutil -flushcache
sudo killall -HUP mDNSResponder
```

## Update
```bash
./update_hosts.sh          # StevenBlack only
./merge_adguard.sh         # StevenBlack + AdGuard filters
```

## Auto-update
Loaded as LaunchAgent: `~/Library/LaunchAgents/com.user.updatehosts.plist`
Runs Sundays 3 AM.

## Sources
- https://github.com/StevenBlack/hosts
- https://github.com/AdguardTeam/AdguardSDNSFilter
- AdGuard filter lists (adtidy.org)
