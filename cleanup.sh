#!/bin/sh
# Remove host-side artifacts created by the WR-330 PoC.
#
# This only touches the machine running exploit.py; it does not change
# the router.  See README.md for the on-device uninstall steps.

set -u

HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

# 1. Remove the optional port-80 -> 8080 redirect table.
if command -v nft >/dev/null 2>&1; then
    nft delete table ip wr330 2>/dev/null || true
fi

# 2. Stop exploit.py via its pidfile.
if [ -f "$HERE/poc.pid" ]; then
    PID=$(cat "$HERE/poc.pid" 2>/dev/null || true)
    if [ -n "${PID:-}" ]; then
        kill "$PID" 2>/dev/null || true
    fi
    rm -f "$HERE/poc.pid"
fi

echo "host-side cleanup done"
