# Debconf Translation Manager

A GTK4/Adwaita tool for managing Debconf template translations in Debian and Ubuntu.

<img width="1206" height="754" alt="image" src="https://github.com/user-attachments/assets/801eb597-ecab-428d-a843-f3fc85bb7e00" />


## Features

- **Dashboard** — Overview of translation status per language with statistics
- **Package Browser** — Browse untranslated packages sorted by popularity (popcon)
- **Built-in PO Editor** — Edit translations inline with source/translation side-by-side
- **Review Board** — Track debconf templates under review on l10n.debian.org
- **BTS Submission** — Generate bug reports for submitting translations
- **CLI** — Command-line interface for status checks and batch operations

## Installation

### PyPI / pipx (Debian/Ubuntu)

Install GTK4, libadwaita and the system PyGObject bindings first; pip cannot
install these native system libraries:

```bash
sudo apt install python3-gi gir1.2-gtk-4.0 gir1.2-adw-1 pipx
pipx install --system-site-packages debconf-translator
```


### From .deb package (Debian/Ubuntu)
```bash
# Add the repository
echo "deb https://yeager.github.io/debian-repo/ stable main" | sudo tee /etc/apt/sources.list.d/yeager.list
sudo apt update && sudo apt install debconf-translator
```

### From .rpm package (Fedora)
```bash
sudo dnf install debconf-translator
```

### From source
```bash
pip install .
debconf-translator
```

## Usage

### GUI
```bash
debconf-translator
```

### CLI
```bash
# Check translation status
debconf-translator status sv
debconf-translator status sv --json

# Download untranslated templates
debconf-translator fetch sv -o ./translations/

# Show packages under review
debconf-translator reviews
```

## Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| Ctrl+1 | Dashboard |
| Ctrl+2 | Packages |
| Ctrl+3 | Review Board |
| Ctrl+4 | Submit |
| Ctrl+T | Toggle Dark Theme |
| Ctrl+Q | Quit |

## Translation

Translations are managed on [Transifex](https://www.transifex.com/danielnylander/debconf-translator/).

## License

GPL-3.0-or-later

## Author

Daniel Nylander <daniel@danielnylander.se>

## Desktop icon installation

The application ships its own scalable desktop icon. Its desktop launchers and matching icon names, including compatibility aliases,
are declared in the Python package metadata.
To install only these assets for an existing local installation:

```sh
PREFIX="$HOME/.local" sh scripts/install-desktop-assets.sh
gtk-update-icon-cache -f -t "$HOME/.local/share/icons/hicolor"
update-desktop-database "$HOME/.local/share/applications"
```

Package builders can use `DESTDIR="$package_root" PREFIX=/usr` with the same
installer. No application binaries or user settings are changed by this script.

## Desktop package release

Run `python3 scripts/build-desktop-release.py --rpm` with gettext, dpkg, RPM and
desktop-file-utils installed. The builder validates launcher/icon pairs, creates
DEB and RPM packages, and writes source, build metadata and SHA-256 checksums.
The **Desktop package release** workflow builds the exact selected commit and
publishes a versioned GitHub release after package validation. Runtime dependencies
are declared in `desktop-release.json`; package installation does not run pip.
