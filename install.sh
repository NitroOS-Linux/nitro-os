#!/usr/bin/env bash
set -euo pipefail

BUNDLE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUNDLE="$BUNDLE_DIR/nitro-bundle.tar.gz"

echo "[1/5] Установка пакетов (ghostty, fastfetch, conky)..."
sudo dnf copr enable -y pgdev/ghostty
sudo dnf install -y ghostty fastfetch conky

echo "[2/5] Распаковка nitro-bundle.tar.gz..."
mkdir -p "$HOME/nitro-os"
tar -xzf "$BUNDLE" -C "$HOME/nitro-os"

echo "[3/5] Копирование конфигов..."
mkdir -p "$HOME/.config/ghostty" "$HOME/.config/fastfetch" "$HOME/.config/conky" "$HOME/.config/autostart"
[ -f "$HOME/nitro-os/theme-target/ghostty/config" ] && cp "$HOME/nitro-os/theme-target/ghostty/config" "$HOME/.config/ghostty/"
[ -f "$HOME/nitro-os/theme-target/fastfetch/config.jsonc" ] && cp "$HOME/nitro-os/theme-target/fastfetch/config.jsonc" "$HOME/.config/fastfetch/"
[ -f "$HOME/nitro-os/theme-target/conky/nitro-mon.conf" ] && cp "$HOME/nitro-os/theme-target/conky/nitro-mon.conf" "$HOME/.config/conky/"
[ -f "$HOME/nitro-os/theme-target/conky/nitro-mon.desktop" ] && cp "$HOME/nitro-os/theme-target/conky/nitro-mon.desktop" "$HOME/.config/autostart/"

echo "[4/5] Настройка Ghostty по умолчанию и автозапуска fastfetch..."
gsettings set org.gnome.desktop.default-applications.terminal exec 'ghostty'
gsettings set org.gnome.desktop.default-applications.terminal exec-arg '-e'
grep -qxF '[[ $TERM == "xterm-ghostty" ]] && fastfetch' "$HOME/.bashrc" || echo '[[ $TERM == "xterm-ghostty" ]] && fastfetch' >> "$HOME/.bashrc"

echo "[5/5] Перезапуск Conky..."
pkill -f nitro-mon.conf 2>/dev/null || true
nohup conky -c "$HOME/.config/conky/nitro-mon.conf" >/dev/null 2>&1 &

echo "Готово! Nitro OS применена."

# Nitro OS branding & distributor icons
if [ -f ./nitro-os-release.sh ]; then
  sudo install -m 0755 ./nitro-os-release.sh /usr/local/bin/nitro-os-release.sh
  sudo /usr/local/bin/nitro-os-release.sh
fi

# Nitro OS compact pixmaps branding
if [ -f ./apply-pixmaps.sh ]; then
  sudo install -m 0755 ./apply-pixmaps.sh /usr/local/share/nitro-os/apply-pixmaps.sh
  sudo /usr/local/share/nitro-os/apply-pixmaps.sh "$(pwd)/panel-mod/icons/512x512/apps/nitro-n-red.png"
fi

# Nitro OS DNF post-transaction branding hook
if [ -f ./dnf-hooks/nitro-os.action ]; then
  sudo dnf install -y python3-dnf-plugin-post-transaction-actions 2>/dev/null || true
  sudo mkdir -p /etc/dnf/plugins/post-transaction-actions.d
  sudo install -m 0644 ./dnf-hooks/nitro-os.action /etc/dnf/plugins/post-transaction-actions.d/nitro-os.action
fi
