# Установка иконок Colloid-Green-Dark
sudo /tmp/colloid/install.sh -t green -s default -d /usr/share/icons
gsettings set org.gnome.desktop.interface icon-theme 'Colloid-Green-Dark'
sudo gsettings set org.gnome.desktop.interface icon-theme 'Colloid-Green-Dark'
flatpak override --user --filesystem=/usr/share/icons:ro
