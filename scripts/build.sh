#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LXLC="$ROOT/.toolchain/lexell/lexell/compiler/out/lxlc"
LXL_LIB="$ROOT/.toolchain/lexell/lexell/lib"

if [[ ! -x "$LXLC" ]]; then
    echo "Lexell compiler not found — bootstrapping into .toolchain/lexell ..."
    "$ROOT/scripts/setup-lexell.sh"
fi

mkdir -p "$ROOT/build"
LXL_LIB="$LXL_LIB" "$LXLC" "$ROOT/src/main.lxl" --native -O -o "$ROOT/build/solaris-clash"
echo "Built Linux binary: $ROOT/build/solaris-clash"

if command -v ldconfig >/dev/null 2>&1; then
    if ! ldconfig -p 2>/dev/null | grep -q 'libSDL3\.so\.0'; then
        echo "" >&2
        echo "Note: libSDL3.so.0 was not found in ldconfig cache. Install SDL3 before running:" >&2
        echo "  Arch / Omarchy: sudo pacman -S sdl3" >&2
        echo "  Ubuntu / Debian: sudo apt install libsdl3-0" >&2
        echo "  Fedora:          sudo dnf install SDL3" >&2
    fi
fi
