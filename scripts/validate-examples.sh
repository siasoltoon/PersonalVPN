#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SERVER="$ROOT/config/server.example.conf"
CLIENT="$ROOT/config/iphone-client.example.conf"

for file in "$SERVER" "$CLIENT"; do
  test -s "$file" || { echo "Missing or empty example: $file"; exit 1; }
  grep -q '^\[Interface\]$' "$file" || { echo "Missing [Interface] in $file"; exit 1; }
done

grep -q '^ListenPort = 51820$' "$SERVER"
grep -q '^Address = 10.66.66.2/32$' "$CLIENT"
grep -q '^PersistentKeepalive = 25$' "$CLIENT"

# Refuse real-looking WireGuard private keys in tracked example files.
if grep -E '^[[:space:]]*PrivateKey[[:space:]]*=[[:space:]]*[A-Za-z0-9+/]{40,}={0,2}[[:space:]]*$' "$SERVER" "$CLIENT"; then
  echo "ERROR: a private key appears to have been committed."
  exit 1
fi

echo "Example configuration checks passed."
