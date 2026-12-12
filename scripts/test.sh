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
LXL_LIB="$LXL_LIB" "$LXLC" "$ROOT/src/test_core.lxl" --native -o "$ROOT/build/test-core"
LXL_CHECK=1 "$ROOT/build/test-core"
