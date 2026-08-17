#!/bin/bash
# Run as your normal user, NO sudo: bash install-user.sh
# Run this AFTER install-system.sh. Sets up ~/.XCompose and adds the Greek layout to
# Cinnamon's input sources. Idempotent -- safe to re-run.
set -euo pipefail

if [ "$EUID" -eq 0 ]; then
  echo "Do not run this one with sudo -- run it as yourself: bash install-user.sh"
  exit 1
fi

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# --- ~/.XCompose ---
if [ ! -f ~/.XCompose ]; then
  echo 'include "%L"' > ~/.XCompose
  echo "" >> ~/.XCompose
  echo "Created ~/.XCompose"
fi

if grep -q 'dead_belowdiaeresis' ~/.XCompose 2>/dev/null; then
  echo "Greek compose entries already present in ~/.XCompose, skipping."
else
  cat "$DIR/greek_compose_entries.txt" >> ~/.XCompose
  echo "Added Greek compose entries to ~/.XCompose"
fi

# --- Cinnamon input sources ---
python3 - << 'PYEOF'
import subprocess, ast

out = subprocess.run(
    ['gsettings', 'get', 'org.cinnamon.desktop.input-sources', 'sources'],
    capture_output=True, text=True, check=True
).stdout.strip()
sources = ast.literal_eval(out)

entry = ('xkb', 'gr+polytonic_win')
if entry in sources:
    print("gr+polytonic_win already in Cinnamon's input sources, skipping.")
else:
    sources.append(entry)
    val = "[" + ", ".join(f"('{t}', '{v}')" for t, v in sources) + "]"
    subprocess.run(
        ['gsettings', 'set', 'org.cinnamon.desktop.input-sources', 'sources', val],
        check=True
    )
    print("Added gr+polytonic_win to Cinnamon's input sources")
PYEOF

echo ""
echo "User-level install complete."
echo "To pick everything up, either log out and back in, or run:"
echo "  nohup cinnamon --replace >/dev/null 2>&1 & disown; ibus restart"
echo ""
echo "Toggle the layout with Shift+Super+Space (Cinnamon's built-in shortcut)."
