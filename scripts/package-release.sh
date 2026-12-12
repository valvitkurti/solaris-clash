#!/usr/bin/env bash
set -euo pipefail

# Packages ready-to-play release archives for Linux x86-64 and Windows 11 x64.
# Usage:
#   ./scripts/package-release.sh [--version v0.1.0] [--sdl3-dll /path/to/SDL3.dll] [--sdl3-license /path/to/LICENSE.txt]

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="dev"
SDL3_DLL="${SDL3_DLL_PATH:-}"
SDL3_LICENSE="${SDL3_LICENSE_PATH:-}"

while (( $# > 0 )); do
    case "$1" in
        --version)
            VERSION="${2:?--version requires a value}"
            shift 2
            ;;
        --sdl3-dll)
            SDL3_DLL="${2:?--sdl3-dll requires a path}"
            shift 2
            ;;
        --sdl3-license)
            SDL3_LICENSE="${2:?--sdl3-license requires a path}"
            shift 2
            ;;
        *)
            echo "Unknown option: $1" >&2
            exit 1
            ;;
    esac
done

DIST="$ROOT/dist"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

rm -rf "$DIST"
mkdir -p "$DIST"

# Ensure binaries exist
if [[ ! -x "$ROOT/build/solaris-clash" ]]; then
    "$ROOT/scripts/build.sh"
fi
if [[ ! -f "$ROOT/build/solaris-clash.exe" ]]; then
    "$ROOT/scripts/build-win64.sh"
fi

# ------------------------------------------------------------------ Linux x86-64 archive
LINUX_DIR="$STAGE/solaris-clash-${VERSION}-linux-x86_64"
mkdir -p "$LINUX_DIR/assets"
install -m 0755 "$ROOT/build/solaris-clash" "$LINUX_DIR/solaris-clash"
install -m 0755 "$ROOT/scripts/install-desktop.sh" "$LINUX_DIR/install-desktop.sh"
install -m 0644 "$ROOT/assets/solaris-clash.svg" "$LINUX_DIR/assets/solaris-clash.svg"
install -m 0644 "$ROOT/LICENSE" "$LINUX_DIR/LICENSE"

cat > "$LINUX_DIR/README.txt" <<'EOF'
Solaris Clash — Linux x86-64
============================

Requirements:
  libSDL3.so.0 (SDL3 runtime):
    Arch / Omarchy:  sudo pacman -S sdl3
    Ubuntu / Debian: sudo apt install libsdl3-0
    Fedora:          sudo dnf install SDL3

Quick Play:
  ./solaris-clash

Optional — Add to your Desktop App Launcher (with icon):
  ./install-desktop.sh

Controls:
  Move:       Arrow Keys or W A S D
  Dash:       Space or Left Click (also starts / restarts)
  Aim:        Automatic (move Mouse to aim manually; Arrows return to auto-aim)
  Pause:      P or Esc (press R while paused to restart)
  Mute:       M
  Fullscreen: F11
EOF

LINUX_ARCHIVE="solaris-clash-${VERSION}-linux-x86_64.tar.gz"
tar -C "$STAGE" -czf "$DIST/$LINUX_ARCHIVE" "solaris-clash-${VERSION}-linux-x86_64"
echo "Packaged: $DIST/$LINUX_ARCHIVE"

# ------------------------------------------------------------------ Windows 11 x64 archive
WIN_DIR="$STAGE/solaris-clash-${VERSION}-win64"
mkdir -p "$WIN_DIR"
cp "$ROOT/build/solaris-clash.exe" "$WIN_DIR/solaris-clash.exe"
cp "$ROOT/LICENSE" "$WIN_DIR/LICENSE"

if [[ -n "$SDL3_DLL" ]]; then
    if [[ ! -f "$SDL3_DLL" ]]; then
        echo "Error: SDL3.dll not found at $SDL3_DLL" >&2
        exit 1
    fi
    cp "$SDL3_DLL" "$WIN_DIR/SDL3.dll"
    if [[ -n "$SDL3_LICENSE" && -f "$SDL3_LICENSE" ]]; then
        cp "$SDL3_LICENSE" "$WIN_DIR/SDL3-LICENSE.txt"
    fi
    SDL3_NOTE="SDL3.dll is bundled right next to solaris-clash.exe — just unzip and double-click solaris-clash.exe!"
else
    SDL3_NOTE="Note: SDL3.dll was not bundled in this local build. Place official x64 SDL3.dll next to solaris-clash.exe."
fi

cat > "$WIN_DIR/README.txt" <<EOF
Solaris Clash — Windows 11 x64
==============================

Quick Play:
  ${SDL3_NOTE}

Controls:
  Move:       Arrow Keys or W A S D
  Dash:       Space or Left Click (also starts / restarts)
  Aim:        Automatic (move Mouse to aim manually; Arrows return to auto-aim)
  Pause:      P or Esc (press R while paused to restart)
  Mute:       M
  Fullscreen: F11

High scores are saved automatically in scores.txt beside solaris-clash.exe.
EOF

WIN_ARCHIVE="solaris-clash-${VERSION}-win64.zip"
if command -v zip >/dev/null 2>&1; then
    (cd "$STAGE" && zip -qr "$DIST/$WIN_ARCHIVE" "solaris-clash-${VERSION}-win64")
elif command -v python3 >/dev/null 2>&1; then
    python3 - "$STAGE" "$DIST/$WIN_ARCHIVE" "solaris-clash-${VERSION}-win64" <<'PY'
import os, sys, zipfile
stage, out_zip, folder = sys.argv[1], sys.argv[2], sys.argv[3]
root = os.path.join(stage, folder)
with zipfile.ZipFile(out_zip, "w", compression=zipfile.ZIP_DEFLATED) as zf:
    for dirpath, _, filenames in os.walk(root):
        for fn in sorted(filenames):
            full = os.path.join(dirpath, fn)
            arc = os.path.relpath(full, stage)
            zf.write(full, arc)
PY
else
    echo "Error: need 'zip' or 'python3' to build $WIN_ARCHIVE" >&2
    exit 1
fi
echo "Packaged: $DIST/$WIN_ARCHIVE"

# ------------------------------------------------------------------ Checksums
(cd "$DIST" && sha256sum "$LINUX_ARCHIVE" "$WIN_ARCHIVE" > SHA256SUMS.txt)
echo "Wrote checksums: $DIST/SHA256SUMS.txt"
