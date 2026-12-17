#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/se.danielnylander.debconf-translator.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.debconf-translator.svg"
install -Dm644 "$root/data/se.danielnylander.debconf-translator.desktop" "$destination/share/applications/se.danielnylander.debconf-translator.desktop"
