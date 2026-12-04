# dotfiles
My config files

| File / folder | What it is |
|---|---|
| `zshrc-linux`, `zshrc-macos` | Shell config |
| `vscode-settings.json` | VS Code settings |
| `logid.cfg` | Logitech mouse config (logiops) |
| `gnome/` | GNOME top-bar setup (settings and a restore script) |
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

A polybar-style top bar on every monitor, drawn by my extension
[polarbar](https://github.com/joshuaroy873/polarbar) on top of the stock Nordic shell
theme and stock Tela-nord icons. `gnome/` holds only what is mine:

| File | Contents |
|---|---|
| `gnome/dconf.ini` | Settings of the extensions I use, enabled extensions, theme/icon/font choice, 3 fixed workspaces, keyboard shortcuts |
| `gnome/restore.sh` | Installs polarbar from its repo and loads `dconf.ini` |

### Restore on a fresh install
1. Install the pieces that are not stored here:
   ```bash
   sudo dnf install gnome-shell-extension-user-theme
   # shell theme
   mkdir -p ~/.themes && curl -fL https://github.com/EliverLara/Nordic/releases/latest/download/Nordic-darker-v40.tar.xz | tar -xJ -C ~/.themes
   # icon theme
   git clone --depth 1 https://github.com/vinceliuice/Tela-icon-theme /tmp/tela && /tmp/tela/install.sh -d ~/.local/share/icons nord
   # font
   mkdir -p ~/.local/share/fonts/JetBrainsMonoNF
   curl -fL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz | tar -xJ -C ~/.local/share/fonts/JetBrainsMonoNF && fc-cache -f
   ```
2. Install these extensions (Extension Manager): ArcMenu, AppIndicator Support, Caffeine,
   Clipboard Indicator, Just Perfection, Tiling Shell, Vitals.
3. Run `bash gnome/restore.sh`, then log out and back in.

polarbar's own settings live in `~/.config/polarbar/config.json` (created with defaults
on first run; documented in the polarbar repo). It is not stored here.

### Keyboard shortcuts (custom)
| Keys | Action |
|---|---|
| Shift+Alt+Left/Right | Switch workspace |
| Ctrl+Alt+Left/Right | Move window to the workspace on the left/right |

This repo is public: `dconf.ini` contains only the top-bar related settings, not the
full dconf database.
