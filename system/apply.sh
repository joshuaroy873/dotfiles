#!/usr/bin/env bash
# System tweaks for the Dell Precision 5490 (Fedora). Needs sudo.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"

echo "==> NVIDIA: S0ix (lower drain while suspended) + runtime power management"
sudo install -m 644 "$HERE/nvidia-pm.conf" /etc/modprobe.d/nvidia-pm.conf
sudo dracut -f --regenerate-all

echo "==> dnf: 10 parallel downloads"
grep -q '^max_parallel_downloads=' /etc/dnf/dnf.conf || echo 'max_parallel_downloads=10' | sudo tee -a /etc/dnf/dnf.conf >/dev/null

echo "==> Services: start NordVPN on demand, disable modem + smart card daemons"
sudo systemctl disable --now nordvpnd.service 2>/dev/null || true
sudo systemctl enable --now nordvpnd.socket 2>/dev/null || true
sudo systemctl disable --now ModemManager.service 2>/dev/null || true
sudo systemctl mask ModemManager.service
sudo systemctl disable --now pcscd.socket pcscd.service 2>/dev/null || true
sudo systemctl mask pcscd.socket pcscd.service

echo "==> Battery: Adaptive charging (stored in BIOS, survives reinstall)"
echo Adaptive | sudo tee /sys/class/power_supply/BAT0/charge_types >/dev/null || true

echo "Done. Reboot for the NVIDIA change to take effect."
