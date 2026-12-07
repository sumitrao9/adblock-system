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

---

## Product Integration: Commerce & Security Suite

**adblock-system** is the **network-level blocker** in the Commerce & Security Suite (4 repos):

| Repo | Role |
|---|---|
| `clothing-store` | Product: Next.js 14 storefront, Prisma/Postgres, Stripe, admin |
| `portfolio` | Showcase: six case studies, design tokens, live demos |
| `steadyci` | Product: Actions scanner, SARIF, baseline, verified SHA fixes |
| **adblock-system** (this) | Utility: hosts/AdGuard list builder, 357k domains |

**Integration surface:**
- Shared design tokens (colour, type, spacing) between store and portfolio
- Portfolio links each case study to live demo and repo
- One `security` README covering supply chain (SteadyCI) and network (adblock)
- SteadyCI emits same reason codes the adblock pipeline logs

**Compatible versions:** `adblock-system@main` (5 files, complete, audit only)
