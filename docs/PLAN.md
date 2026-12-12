# Solaris Clash — Game Design & Development Plan

## 1. Vision

**Solaris Clash** is a clean, immediate neon **360° space fighter** arcade shooter written in **Lexell**, designed around effortless 3-key controls, crisp readability, deterministic zero-GC frame pacing, and tiny native binaries for Linux and Windows 11.

**Core Design Pillars:**
- **Zero-friction controls:** Rotate (`←`/`→` or `A`/`D`), Fly (`↑` or `W`), Shoot (`Space`). No mouse-vs-keyboard split, no extra cooldown buttons to remember.
- **Clean readability:** Calm background grid, minimalist 4-item HUD (`SCORE`, `BEST`, `WAVE`, `SHIPS`), and distinct silhouettes for every enemy.
- **Fairness first:** Enemies spawn through glowing warp portals well away from the ship (`>= 250px`), and taking a hit pushes nearby threats back with brief shield invulnerability.
- **Self-contained portability:** Procedural vector font, procedural geometry, and procedural synth audio — only `libSDL3.so` (Linux) or `SDL3.dll` (Windows 11).

---

## 2. Core Gameplay Loop

1. **Rotate & Fly:** Smoothly turn your ship 360° and thrust across the bounded `1280x720` neon arena with gentle arcade damping.
2. **Clear Waves:** Shoot incoming enemies to score points and advance to faster waves.
3. **Earn Extra Ships:** Gain an extra life every `5,000` points (up to 5 ships) and chase your persisted local high score (`scores.txt`).

### Enemy Roster

| Archetype | Silhouette & Color | HP | Points | Behavior |
|---|---|---:|---:|---|
| **Drifter** | Cyan spinning diamond | 1 | 100 | Gentle sinusoidal weave (Wave 1+) |
| **Chaser** | Hot pink chevron | 1 | 150 | Steady pursuit toward player (Wave 2+) |
| **Splitter** | Solar gold hexagon | 2 | 250 | Splits into 2 nimble amber **Shards** (75 pts each) on destruction (Wave 3+) |

---

## 3. Development Roadmap

### Phase 1 — `v0.1` Clean Playable Core (Completed)
- [x] Isolated project scaffold with local Lexell toolchain bootstrap (`scripts/setup-lexell.sh`)
- [x] Cross-platform SDL3 FFI bindings (`src/sdl.lxl`): window, hardware 2D renderer, batched `SDL_RenderGeometry`, HiDPI scaling, fullscreen toggle, push-audio stream
- [x] Feathered additive neon bloom, custom vector font, and reactive Solaris Gravity Grid
- [x] Procedural polyphonic synth SFX engine (`src/audio.lxl`)
- [x] Streamlined Classic 360° Space Fighter controls (`Rotate`, `Fly`, `Shoot`), 3 clear enemy types, Score/Best/Wave/Lives HUD, local high score persistence
- [x] Automated unit & 600-frame integration test suite verified under `LXL_CHECK=1`
- [x] Verified Linux native build (`build/solaris-clash`), live desktop smoke test, and Windows 11 PE32+ cross-build (`build/solaris-clash.exe`)

### Phase 2 — `v0.2` Optional Depth Without Clutter (Planned)
- [ ] **Gamepad Support:** Left stick / D-pad rotate + trigger thrust + A button shoot
- [ ] **Optional Power-Up Orbs:** Simple glowing arena pickups (e.g., temporary Rapid Fire or Shield Bubble — zero extra buttons required!)
- [ ] **Wave Milestone Boss:** Clean geometric mini-boss every 5 waves
- [ ] **Local Top-5 High Score Table** on the Game Over screen

### Phase 3 — `v0.3` Windows 11 Packaging (Planned)
- [ ] Bare-metal Windows 11 testing of `solaris-clash.exe` + `SDL3.dll`
- [ ] Automated Windows 11 release zip script bundling `solaris-clash.exe` + `SDL3.dll`

### Phase 4 — `v1.0` Release Polish (Planned)
- [ ] Subtle optional synth ambient pulse & accessibility toggle for reduced screen shake
- [ ] Tagged GitHub Releases with prebuilt Linux and Windows 11 packages
