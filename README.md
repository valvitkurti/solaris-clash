# Solaris Clash

A fast-paced neon twin-stick sci-fi arcade arena shooter written in [**Lexell**](https://github.com/busterwood/lexell) with **SDL3** hardware-accelerated 2D geometry rendering and a pure-Lexell polyphonic procedural synth audio engine.

Targets both **Linux x86-64** (`~220 KB` native ELF binary) and **Windows 11 x64** (`solaris-clash.exe` PE32+ cross-compiled directly from Linux via `lxlc --target win64`).

## Features

- **Reactive Solaris Gravity Grid:** A spring-mass neon lattice that ripples when shots fire, ships dash, or enemies shatter — and warps inward around Singularity vortices.
- **Multi-Pass Additive Neon Geometry:** Feathered bloom lines, shockwaves, spark trails, deep-space starfield parallax, screen shake, and crisp custom vector HUD typography (zero external font or image assets).
- **Procedural Retro-Sci-Fi Synth Audio:** Polyphonic push-audio synthesizer (`SDL_OpenAudioDeviceStream`) generating plasma shots, metallic hits, bass explosions, rising pentatonic gem chimes, phase-dash sweeps, and Solar Nova booms in real time.
- **Escalating Twin-Stick Combat:**
  - **4 Weapon Tiers** unlocked dynamically as your score multiplier climbs (`Twin Plasma` → `Tri-Beam` → `Quad Barrage` → `Solaris Overdrive`).
  - **5 Distinct Enemy Archetypes** with fair warp-in spawn telegraphs: **Drifters**, **Seekers**, **Splitters** (burst into 3 nimble Shards), **Lancers** (laser-sighted high-speed dashers), and **Singularities** (gravitational vortices).
  - **Phase Dash** (invulnerability burst + ghost trail) and **Solar Nova** (screen-clearing EMP shockwave).
- **Memory-Safe & Leak-Checked:** Built with Lexell's single-ownership RAII model and verified under `LXL_CHECK=1`.

## Controls

| Action | Input |
|---|---|
| Move ship | `W A S D` (or `↑` / `↓` thrust along ship angle) |
| Rotate & Aim 360° | **Mouse** or `←` / `→` Arrow keys |
| Shoot | **Left Click** or `Space` (`F` / `Tab` toggles Auto-Fire) |
| Phase Dash (invulnerable burst) | `Shift` |
| Solar Nova (EMP shockwave) | **Right Click** or `E` |
| Pause / Resume | `P` or `Esc` |
| Quick Restart (from Pause / Game Over) | `R` |
| Mute / Unmute Audio | `M` |
| Toggle Fullscreen | `F11` |

## Quick Start (Linux)

**Requirements:** `gcc`, `git`, and `libSDL3` (`sdl3` package on Arch/Omarchy, `libsdl3-dev` on Ubuntu/Debian).

```bash
# 1. Bootstrap the project-local Lexell compiler into .toolchain/lexell
./scripts/setup-lexell.sh

# 2. Build the optimized Linux native binary
./scripts/build.sh

# 3. Play!
./build/solaris-clash
```

## Cross-Compiling for Windows 11 (x64)

Lexell compiles directly to a native Windows x64 PE32+ executable from Linux — no MinGW or Visual Studio required:

```bash
./scripts/build-win64.sh
```

This produces `build/solaris-clash.exe` whose import table references only `KERNEL32.dll`, `WS2_32.dll`, and `SDL3.dll`.

To run on **Windows 11**:
1. Download the official Windows x64 `SDL3.dll` from [libsdl-org/SDL Releases](https://github.com/libsdl-org/SDL/releases).
2. Place `SDL3.dll` in the same folder as `solaris-clash.exe`.
3. Launch `solaris-clash.exe`.

> **Note:** Lexell's `--target win64` backend is currently experimental (tested upstream under Wine). See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for cross-platform ABI details.

## Running Tests

```bash
# Unit & 600-frame combat integration tests under Lexell's leak detector (LXL_CHECK=1)
./scripts/test.sh

# Live SDL3 window, renderer & audio smoke test (15 frames, zero leaks)
LXL_CHECK=1 ./build/solaris-clash --smoke-test
```

## Documentation

- [**Game Design & Development Plan**](docs/PLAN.md) — Vision, mechanics, enemy roster, and milestone roadmap (`v0.1` → `v1.0`).
- [**Technical Architecture**](docs/ARCHITECTURE.md) — Module layout, SDL3 C ABI bindings, rendering passes, audio synthesis, and Windows 11 cross-compilation notes.
- [**Agent / Contributor Guide**](AGENTS.md) — Project isolation rules, commands, and conventions.

## License

[MIT](LICENSE)
