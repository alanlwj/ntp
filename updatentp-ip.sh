#!/bin/bash

OUTPUT_FILE="ntp_servers.txt"

{
    echo "# Generated $(date)"
    echo

    for HOST in \
        0.sg.pool.ntp.org \
        2.pfsense.pool.ntp.org \
        time.cloudflare.com \
        time.windows.com \
        time.apple.com
    do
        dig +short A "$HOST"
        echo
    done
} > "$OUTPUT_FILE"

git add "$OUTPUT_FILE"

if ! git diff --cached --quiet; then
    git commit -m "Update NTP server IPs $(date '+%Y-%m-%d %H:%M:%S')"
    git push origin main
fi
