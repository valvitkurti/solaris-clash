#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LXLC="$ROOT/.toolchain/lexell/lexell/compiler/out/lxlc"
LXL_LIB="$ROOT/.toolchain/lexell/lexell/lib"

if [[ ! -x "$LXLC" ]]; then
    echo "Lexell compiler not found. Run ./scripts/setup-lexell.sh first." >&2
    exit 1
fi

mkdir -p "$ROOT/build"
LXL_LIB="$LXL_LIB" "$LXLC" "$ROOT/src/main.lxl" --native -O -o "$ROOT/build/solaris-clash"
echo "Built Linux binary: $ROOT/build/solaris-clash"
