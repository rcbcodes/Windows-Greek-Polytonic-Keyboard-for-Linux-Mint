#!/usr/bin/env python3
# Registers the polytonic_win variant in the XKB rules registry (idempotent) so it shows up
# in System Settings -> Keyboard -> Layouts -> Add Layout, and so Cinnamon's KeyboardManager
# (which reads this registry, not the raw symbols file) recognizes it as a valid input source.
# Must be run as root (this script only touches files under /usr/share/X11/xkb/rules/).

import sys

if __name__ != '__main__':
    sys.exit(1)

# 1. evdev.xml
xml_path = '/usr/share/X11/xkb/rules/evdev.xml'
content = open(xml_path).read()

if 'polytonic_win' in content:
    print('evdev.xml already has polytonic_win')
else:
    old = '''        <variant>
          <configItem>
            <name>polytonic</name>
            <description>Greek (polytonic)</description>
          </configItem>
        </variant>
      </variantList>
    </layout>'''
    new = '''        <variant>
          <configItem>
            <name>polytonic</name>
            <description>Greek (polytonic)</description>
          </configItem>
        </variant>
        <variant>
          <configItem>
            <name>polytonic_win</name>
            <description>Greek (polytonic, Windows)</description>
          </configItem>
        </variant>
      </variantList>
    </layout>'''
    if old not in content:
        print("ERROR: expected anchor text not found in evdev.xml -- the file may have "
              "changed since this installer was built. Manual registration needed; see "
              "README.md.")
        sys.exit(1)
    content = content.replace(old, new, 1)
    open(xml_path, 'w').write(content)
    print('Added polytonic_win to evdev.xml')

# 2. evdev.lst
lst_path = '/usr/share/X11/xkb/rules/evdev.lst'
content = open(lst_path).read()

if 'polytonic_win' in content:
    print('evdev.lst already has polytonic_win')
else:
    old = '  polytonic       gr: Greek (polytonic)\n'
    new = '  polytonic       gr: Greek (polytonic)\n  polytonic_win   gr: Greek (polytonic, Windows)\n'
    if old not in content:
        print("ERROR: expected anchor line not found in evdev.lst -- manual registration "
              "needed; see README.md.")
        sys.exit(1)
    content = content.replace(old, new, 1)
    open(lst_path, 'w').write(content)
    print('Added polytonic_win to evdev.lst')
