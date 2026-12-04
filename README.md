# dotfiles
My config files

| File / folder | What it is |
|---|---|
| `zshrc-linux`, `zshrc-macos` | Shell config |
| `vscode-settings.json` | VS Code settings |
| `logid.cfg` | Logitech mouse config (logiops) |
| `gnome/` | GNOME top-bar setup (theme, extension settings, icons, shortcuts) |
| `system/` | Laptop system tweaks: NVIDIA power, dnf, services, battery charging |

## System tweaks (Dell Precision 5490, Fedora)

`bash system/apply.sh` (needs sudo, reboot afterwards) applies:
- `nvidia-pm.conf` → `/etc/modprobe.d/`: NVIDIA S0ix (lower battery drain while suspended)
  and runtime power management
- `max_parallel_downloads=10` in `/etc/dnf/dnf.conf`
- NordVPN daemon starts on demand only (socket kept, service disabled)
- ModemManager and pcscd masked (no cellular modem; smart cards/YubiKey PIV not used).
  Undo: `sudo systemctl unmask pcscd.socket pcscd.service ModemManager.service`
- Battery charge mode `Adaptive`

The VS Code settings live in `~/.config/Code/User/settings.json`; the shell config is `zshrc-linux` → `~/.zshrc`.

## GNOME top-bar setup (Fedora, GNOME 51)

A polybar-style top bar: Nordic shell theme with custom CSS, Space Bar workspaces,
App Icons Taskbar with monochrome icons, Vitals, ArcMenu, Just Perfection.
Apps keep the default Adwaita look; only GNOME Shell is themed.

### What's in `gnome/`
| Path | Contents |
|---|---|
| `dconf/shell-extensions.ini` | Settings of all GNOME Shell extensions |
| `dconf/shell.ini` | Enabled/disabled extensions, favorite apps |
| `dconf/desktop-wm.ini` | Workspace count, keyboard shortcuts |
| `dconf/mutter.ini` | Fixed (non-dynamic) workspaces |
| `dconf/desktop-interface.ini` | Icon theme, clock format, color scheme, fonts |
| `themes/Nordic-darker-v40/` | Shell theme. Custom CSS is appended at the end of `gnome-shell/gnome-shell.css` |
| `icons/hicolor/symbolic/apps/` | Monochrome taskbar icons from [MoreWaita](https://github.com/somepaulo/MoreWaita) (GPL-3.0) |
| `extensions.txt` | Extension IDs to install |
| `restore.sh` | Applies everything above |

### Restore on a fresh install
1. Install the extensions in `gnome/extensions.txt` (Extension Manager, or `gext install <id>`
   from `uv tool install gnome-extensions-cli`), plus:
   ```bash
   sudo dnf install gnome-shell-extension-user-theme
   ```
2. Install the large assets that are not stored here:
   - **Tela-nord icon theme**:
     ```bash
     git clone --depth 1 https://github.com/vinceliuice/Tela-icon-theme /tmp/tela
     /tmp/tela/install.sh -d ~/.local/share/icons nord
     ```
   - **JetBrainsMono Nerd Font**:
     ```bash
     mkdir -p ~/.local/share/fonts/JetBrainsMonoNF
     curl -fL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz \
       | tar -xJ -C ~/.local/share/fonts/JetBrainsMonoNF && fc-cache -f
     ```
3. Run the restore script, then log out and back in:
   ```bash
   bash gnome/restore.sh
   ```

### Update this backup after changing settings
```bash
cd ~/Documents/_repo/_temp/dotfiles/gnome
dconf dump /org/gnome/shell/extensions/ | sed '/^recently-installed-apps=/d' > dconf/shell-extensions.ini
dconf dump /org/gnome/desktop/wm/ > dconf/desktop-wm.ini
dconf dump /org/gnome/mutter/ > dconf/mutter.ini
rsync -a --delete ~/.themes/Nordic-darker-v40/ themes/Nordic-darker-v40/
rsync -a ~/.local/share/icons/hicolor/symbolic/apps/ icons/hicolor/symbolic/apps/
gnome-extensions list --enabled > extensions.txt
```

### Keyboard shortcuts (custom)
| Keys | Action |
|---|---|
| Shift+Alt+Left/Right | Switch workspace |
| Ctrl+Alt+Left/Right | Move window to the workspace on the left/right |

### Notes
- This repo is public: only top-bar related settings are exported, not the full dconf database.
- In `restore.sh`, `/org/gnome/desktop/interface/` only sets the keys listed in `dconf/desktop-interface.ini`.
