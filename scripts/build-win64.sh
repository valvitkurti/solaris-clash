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
LXL_LIB="$LXL_LIB" "$LXLC" "$ROOT/src/main.lxl" --target win64 -O -o "$ROOT/build/solaris-clash.exe"
echo "Built Windows 11 x64 binary: $ROOT/build/solaris-clash.exe"
echo "To run on Windows 11, place official x64 SDL3.dll next to solaris-clash.exe."
