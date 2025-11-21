#!/usr/bin/env bash
set -euo pipefail

# Network interface to read from
IFACE="${CERTBOT_LOCAL_IFACE:-eth0}"

ip -f inet addr show "${IFACE}"       | awk '/inet / {print $2}'       | cut -d '/' -f1       | sed 's/$/"}/'       | sed 's/^/{"ip":" /'
