# Nitro OS

Кастомная сборка окружения на базе Fedora (GNOME) в стиле **Cyber-Green** / **NITRO CORE**.

## Что внутри
- **Тема и иконки:** `Colloid-Green-Dark`, тёмная схема, прозрачная верхняя панель
- **Шрифты:** `Inter` (интерфейс) и `JetBrains Mono` (терминал / Ghostty)
- **Экран входа (GDM):** фон `/usr/share/backgrounds/nitro-os-gdm.png`, конфиг `gdm/01-nitro-os`
- **Скрипты и хуки:** `install.sh`, `dnf-hooks`, `nitro-os-release.sh`, `apply-pixmaps.sh`

## Быстрая установка
```bash
git clone https://github.com/NitroOS-Linux/nitro-os.git
cd nitro-os
chmod +x install.sh
./install.sh
```

> **Примечание:** сборка настраивалась под Acer Nitro AN515-42 (1920×1080). Для GDM потребуются права `sudo`.
