# Solaris Clash — Game Design & Development Plan

## 1. Vision

**Solaris Clash** is a tight, tactile neon twin-stick arena shooter inspired by *Geometry Wars* and classic vector arcade cabinets, crafted in **Lexell** to showcase sub-second native compilation, deterministic zero-GC frame pacing, and tiny single-binary executables across Linux and Windows 11.

**Core Design Pillars:**
- **Immediate arcade feel:** Crisp ship acceleration, responsive aiming, zero-latency restarts, and never-dropped dash/nova inputs.
- **Fairness first:** Every enemy materializes through a 0.85s glowing warp portal at a safe distance (`>= 230px`) from the player; Lancers telegraph their charge with a laser sight.
- **Kinetic visual feedback:** Every shot, dash, enemy shatter, and Nova physically warps the reactive Solaris Gravity Grid and lights up the arena in additive neon bloom.
- **Self-contained portability:** Procedural vector typography, procedural geometry, and procedural synth audio — zero external asset packs, only `libSDL3.so` (Linux) or `SDL3.dll` (Windows 11).

---

## 2. Core Gameplay Loop

1. **Fly & Rotate 360°:** Pilot the Solaris Interceptor across a bounded `1280x720` neon arena (`W A S D`), rotating and aiming smoothly in any 360° angle with either **Mouse** or **`←` / `→` Arrows**.
2. **Destroy & Harvest:** Defeat escalating enemy waves (`Left Click` or `Space`) to spawn glowing **Solar Shards**. Flying close magnetizes shards to the ship, escalating the **Score Multiplier** (`x1` → `x32`).
3. **Evolve Weapons:** Higher multipliers dynamically upgrade the ship's plasma cannons:
   - `x1–x3` (**Tier 1**): Twin Cyan Plasma
   - `x4–x7` (**Tier 2**): Tri-Beam Solar Spread
   - `x8–x15` (**Tier 3**): Quad Nova Barrage
   - `x16+` (**Tier 4**): Solaris Overdrive (5-way golden plasma storm)
4. **Survive with Skill:** Use **Phase Dash** (`Shift`) for brief invulnerability and repositioning, or trigger a **Solar Nova** (`Right Click`/`E`) to clear emergencies and earn massive burst points.
5. **Milestones:** Extra Solar Nova every `15,000` points (max 5); Extra Ship every `40,000` points (max 5).

### Enemy Roster

| Archetype | Silhouette & Color | HP | Points | Behavior |
|---|---|---:|---:|---|
| **Drifter** | Cyan spinning diamond | 1 | 100 | Smooth sinusoidal weave toward player |
| **Seeker** | Hot magenta chevron | 1 | 150 | Fast aggressive pursuit along tight curves |
| **Splitter** | Solar gold hexagon | 2 | 250 | Splits into 3 agile amber **Shards** (75 pts each) when shot |
| **Lancer** | Emerald spear dart | 2 | 300 | Pauses, locks a pulsing laser sight, then dashes at high speed |
| **Singularity** | Ultraviolet gravity vortex | 6+ | 600 | Warps the Solaris Grid & pulls the player inward; drops 6 Solar Shards |

---

## 3. Development Roadmap

### Phase 1 — `v0.1` Playable Core (Completed)
- [x] Isolated project scaffold with local Lexell toolchain bootstrap (`scripts/setup-lexell.sh`)
- [x] Cross-platform SDL3 FFI bindings (`src/sdl.lxl`): window, hardware 2D renderer, batched `SDL_RenderGeometry`, events, HiDPI scaling, fullscreen toggle, push-audio stream
- [x] Feathered additive neon bloom rendering, custom vector font, and reactive spring-mass Solaris Gravity Grid
- [x] Procedural polyphonic synth SFX engine (`src/audio.lxl`)
- [x] Full gameplay loop: 5 enemy archetypes, telegraphed warp portals, 4 weapon tiers, Phase Dash, Solar Nova, combos, milestones, local high score (`scores.txt`)
- [x] Automated unit & 600-frame integration test suite verified under `LXL_CHECK=1`
- [x] Verified Linux native build (`build/solaris-clash`), live Wayland/PipeWire smoke test, and Windows 11 PE32+ cross-build (`build/solaris-clash.exe`)

### Phase 2 — `v0.2` Arcade Depth & Feel (Planned)
- [ ] **Twin-Stick Gamepad Support:** SDL3 gamepad bindings (left stick move, right stick aim & fire, triggers for Dash & Nova)
- [ ] **Wave Formations & Boss Encounters:** Choreographed ring/corner ambushes and a Wave 5 / Wave 10 multi-phase **Solaris Leviathan** boss
- [ ] **Adaptive Synth Soundtrack:** Optional procedural bassline/arpeggiator layer whose intensity scales with wave & multiplier
- [ ] **Pickup Power-Ups:** Temporary Overclock Shield, Homing Missiles, and Time-Slow Field drops
- [ ] **Local Top-10 Leaderboard:** Persistent high-score table with 3-letter arcade initials and wave/accuracy stats

### Phase 3 — `v0.3` Windows 11 Verification & Packaging (Planned)
- [ ] Bare-metal Windows 11 testing of `solaris-clash.exe` + `SDL3.dll` (input, HiDPI scaling, fullscreen, WASAPI audio latency)
- [ ] Automated Windows 11 release zip script bundling `solaris-clash.exe`, `SDL3.dll`, and `README.txt`
- [ ] Optional Windows GUI subsystem / icon metadata once supported by Lexell's PE writer

### Phase 4 — `v1.0` Polish & Distribution (Planned)
- [ ] Difficulty modes (`Standard`, `Overdrive`, `Zen`) and daily seeded challenge mode
- [ ] Accessibility options (reduced screen shake, colorblind-friendly enemy palettes, configurable auto-fire default)
- [ ] Tagged GitHub Releases with prebuilt Linux and Windows 11 archives
