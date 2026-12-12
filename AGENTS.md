# Project Instructions

## Overview
- **Project:** `solaris-clash`
- **Repository:** `https://github.com/valvitkurti/solaris-clash` (public)
- **Goal:** Solaris Clash — a neon twin-stick sci-fi arcade arena shooter written in [Lexell](https://github.com/busterwood/lexell) using SDL3 hardware-accelerated 2D rendering and procedural synth audio, targeting both Linux x86-64 and Windows 11 x64.

## Isolation & Environment
- Runtime versions are pinned in `mise.toml`; the Lexell compiler and stdlib live locally in `.toolchain/lexell` (gitignored, bootstrapped by `scripts/setup-lexell.sh`).
- Secrets and local overrides belong in `.env` (gitignored).
- Stay strictly within this project directory; do not reference or modify files in sibling projects.

## Commands
- **Build (Linux, auto-bootstraps Lexell):** `./scripts/build.sh`
- **Run (Linux):** `./build/solaris-clash`
- **Build (Windows 11 x64):** `./scripts/build-win64.sh`
- **Package releases (`dist/`):** `./scripts/package-release.sh --version <ver> [--sdl3-dll <path>]`
- **Test (with leak check):** `./scripts/test.sh`
- **Bootstrap Lexell explicitly:** `./scripts/setup-lexell.sh`

## Architecture
- `src/sdl.lxl` — SDL3 FFI wrapper (window, hardware 2D renderer, `SDL_RenderGeometry`, events, audio stream, timing)
- `src/audio.lxl` — Procedural retro-sci-fi synth SFX engine (mixes voices into SDL3 audio stream)
- `src/math2d.lxl` — 2D vectors, angles, deterministic PRNG, collision primitives
- `src/font.lxl` — Crisp vector arcade HUD font renderer
- `src/grid.lxl` — Spring-mass reactive Solaris gravity grid
- `src/render.lxl` — Multi-pass additive neon geometry, ships, enemies, particles, HUD
- `src/game.lxl` — Core simulation, waves, enemy AI, weapon upgrades, combos, high scores
- `src/main.lxl` — Main loop, fixed-timestep simulation, input handling

## Conventions & Notes
- Work on feature branches and verify builds and tests pass (`LXL_CHECK=1`) before proposing a push or PR.
- Keep `extern "SDL3"` bindings strictly cross-platform (Linux `libSDL3.so` + Windows `SDL3.dll`) with standard C ABI types.
