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

## Download & Play (Recommended — No Compiler Setup)

Grab the latest prebuilt archive from [**GitHub Releases**](https://github.com/valvitkurti/solaris-clash/releases):

### Windows 11 (x64)
1. Download **`solaris-clash-<version>-win64.zip`**.
2. Extract it anywhere — official x64 **`SDL3.dll`** is already bundled inside.
3. Double-click **`solaris-clash.exe`**.

### Linux (x86-64)
1. Make sure the **SDL3** runtime library (`libSDL3.so.0`) is installed:
   - **Arch / Omarchy:** `sudo pacman -S sdl3`
   - **Ubuntu 25.10+ / Debian Trixie+:** `sudo apt install libsdl3-0`
   - **Fedora:** `sudo dnf install SDL3`
2. Download and extract **`solaris-clash-<version>-linux-x86_64.tar.gz`**.
3. Run **`./solaris-clash`** (or **`./install-desktop.sh`** to add Solaris Clash with its icon to your App Launcher).

## Build from Source (Linux x86-64)

Building from source requires **Linux x86-64**, `git`, `gcc`, and `libSDL3.so.0`. You do **not** need Lexell pre-installed — `./scripts/build.sh` automatically clones and bootstraps the pinned Lexell compiler into `.toolchain/lexell` on first run (~1 minute; subsequent rebuilds take ~0.1s).

```bash
# 1. Build the optimized Linux native binary (auto-bootstraps Lexell on first run)
./scripts/build.sh

# 2. Play!
./build/solaris-clash

# 3. (Optional) Install into your Linux / Omarchy App Launcher (Games category)
./scripts/install-desktop.sh
```

## Cross-Compiling & Packaging for Windows 11 (x64)

From Linux x86-64:

```bash
# Produces build/solaris-clash.exe (PE32+ importing KERNEL32.dll, WS2_32.dll, and SDL3.dll)
./scripts/build-win64.sh

# Package both Linux & Windows release archives into dist/
./scripts/package-release.sh --version v0.1.0 --sdl3-dll /path/to/SDL3.dll
```

When running a locally cross-compiled `build/solaris-clash.exe` on Windows 11, place the official x64 `SDL3.dll` from [libsdl-org/SDL Releases](https://github.com/libsdl-org/SDL/releases) next to it. Tagging a release (`v*`) automatically publishes both archives (with `SDL3.dll` bundled and SHA-256 verified) via [`.github/workflows/release.yml`](.github/workflows/release.yml).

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
