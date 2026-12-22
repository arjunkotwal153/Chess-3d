<p align="center">
  <img src="media/hero-banner.svg" alt="Little Kingdom Chess — Made by Kamlesh Singh Kotwal" width="100%" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Made%20by-Kamlesh%20Singh%20Kotwal-2b7a8e?style=for-the-badge&logo=crown&logoColor=ffd966" alt="Made by Kamlesh Singh Kotwal" />
  <img src="https://img.shields.io/badge/Three.js-0.187-3f9fb5?style=for-the-badge&logo=threedotjs&logoColor=white" alt="Three.js" />
  <img src="https://img.shields.io/badge/WebGPU%20%7C%20WebGL2-TSL%20Shaders-2f6f6a?style=for-the-badge" alt="WebGPU / WebGL2" />
  <img src="https://img.shields.io/badge/Runs-100%25%20Locally-5b9e56?style=for-the-badge" alt="Runs 100% Locally" />
  <img src="https://img.shields.io/badge/Vite-8.3-646cff?style=for-the-badge&logo=vite&logoColor=white" alt="Vite" />
  <img src="https://img.shields.io/badge/Languages-6-d98a3c?style=for-the-badge" alt="6 Languages" />
</p>

<p align="center">
  <b>A hand-painted storybook 3D chess game on a floating meadow island — running completely locally in your browser with zero external websites or CDNs.</b>
</p>

<p align="center">
  <a href="#-quick-start-local-only">Quick Start</a> •
  <a href="#-animated-3d-kingdom-pieces">3D Pieces</a> •
  <a href="#-features">Features</a> •
  <a href="#-engine-architecture">Architecture</a> •
  <a href="#-controls">Controls</a> •
  <a href="README.zh-CN.md">中文文档</a>
</p>

<p align="center">
  <img src="media/divider.svg" alt="divider" width="100%" />
</p>

## Live Preview

<p align="center">
  <img src="media/cover.webp" alt="Little Kingdom Chess 3D Preview" width="92%" style="border-radius: 16px;" />
</p>

Every piece is a living storybook character that acts out its moves across a windswept grass board on a floating island. Captured pieces tumble down and burst into drifting petals — paired with synthesized Web Audio music, sound effects, and dynamic close-up camera choreography.

<p align="center">
  <img src="media/divider.svg" alt="divider" width="100%" />
</p>

## Animated 3D Kingdom Pieces

<p align="center">
  <img src="media/pieces-3d.svg" alt="Animated 3D Piece Archetypes" width="100%" />
</p>

| Piece | Character | Signature Move Animation |
| :--- | :--- | :--- |
| **Pawn** | Soldier | Marches forward and slashes with a rigid sword & shield |
| **Knight** | Pony Rider | Gallops and leaps high across pieces on a rigged quadruped |
| **Bishop** | Wizard | Channels arcane magic spells from his glowing staff |
| **Rook** | Siege Tower | Rolls on independent axle-mounted wheels and charges |
| **Queen** | Royal Mage | Casts a dazzling charm of floating hearts and stars |
| **King** | Monarch | Slams his sceptre down to unleash a ground shockwave |

<p align="center">
  <img src="media/divider.svg" alt="divider" width="100%" />
</p>

## Features

- **100% Local & Offline-Ready** — All 3D `.glb` models, textures, portraits, and fonts are bundled inside this repository. Opens directly on `localhost` with **no external redirects or third-party websites**.
- **Complete Chess Ruleset** — Castling, en passant, promotion picker, check, checkmate, stalemate, fifty-move rule, threefold repetition, and insufficient material detection.
- **Two Game Modes** — Battle the AI (`Easy`, `Normal`, `Hard` as Pale Blue, Deep Teal, or Random) or play **Two Players** locally with automatic board rotation.
- **Non-Blocking Web Worker AI** — Alpha-beta search runs in a background thread so animations stay silky smooth at all times.
- **Cinema & Atmosphere** — Dynamic close-up camera on captures/checks, wind-swayed TSL grass shaders reactive to up to 32 pieces, toon outlines, drifting petals, and procedural Web Audio SFX & music.
- **Quality of Life** — Undo moves, move history log with portraits, captured piece trays with material advantage, auto-save in `localStorage`, portrait mobile support, and **6 languages** (`EN`, `ZH`, `JA`, `PT`, `ES`, `RU`).

