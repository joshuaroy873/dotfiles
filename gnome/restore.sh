#!/usr/bin/env bash
# Restore my GNOME top-bar setup (Fedora, GNOME 51). Run: bash gnome/restore.sh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
EXT=~/.local/share/gnome-shell/extensions/polarbar@joshuaroy873

echo "==> polarbar (my top-bar extension)"
if [ -e "$EXT" ]; then
  echo "   already installed; left as it is"
else
  tmp="$(mktemp -d)"
  git clone --depth 1 https://github.com/joshuaroy873/polarbar "$tmp"
  mkdir -p "$(dirname "$EXT")"
  cp -a "$tmp/polarbar@joshuaroy873" "$EXT"
  rm -rf "$tmp"
fi

echo "==> GNOME + extension settings"
dconf load /org/gnome/ < "$HERE/dconf.ini"

echo "==> Still missing (see README):"
[ -d ~/.themes/Nordic-darker-v40 ] || echo "   - Nordic-darker-v40 shell theme"
[ -d ~/.local/share/icons/Tela-nord-dark ] || echo "   - Tela-nord icon theme"
fc-list | grep -qi 'JetBrainsMono Nerd' || echo "   - JetBrainsMono Nerd Font"
for ext in user-theme@gnome-shell-extensions.gcampax.github.com arcmenu@arcmenu.com \
           appindicatorsupport@rgcjonas.gmail.com caffeine@patapon.info \
           clipboard-indicator@tudmotu.com just-perfection-desktop@just-perfection \
           tilingshell@ferrarodomenico.com Vitals@CoreCoding.com; do
  gnome-extensions info "$ext" >/dev/null 2>&1 || echo "   - extension: $ext"
done

echo "Done. Log out and back in."
