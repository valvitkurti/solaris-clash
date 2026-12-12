#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Works both from the git repository (scripts/install-desktop.sh)
# and from an extracted GitHub Release tarball (install-desktop.sh beside solaris-clash).
if [[ -x "$SCRIPT_DIR/solaris-clash" && -f "$SCRIPT_DIR/assets/solaris-clash.svg" ]]; then
    ROOT="$SCRIPT_DIR"
    BIN_SRC="$SCRIPT_DIR/solaris-clash"
    ICON_SRC="$SCRIPT_DIR/assets/solaris-clash.svg"
else
    ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
    BIN_SRC="$ROOT/build/solaris-clash"
    ICON_SRC="$ROOT/assets/solaris-clash.svg"
    if [[ ! -x "$BIN_SRC" ]]; then
        echo "Building Solaris Clash first..."
        "$ROOT/scripts/build.sh"
    fi
fi

INSTALL_DATA="$HOME/.local/share/solaris-clash"
INSTALL_BIN="$HOME/.local/bin"
INSTALL_APPS="$HOME/.local/share/applications"
INSTALL_ICONS="$HOME/.local/share/icons/hicolor/scalable/apps"

mkdir -p "$INSTALL_DATA" "$INSTALL_BIN" "$INSTALL_APPS" "$INSTALL_ICONS"

# Copy native binary & preserve any existing high score
install -m 0755 "$BIN_SRC" "$INSTALL_DATA/solaris-clash.bin"
if [[ -f "$ROOT/scores.txt" && ! -f "$INSTALL_DATA/scores.txt" ]]; then
    cp "$ROOT/scores.txt" "$INSTALL_DATA/scores.txt"
fi

# Wrapper script so scores.txt always lives in ~/.local/share/solaris-clash
cat > "$INSTALL_BIN/solaris-clash" <<EOF
#!/usr/bin/env bash
set -euo pipefail
mkdir -p "$INSTALL_DATA"
cd "$INSTALL_DATA"
exec "$INSTALL_DATA/solaris-clash.bin" "\$@"
EOF
chmod +x "$INSTALL_BIN/solaris-clash"

# Install icon & desktop launcher entry
install -m 0644 "$ICON_SRC" "$INSTALL_ICONS/solaris-clash.svg"

cat > "$INSTALL_APPS/solaris-clash.desktop" <<EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=Solaris Clash
Comment=Fast neon arena shooter written in Lexell + SDL3
Exec=$INSTALL_BIN/solaris-clash
Icon=solaris-clash
Categories=Game;ArcadeGame;
Keywords=game;arcade;shooter;neon;lexell;solaris;
Terminal=false
StartupNotify=true
EOF

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$INSTALL_APPS" || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -f -t "$HOME/.local/share/icons/hicolor" >/dev/null 2>&1 || true
fi

echo "Installed Solaris Clash to the App Launcher:"
echo "  Binary:  $INSTALL_BIN/solaris-clash"
echo "  Desktop: $INSTALL_APPS/solaris-clash.desktop"
echo "  Icon:    $INSTALL_ICONS/solaris-clash.svg"
