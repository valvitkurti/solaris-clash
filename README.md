# Solaris Clash

A clean, fast-paced neon **360° space fighter** arcade shooter written in [**Lexell**](https://github.com/busterwood/lexell) with **SDL3** hardware-accelerated 2D geometry rendering and a pure-Lexell procedural synth audio engine.

Targets both **Linux x86-64** (`~200 KB` native ELF binary) and **Windows 11 x64** (`solaris-clash.exe` PE32+ cross-compiled directly from Linux via `lxlc --target win64`).

## Features

- **Classic 360° Arcade Feel:** Smooth rotation, responsive forward thrust with gentle damping, and crisp firing — zero key clutter, learn in two seconds.
- **Reactive Solaris Gravity Grid:** A calm indigo spring-mass lattice that ripples in cyan and gold when shots fire and enemies shatter.
- **Clean Neon Vector Graphics:** Feathered additive bloom lines, shockwaves, spark bursts, starfield backdrop, and custom vector typography (zero external image or font files).
- **Procedural Synth Audio:** Real-time retro sci-fi SFX synthesized in pure Lexell over `SDL_OpenAudioDeviceStream`.
- **3 Clear Enemy Types:**
  - **Drifters** (Cyan diamonds) — gentle weaving targets on Wave 1+
  - **Chasers** (Pink chevrons) — steady hunters introduced on Wave 2+
  - **Splitters** (Gold hexagons) — tough enemies introduced on Wave 3+ that split into 2 agile amber pieces when destroyed
- **Memory-Safe & Leak-Checked:** Verified under Lexell's `LXL_CHECK=1` allocator detector.

## Controls

| Action | Input |
|---|---|
| Rotate 360° | `←` / `→` Arrow keys or `A` / `D` |
| Fly forward | `↑` Arrow key or `W` (`↓` / `S` gently brakes) |
| Shoot | `Space` |
| Pause / Resume | `P` or `Esc` |
| Restart (from Pause / Game Over) | `R` or `Space` |
| Mute / Unmute Audio | `M` |
| Toggle Fullscreen | `F11` |

## Quick Start (Linux)

**Requirements:** `gcc`, `git`, and `libSDL3` (`sdl3` on Arch/Omarchy, `libsdl3-dev` on Ubuntu/Debian).

```bash
# 1. Bootstrap the project-local Lexell compiler into .toolchain/lexell
./scripts/setup-lexell.sh

# 2. Build the optimized Linux native binary
./scripts/build.sh

# 3. Play!
./build/solaris-clash
```

## Cross-Compiling for Windows 11 (x64)

```bash
./scripts/build-win64.sh
```

Produces `build/solaris-clash.exe` (PE32+ importing only `KERNEL32.dll`, `WS2_32.dll`, and `SDL3.dll`). Place the official x64 `SDL3.dll` from [libsdl-org/SDL Releases](https://github.com/libsdl-org/SDL/releases) next to `solaris-clash.exe` and run it on Windows 11.

## Running Tests

```bash
# Unit & 600-frame integration tests under Lexell's leak detector (LXL_CHECK=1)
./scripts/test.sh

# Live SDL3 window, renderer & audio smoke test (15 frames, zero leaks)
LXL_CHECK=1 ./build/solaris-clash --smoke-test
```

## Documentation

- [**Game Design & Development Plan**](docs/PLAN.md) — Vision, core loop, enemy roster, and roadmap (`v0.1` → `v1.0`).
- [**Technical Architecture**](docs/ARCHITECTURE.md) — Module layout, SDL3 C ABI bindings, rendering passes, audio synthesis, and Windows 11 cross-compilation notes.
- [**Agent / Contributor Guide**](AGENTS.md) — Project isolation rules, commands, and conventions.

## License

[MIT](LICENSE)
