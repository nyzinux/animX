#!/usr/bin/env bash
# Builds animx and installs it for the current user:
# ~/.local/bin/animx, its icon, and a .desktop launcher.
set -euo pipefail

cd "$(dirname "$0")"

BIN_DIR="$HOME/.local/bin"
APP_DIR="$HOME/.local/share/applications"
ICON_DIR="$HOME/.local/share/icons/hicolor/256x256/apps"

cargo build --release -p animx-editor

install -Dm755 target/release/animx "$BIN_DIR/animx"
install -Dm644 assets/icon.png "$ICON_DIR/animx.png"

mkdir -p "$APP_DIR"
cat > "$APP_DIR/animx.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=animx
Comment=Open-source 2D animation editor
Exec=$BIN_DIR/animx %f
Icon=animx
Terminal=false
Categories=Graphics;2DGraphics;VectorGraphics;
MimeType=application/vnd.adobe.fla;
StartupWMClass=animx
EOF

update-desktop-database "$APP_DIR" 2>/dev/null || true
gtk-update-icon-cache -f -t "$HOME/.local/share/icons/hicolor" 2>/dev/null || true

echo "Installed $BIN_DIR/animx"
