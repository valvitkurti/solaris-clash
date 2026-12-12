# Solaris Clash — Game Design & Development Plan

## 1. Vision

**Solaris Clash** is a clean, effortless neon arena shooter written in **Lexell**, combining our crisp feathered-bloom Solaris Gravity Grid graphics with ultra-intuitive arcade controls: move with Arrows/WASD, dash with Space, and let the ship auto-aim and fire automatically (or move the mouse to aim by hand anytime).

**Core Design Pillars:**
- **Zero-friction controls:** `Arrows` / `WASD` to move, `Space` (or Click) to Dash, and automatic firing + smart 360° auto-aim (with instant optional mouse aim).
- **Clean readability:** Calm background grid, minimalist HUD (`SCORE` + `×MULT`, `WAVE`, diamond shields, `BEST`), and 3 unmistakable enemy archetypes.
- **Fairness first:** Enemies warp in through glowing portals at a safe distance (`>= 250px`), and taking a hit pushes nearby threats back with brief shield invulnerability.
- **Self-contained portability:** Procedural vector font, procedural geometry, and procedural synth audio — only `libSDL3.so` (Linux) or `SDL3.dll` (Windows 11).

---

## 2. Core Gameplay Loop

1. **Move & Dodge:** Glide smoothly around the `1280x720` neon arena (`Arrows` or `WASD`) and **Dash** (`Space` or Click) safely through danger.
2. **Auto-Blast & Harvest Shards:** Your ship automatically rotates 360° toward the nearest enemy and fires (move the **Mouse** to override aim manually; press any **Arrow** key to return to auto-aim). Grab glowing **Shards** dropped by defeated enemies to climb the multiplier:
   - `×1–×4`: Single Plasma
   - `×5–×14`: **Twin Shot**
   - `×15+`: **Triple Shot**
3. **Survive Waves:** Earn extra shield lives at score milestones (`15,000` pts, up to 5) and chase your persisted local high score (`scores.txt`).

### Enemy Roster

| Archetype | Silhouette & Color | HP | Base Points | Behavior |
|---|---|---:|---:|---|
| **Drifter** | Cyan spinning diamond | 1 | 100 | Gentle sinusoidal weave (Wave 1+) |
| **Chaser** | Hot pink chevron | 1 | 150 | Fast pursuit toward player (Wave 2+) |
| **Splitter** | Solar gold hexagon | 2 | 250 | Splits into 2 nimble amber **Shards** (75 pts each) on destruction (Wave 3+) |

---

## 3. Development Roadmap

### Phase 1 — `v0.1` Clean Playable Core (Completed)
- [x] Isolated project scaffold with local Lexell toolchain bootstrap (`scripts/setup-lexell.sh`)
- [x] Cross-platform SDL3 FFI bindings (`src/sdl.lxl`): window, hardware 2D renderer, batched `SDL_RenderGeometry`, HiDPI scaling, fullscreen toggle, push-audio stream
- [x] Feathered additive neon bloom, custom vector font, and reactive Solaris Gravity Grid
- [x] Procedural polyphonic synth SFX engine (`src/audio.lxl`)
- [x] Effortless controls: `Arrows`/`WASD` movement, automatic 360° auto-aim + auto-fire, seamless optional mouse manual aim, `Space`/Click Phase Dash, and Shard multiplier upgrades (`×5` Twin, `×15` Triple)
- [x] Automated unit & 600-frame integration test suite verified under `LXL_CHECK=1`
- [x] Verified Linux native build (`build/solaris-clash`), live desktop smoke test, Windows 11 PE32+ cross-build (`build/solaris-clash.exe`), and in-game screenshots in `README.md`

### Phase 2 — `v0.2` Optional Depth Without Clutter (Planned)
- [ ] **Gamepad Support:** Left stick move + right stick manual aim + button/trigger dash
- [ ] **Wave Milestone Boss:** Clean geometric mini-boss every 5 waves
- [ ] **Local Top-5 High Score Table** on the Game Over screen

### Phase 3 — `v0.3` Windows 11 Packaging (Planned)
- [ ] Bare-metal Windows 11 testing of `solaris-clash.exe` + `SDL3.dll`
- [ ] Automated Windows 11 release zip script bundling `solaris-clash.exe` + `SDL3.dll`

### Phase 4 — `v1.0` Release Polish (Planned)
- [ ] Subtle optional synth ambient pulse & accessibility toggle for reduced screen shake
- [ ] Tagged GitHub Releases with prebuilt Linux and Windows 11 packages
