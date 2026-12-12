# Solaris Clash — Technical Architecture

## 1. Module Layout

```
solaris-clash/
├── src/
│   ├── main.lxl        # Entry point, CLI flags (--smoke-test, --screenshot, --no-audio), main loop
│   ├── sdl.lxl         # Cross-platform SDL3 FFI bindings, RAII App wrapper, VertexBatch
│   ├── audio.lxl       # Polyphonic procedural synth engine (SDL3 push-audio stream)
│   ├── math2d.lxl      # Vec2, Color (RGB/HSV), deterministic xorshift64* RNG
│   ├── font.lxl        # Glowing vector stroke font (zero external font files)
│   ├── grid.lxl        # Spring-mass reactive Solaris Gravity Grid
│   ├── game.lxl        # Simulation state machine, player, weapons, 5 enemies, waves, scoring
│   ├── render.lxl      # Multi-pass hardware 2D renderer (alpha backdrop + additive neon bloom)
│   └── test_core.lxl   # Unit & 600-frame integration test suite (run with LXL_CHECK=1)
├── scripts/
│   ├── setup-lexell.sh # Clones pinned Lexell commit into .toolchain/lexell & builds lxlc
│   ├── build.sh        # Builds Linux native binary (build/solaris-clash)
│   ├── build-win64.sh  # Cross-compiles Windows 11 x64 PE32+ binary (build/solaris-clash.exe)
│   └── test.sh         # Compiles and runs test_core.lxl under LXL_CHECK=1
└── docs/
    ├── PLAN.md         # Game design & milestone roadmap
    └── ARCHITECTURE.md # This document
```

---

## 2. Rendering Pipeline (`SDL_Renderer` + `SDL_RenderGeometry`)

Rather than managing separate SPIR-V (Vulkan) and DXIL (Direct3D 12) shader toolchains, Solaris Clash uses **SDL3's hardware-accelerated 2D Renderer** with batched `SDL_RenderGeometry` calls:

- SDL3 automatically selects **Direct3D 12 / 11** on Windows 11 and **Vulkan / OpenGL** on Linux.
- Every frame packs all triangles into two reusable `sdl.Batch` buffers (`[]i32`, where each `SDL_Vertex` is 8 IEEE 754 `float32` bit patterns: `x, y, r, g, b, a, u, v`).
- **Pass 1 (`SDL_BLENDMODE_BLEND`):** Semi-transparent panels, backdrops, and world dim overlays.
- **Pass 2 (`SDL_BLENDMODE_ADD`):** Starfield, warped Solaris Gravity Grid, feathered neon bloom lines (`glowLine` emits alpha-gradient outer bloom wings + bright hot core), ships, enemies, laser bolts, shockwaves, and particles.
- **Pass 3 (Unshaken UI):** Top HUD, title/pause/game-over cards, and custom glowing aim reticle rendered cleanly without screen shake.
- **Aspect-Fit Viewport:** Virtual `1280x720` world coordinates scale uniformly to any window size or HiDPI pixel density (`SDL_GetWindowSizeInPixels`), with inverse mapping (`screenToWorld`) for pixel-accurate mouse aiming.

---

## 3. Procedural Audio (`SDL_OpenAudioDeviceStream`)

Lexell is intentionally single-threaded per process (zero locks, zero data races). To match this cleanly without C audio callback threads:

- `sdl.initApp` opens a 44.1 kHz mono `SDL_AUDIO_F32` playback stream with a `NULL` callback.
- Each frame, `audio.Synth.pump` checks `SDL_GetAudioStreamQueued`; when queued audio drops below `6144` bytes (~35 ms), it mixes up to 20 active synth voices (sine, saw, square, triangle, white noise with frequency sweeps and power envelopes), applies a `tanh` soft limiter, and pushes 512 float32 samples via `SDL_PutAudioStreamData`.
- If no audio device is available (e.g., headless CI or muted container), `sdl.initApp` gracefully falls back to video-only mode.

---

## 4. Cross-Platform C ABI & Windows 11 (`--target win64`)

All `extern "SDL3"` calls use fixed-width C ABI types (`i32`, `u32`, `u64`, `byte`, `bool`, `ptr`, `&str`, `&[i32]`) and verified struct field offsets (`SDL_Event` = 128 B, `SDL_Vertex` = 32 B, `SDL_AudioSpec` = 12 B) that are identical across System V AMD64 (Linux) and Microsoft x64 (Windows 11).

When compiling with `lxlc --target win64 -O`:
- Lexell emits a standalone x86-64 PE32+ executable (`build/solaris-clash.exe`) with its runtime embedded and no MinGW/CRT DLL dependencies.
- `x64gen.normWinDllName("SDL3")` maps every `extern "SDL3"` symbol directly into the PE Import Address Table under `SDL3.dll`.
- Runtime imports verified via `objdump -p`: `KERNEL32.dll`, `WS2_32.dll`, and `SDL3.dll` only.

---

## 5. Memory Safety & Ownership

- Hot-path value types (`Vec2`, `Color`, `Bullet`, `Enemy`, `Particle`, `Gem`, `GridNode`) are `value record`s (inline copy types — zero heap indirection per entity).
- Entity removal uses O(1) swap-and-pop (`swap` + `pop`).
- OS/SDL3 resources (`App` holding window, renderer, audio stream, and `ffi.Mem` scratch buffers) are released deterministically via `drop()` when `main` exits.
- Both `scripts/test.sh` and `--smoke-test` run with `LXL_CHECK=1`, which traps with exit code `5` if any allocation remains live at process exit.
