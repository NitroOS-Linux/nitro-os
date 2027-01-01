#!/usr/bin/env bash
set -e
SRC="${1:-/home/andrey/nitro-os/panel-mod/icons/512x512/apps/nitro-n-red.png}"
BAK="/usr/local/share/nitro-os/pixmaps-bak"
mkdir -p "$BAK"
for f in /usr/share/pixmaps/fedora*.png /usr/share/pixmaps/system-logo-white.png; do
  [ -f "$f" ] && cp -n "$f" "$BAK/"
done
python3 - "$SRC" <<'PY'
import glob, os, shutil, sys, tempfile
src = sys.argv[1]
fd, tmp = tempfile.mkstemp(prefix="nitro-banner-", suffix=".png")
os.close(fd)
try:
    try:
        from PIL import Image
        img = Image.open(src).convert("RGBA")
        icon = img.resize((112, 112), Image.Resampling.LANCZOS)
        canvas = Image.new("RGBA", (640, 128), (0, 0, 0, 0))
        canvas.paste(icon, ((640 - 112) // 2, 8), icon)
        canvas.save(tmp, "PNG")
    except Exception:
        shutil.copy2(src, tmp)
    for t in glob.glob("/usr/share/pixmaps/fedora*.png") + ["/usr/share/pixmaps/system-logo-white.png"]:
        if os.path.isfile(t):
            shutil.copy2(tmp, t)
finally:
    if os.path.exists(tmp):
        os.remove(tmp)
PY
