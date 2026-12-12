#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TOOLCHAIN="$ROOT/.toolchain/lexell"
LEXELL_COMMIT="9b463453044fcd72b820d394e0808e44bb0e19d3"

if [[ ! -d "$TOOLCHAIN/.git" ]]; then
    echo "Cloning Lexell into $TOOLCHAIN ..."
    mkdir -p "$(dirname "$TOOLCHAIN")"
    git clone https://github.com/busterwood/lexell.git "$TOOLCHAIN"
fi

cd "$TOOLCHAIN"
if [[ "$(git rev-parse HEAD)" != "$LEXELL_COMMIT" ]]; then
    git fetch --depth 1 origin "$LEXELL_COMMIT" || true
    git checkout "$LEXELL_COMMIT" || true
fi

if [[ ! -x "$TOOLCHAIN/lexell/compiler/out/lxlc" ]]; then
    echo "Building Lexell compiler (lxlc)..."
    ./lexell/compiler/build.sh
else
    echo "Lexell compiler already built at $TOOLCHAIN/lexell/compiler/out/lxlc"
fi
