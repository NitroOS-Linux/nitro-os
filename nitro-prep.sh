#!/usr/bin/env bash
set -euo pipefail

mkdir -p ~/.local/bin ~/nitro-os-dots/bin ~/nitro-os-dots/gnome
cp -f ~/nitro-os-dots/bin/nitro-panel-stats ~/nitro-os-dots/bin/nitro-hud-loop ~/.local/bin/ 2>/dev/null || true
chmod +x ~/.local/bin/nitro-panel-stats ~/.local/bin/nitro-hud-loop 2>/dev/null || true

if [ -f ~/nitro-os-dots/gnome/astra-monitor.dconf ]; then
  dconf load /org/gnome/shell/extensions/astra-monitor/ < ~/nitro-os-dots/gnome/astra-monitor.dconf
fi

if [ -f ~/nitro-os-dots/gnome/interface.dconf ]; then
  dconf load /org/gnome/desktop/interface/ < ~/nitro-os-dots/gnome/interface.dconf
fi
if [ -f ~/nitro-os-dots/gnome/dash-to-dock.dconf ]; then
  dconf load /org/gnome/shell/extensions/dash-to-dock/ < ~/nitro-os-dots/gnome/dash-to-dock.dconf
fi

if [ -f ~/nitro-os-dots/gnome/interface.dconf ]; then
  dconf load /org/gnome/desktop/interface/ < ~/nitro-os-dots/gnome/interface.dconf
fi
if [ -f ~/nitro-os-dots/gnome/dash-to-dock.dconf ]; then
  dconf load /org/gnome/shell/extensions/dash-to-dock/ < ~/nitro-os-dots/gnome/dash-to-dock.dconf
fi

if [ -f ~/nitro-os-dots/gnome/enabled.txt ]; then
  mapfile -t _exts < ~/nitro-os-dots/gnome/enabled.txt
  for ext in "${_exts[@]}"; do
    [ -n "$ext" ] && gnome-extensions enable "$ext" 2>/dev/null || true
  done
fi
