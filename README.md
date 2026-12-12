# Solaris Clash

A fast, effortless neon arena shooter written in [**Lexell**](https://github.com/busterwood/lexell) with **SDL3** hardware-accelerated 2D geometry rendering and a pure-Lexell procedural synth audio engine.

Targets both **Linux x86-64** (`~205 KB` native ELF binary) and **Windows 11 x64** (`solaris-clash.exe` PE32+ cross-compiled directly from Linux via `lxlc --target win64`).

## Screenshots

### Gameplay
![Solaris Clash Gameplay](docs/screenshots/gameplay.png)

### Title Screen
![Solaris Clash Title Screen](docs/screenshots/title.png)

## Features

- **Effortless Auto-Fire & Smart Auto-Aim:** Fly smoothly with **Arrows** or **`W A S D`** while your ship automatically rotates 360° toward the nearest enemy and fires continuously. Move the **Mouse** anytime to aim manually in 360°; pressing any Arrow key smoothly returns to auto-aim.
- **Dash Through Danger:** Tap **`Space`** (or **Left Click**) for an invulnerable Phase Dash with a glowing cyan afterimage trail.
- **Shards & Shot Upgrades:** Enemies drop glowing magnetized **Shards** that raise your score multiplier — unlocking **Twin Shot at `×5`** and **Triple Shot at `×15`**.
- **Reactive Solaris Gravity Grid:** A calm indigo spring-mass lattice that ripples in cyan and gold when shots fire, ships dash, or enemies shatter.
- **Clean Neon Vector Graphics & Synth Audio:** Feathered additive bloom lines, shockwaves, spark trails, custom vector HUD typography, and real-time retro synth SFX (`SDL_OpenAudioDeviceStream`) — zero external image, font, or sound files.
- **Memory-Safe & Leak-Checked:** Verified under Lexell's `LXL_CHECK=1` allocator detector.

## Controls

| Action | Input |
|---|---|
| Move | `Arrows` or `W A S D` |
| Dash / Start / Play Again | `Space` or `Left Click` |
| Aim | Automatic (move **Mouse** to aim by hand; **Arrows** return to auto-aim) |
| Pause / Resume | `P` or `Esc` |
| Restart (from Pause) | `R` |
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

# 4. (Optional) Install into your Linux / Omarchy App Launcher (Games category)
./scripts/install-desktop.sh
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
