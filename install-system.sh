#!/bin/bash
# Run with: sudo bash install-system.sh
# Installs the polytonic_win XKB variant system-wide and registers it so it appears
# in the normal Keyboard Settings "Add Layout" dialog. Idempotent -- safe to re-run.
set -euo pipefail

if [ "$EUID" -ne 0 ]; then
  echo "This script needs root. Run: sudo bash install-system.sh"
  exit 1
fi

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GR_FILE=/usr/share/X11/xkb/symbols/gr

if [ ! -f "$GR_FILE" ]; then
  echo "ERROR: $GR_FILE not found. Is xkb-data installed? (should be, on any Mint/Ubuntu desktop)"
  exit 1
fi

if grep -q 'xkb_symbols "polytonic_win"' "$GR_FILE"; then
  echo "polytonic_win variant already present in $GR_FILE, skipping."
else
  cat "$DIR/polytonic_win.xkb" >> "$GR_FILE"
  echo "Appended polytonic_win variant to $GR_FILE"
fi

python3 "$DIR/register_xkb.py"

echo ""
echo "System-level install complete."
echo "Next: log in as your normal user (not root) and run install-user.sh (no sudo)."
