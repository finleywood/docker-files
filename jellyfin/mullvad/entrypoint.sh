#!/bin/bash
set -e

echo "[INFO] Starting WireGuard..."
/init &

# Wait for wg0 to come up
echo "[INFO] Waiting for VPN tunnel..."
while ! ip link show wg0 >/dev/null 2>&1; do
  sleep 1
done

echo "[INFO] VPN is up"

echo "[INFO] Starting Nginx..."
nginx -g "daemon off;"
