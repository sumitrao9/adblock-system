#!/bin/bash
# Auto-update hosts file with full StevenBlack blocklist
curl -sL "https://raw.githubusercontent.com/StevenBlack/hosts/master/alternates/fakenews-gambling-porn-social/hosts" -o /tmp/hosts_full.new
if [ -s /tmp/hosts_full.new ]; then
    echo "9901" | sudo -S cp /etc/hosts /etc/hosts.backup.$(date +%Y%m%d)
    echo "9901" | sudo -S cat /tmp/hosts_full.new > /etc/hosts
    
    # Add extra blocks
    cat >> /tmp/extra_blocks << 'EXTRAS'
# Additional ad/tracking domains
0.0.0.0 connect.facebook.net
0.0.0.0 ads.facebook.com
0.0.0.0 graph.facebook.com
0.0.0.0 edge-star-mini-shv-01-lax3.facebook.com
0.0.0.0 star-mini.c10r.facebook.com
0.0.0.0 scontent.xx.fbcdn.net
0.0.0.0 fbsbx.com
0.0.0.0 fbcdn.net
0.0.0.0 googlesyndication.com
0.0.0.0 doubleclick.net
0.0.0.0 googletagmanager.com
0.0.0.0 googletagservices.com
0.0.0.0 googleadservices.com
0.0.0.0 adservice.google.com
0.0.0.0 adservice.googleusercontent.com
0.0.0.0 pagead2.googlesyndication.com
0.0.0.0 tpc.googlesyndication.com
0.0.0.0 securepubads.g.doubleclick.net
0.0.0.0 pubads.g.doubleclick.net
0.0.0.0 ad.doubleclick.net
0.0.0.0 cm.g.doubleclick.net
0.0.0.0 stats.g.doubleclick.net
0.0.0.0 adclick.g.doubleclick.net
0.0.0.0 googleads.g.doubleclick.net
0.0.0.0 youtube.com/api/stats/ads
0.0.0.0 ads.youtube.com
0.0.0.0 static.doubleclick.net
EXTRAS
    echo "9901" | sudo -S cat /tmp/extra_blocks >> /etc/hosts
    
    echo "9901" | sudo -S dscacheutil -flushcache
    echo "9901" | sudo -S killall -HUP mDNSResponder
    
    echo "$(date): Updated - $(grep -c '^0.0.0.0\|^127.0.0.1' /etc/hosts) domains blocked"
else
    echo "$(date): Download failed"
fi
