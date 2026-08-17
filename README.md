# Greek Polytonic (Windows-style) keyboard installer

Installs a custom Greek polytonic keyboard layout for Linux Mint / Cinnamon that matches the
Windows 11 Greek polytonic layout exactly, including combined-diacritic keys (e.g. smooth
breathing + grave accent in a single keystroke) that standard Linux Greek layouts don't support
natively.

## IMPORTANT: back this folder up somewhere off-machine

This folder only survives a normal reboot/logout. It will NOT survive a full OS reinstall or
disk wipe unless you copy it somewhere else first -- a USB drive, cloud storage, a private git
repo, emailing it to yourself, etc. Do that now if you haven't.

## Installing (fresh machine / after a reinstall)

1. Copy this whole folder back onto the machine (any location is fine).
2. Install the system-level pieces (XKB layout definition + registry):
   ```
   sudo bash install-system.sh
   ```
3. Install the user-level pieces (compose sequences + Cinnamon input source), as your normal
   user, WITHOUT sudo:
   ```
   bash install-user.sh
   ```
4. Log out and back in (or run the one-liner install-user.sh prints at the end) to pick
   everything up.

## Using it

- Toggle between English and Greek with **Shift+Super+Space** (Cinnamon's built-in shortcut).
- Right Alt is AltGr (Level 3) -- hold it for the iota-subscript variants.
- See `polytonic_win.xkb` for the full key-by-key layout (each key's comment explains what it
  produces at each Shift/AltGr level).

## What's in this folder

- `polytonic_win.xkb` -- the XKB variant definition (gets appended to the system's
  `/usr/share/X11/xkb/symbols/gr` file).
- `register_xkb.py` -- registers the variant in the XKB rules registry (evdev.xml/evdev.lst) so
  it shows up in System Settings -> Keyboard -> Layouts -> Add Layout like any built-in layout.
- `greek_compose_entries.txt` -- compose sequences for all the combined-diacritic dead keys
  (gets appended to `~/.XCompose`).
- `install-system.sh` / `install-user.sh` -- the two install scripts described above. Both are
  idempotent (safe to re-run; they check what's already there and skip it).

## If something breaks after an OS/package upgrade

If a Linux Mint update ever overwrites `/usr/share/X11/xkb/symbols/gr` (this can happen since
the customization lives inside a system package file, not a separate override file), just
re-run `sudo bash install-system.sh` -- it'll detect the variant is missing and re-add it.

## Known limitation

Workspace-switching feels slightly laggier while this layout (or any Greek layout) is the
active one -- this is a Cinnamon/Muffin performance characteristic with AltGr-heavy layouts,
not a bug in this installer. Switch back to the US layout when you're done typing Greek to
avoid it.