<p align="center">
  <img src="media/divider.svg" alt="divider" width="100%" />
</p>

## Quick Start (Local Only)

Requires **Node.js 20.19+** (or 22.12+).

### Option 1 — One-Click Windows Launcher
Double-click **`start-local.bat`** in the project folder. It installs dependencies if missing and launches the game straight in your browser on `localhost`.

### Option 2 — Terminal (`npm` or `pnpm`)
```bash
npm install
npm run dev        # starts local dev server and opens browser on localhost
```

### Production Static Build
```bash
npm run build      # outputs self-contained static site into dist/
npm run preview    # serves dist/ locally and opens browser
```

> **Tip:** Append `?lang=zh`, `?lang=ja`, `?lang=pt`, `?lang=es`, or `?lang=ru` to the local URL to launch directly in another language, or switch inside the in-game Menu.

<p align="center">
  <img src="media/divider.svg" alt="divider" width="100%" />
</p>

## Controls

| Action | Control |
| :--- | :--- |
| **Select / Move Piece** | Click a piece, then a flower (move) or red ring (capture) |
| **Orbit Camera** | Click and drag |
| **Zoom In / Out** | Scroll wheel or pinch |
| **Undo Move** | `U` or `Ctrl+Z` / `⌘+Z` |
| **Flip Board** | `F` |
| **Open Menu** | `Esc` |

<p align="center">
  <img src="media/divider.svg" alt="divider" width="100%" />
</p>

## Engine Architecture

<p align="center">
  <img src="media/architecture-flow.svg" alt="Local Engine Architecture Pipeline" width="100%" />
</p>

- **Three.js 0.187 (`WebGPURenderer`)** — Automatically falls back to WebGL 2 when WebGPU is unavailable; active backend is shown in the bottom-left corner.
- **TSL Node Shaders** — Custom sky, meadow island, mown-stripe lawn, and wind-animated interactive grass blades.
- **Toon Ink Rendering** — `MeshToonNodeMaterial` with a 3-step gradient map and `toonOutlinePass`.
- **Shared Rig Animation** — Humanoid pieces share a single skeleton-only animation GLB bound by bone name via `AnimationMixer`.
- **Procedural FX & Audio** — Petals, hearts, dust, spells, music, and SFX are generated in real time with zero extra image or audio downloads.

```text
index.html, style.css   page layout, HUD, branding & loading screen
start-local.bat         one-click Windows local launcher
src/
  main.js               UI, camera director, input, autosave & game loop
  stage.js              async move, capture & celebration choreography
  piece.js              character rigs, clips & held props
  world.js              floating island, lawn, grass shader & sky
  fx.js, audio.js       procedural particles & synthesized Web Audio
  chess.js              full chess rules & legal move generator
  ai.js, ai-worker.js   alpha-beta AI search in a Web Worker
  i18n.js, lang/        6-language translation dictionaries
public/                 local glTF models (meshopt + WebP), icons & font
art/                    Blender/Python asset pipeline scripts
sim/perft.mjs           move generator verification suite
tools/                  portrait generator & translation checker
media/                  animated 3D SVG assets & cover preview
```

### Verification Commands (No Browser Required)
```bash
npm run perft        # verify move generator against standard perft counts
npm run lang-check   # verify all 6 languages are complete & consistent
```

<p align="center">
  <img src="media/divider.svg" alt="divider" width="100%" />
</p>

## Branding & Credits

<p align="center">
  <b>Made by Kamlesh Singh Kotwal</b><br/>
  <sub>Local standalone edition — zero external links or redirects.</sub>
</p>

- **Branding & Local Build:** **Kamlesh Singh Kotwal**
- **License:** Released under the [MIT License](LICENSE).
- **Font:** Subset of [LXGW WenKai](https://github.com/lxgw/LxgwWenKai) under the SIL Open Font License 1.1.
