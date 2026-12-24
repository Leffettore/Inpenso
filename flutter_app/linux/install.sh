#!/bin/sh
# Builds Inpenso and installs it for the current user (~/.local), with a launcher entry.
set -e
cd "$(dirname "$0")/.."
flutter build linux --release
dest="$HOME/.local/share/inpenso"
rm -rf "$dest" && mkdir -p "$dest" "$HOME/.local/bin" "$HOME/.local/share/applications"
cp -r build/linux/x64/release/bundle/. "$dest"
ln -sf "$dest/inpenso" "$HOME/.local/bin/inpenso"
cat > "$HOME/.local/share/applications/com.vintuss.inpenso.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Inpenso
Comment=Personal expense tracker
Exec=$dest/inpenso
Icon=$dest/data/app_icon.png
Categories=Office;Finance;
StartupWMClass=inpenso
DESKTOP
echo "Installed. Launch 'Inpenso' from your app menu or run: inpenso"
