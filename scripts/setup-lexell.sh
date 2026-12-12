#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TOOLCHAIN="$ROOT/.toolchain/lexell"
LEXELL_COMMIT="9b463453044fcd72b820d394e0808e44bb0e19d3"
STAMP_FILE="$TOOLCHAIN/.built-commit"

ARCH_OS="$(uname -sm)"
if [[ "$ARCH_OS" != "Linux x86_64" ]]; then
    echo "Error: Building from source requires Linux x86_64 (detected: $ARCH_OS)." >&2
    echo "On Windows 11 x64, download solaris-clash-win64.zip from GitHub Releases instead." >&2
    exit 1
fi

for cmd in git gcc; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "Error: '$cmd' is required to bootstrap the Lexell compiler." >&2
        echo "Install git and gcc with your system package manager and retry." >&2
        exit 1
    fi
done

if [[ ! -d "$TOOLCHAIN/.git" ]]; then
    echo "Cloning Lexell into $TOOLCHAIN ..."
    mkdir -p "$(dirname "$TOOLCHAIN")"
    git clone https://github.com/busterwood/lexell.git "$TOOLCHAIN"
fi

cd "$TOOLCHAIN"
if [[ "$(git rev-parse HEAD)" != "$LEXELL_COMMIT" ]]; then
    if ! git cat-file -e "${LEXELL_COMMIT}^{commit}" 2>/dev/null; then
        git fetch origin "$LEXELL_COMMIT"
    fi
    git checkout --detach "$LEXELL_COMMIT"
fi

if [[ "$(git rev-parse HEAD)" != "$LEXELL_COMMIT" ]]; then
    echo "Error: Failed to check out pinned Lexell commit $LEXELL_COMMIT." >&2
    exit 1
fi

BUILT_COMMIT=""
if [[ -f "$STAMP_FILE" ]]; then
    BUILT_COMMIT="$(cat "$STAMP_FILE")"
fi

if [[ ! -x "$TOOLCHAIN/lexell/compiler/out/lxlc" || ( -n "$BUILT_COMMIT" && "$BUILT_COMMIT" != "$LEXELL_COMMIT" ) ]]; then
    echo "Building Lexell compiler (lxlc) at $LEXELL_COMMIT ..."
    ./lexell/compiler/build.sh
    printf '%s\n' "$LEXELL_COMMIT" > "$STAMP_FILE"
else
    if [[ ! -f "$STAMP_FILE" ]]; then
        printf '%s\n' "$LEXELL_COMMIT" > "$STAMP_FILE"
    fi
    echo "Lexell compiler already built at $TOOLCHAIN/lexell/compiler/out/lxlc"
fi
