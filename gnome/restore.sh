#!/usr/bin/env bash
# Restore my GNOME top-bar setup (Fedora, GNOME 51).
# Run from anywhere: bash gnome/restore.sh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"

echo "==> Shell theme (Nordic-darker-v40 with custom CSS)"
mkdir -p ~/.themes
cp -a "$HERE/themes/Nordic-darker-v40" ~/.themes/

echo "==> Monochrome app icons (from MoreWaita)"
mkdir -p ~/.local/share/icons/hicolor/symbolic/apps
cp -a "$HERE"/icons/hicolor/symbolic/apps/*.svg ~/.local/share/icons/hicolor/symbolic/apps/
gtk-update-icon-cache -f -t ~/.local/share/icons/hicolor 2>/dev/null || true

echo "==> Overlay icon theme (Adwaita charging battery icons on top of Tela-nord-dark)"
cp -a "$HERE/icons/Tela-nord-dark-custom" ~/.local/share/icons/

echo "==> GNOME + extension settings"
dconf load /org/gnome/shell/extensions/ < "$HERE/dconf/shell-extensions.ini"
dconf load /org/gnome/shell/            < "$HERE/dconf/shell.ini"
dconf load /org/gnome/desktop/wm/       < "$HERE/dconf/desktop-wm.ini"
dconf load /org/gnome/mutter/           < "$HERE/dconf/mutter.ini"
dconf load /org/gnome/desktop/interface/ < "$HERE/dconf/desktop-interface.ini"

echo "==> Missing pieces (install these separately, see README):"
[ -d ~/.local/share/icons/Tela-nord-dark ] || echo "   - Tela-nord icon theme"
fc-list | grep -qi 'JetBrainsMono Nerd' || echo "   - JetBrainsMono Nerd Font"
rpm -q gnome-shell-extension-user-theme >/dev/null 2>&1 || echo "   - sudo dnf install gnome-shell-extension-user-theme"
while read -r ext; do
  gnome-extensions info "$ext" >/dev/null 2>&1 || echo "   - extension: $ext"
done < "$HERE/extensions.txt"

echo "Done. Log out and back in to apply everything."
