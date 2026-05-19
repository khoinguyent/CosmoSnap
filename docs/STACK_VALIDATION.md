# CosmoSnap — Stack & Structure Validation (May 2026)

## Product alignment

| Source | Intent |
|--------|--------|
| `Project.MD` | Branding: gamified star-connecting adventure for ages 8–15; sci-fi HUD / quest themes |
| `blueprint.MD` | Implementation: Flutter 2D canvas game, offline-first, feature-first `lib/` layout |

**Working title:** CosmoSnap: The Lost Constellation (package name: `cosmosnap`).

## Validated tech stack

| Layer | Blueprint | Validated choice | Notes |
|-------|-----------|------------------|-------|
| Framework | Flutter | **Keep** | Single codebase, strong 2D performance on phones and tablets |
| Rendering | CustomPainter | **Keep** | Right-sized for connect-the-dots; avoids Flame bundle weight |
| State | Riverpod | **Keep** | `flutter_riverpod` — compile-safe, fits level + profile state |
| Storage | Hive / Isar | **`hive_ce` + `hive_ce_flutter`** | Original `hive` / `hive_flutter` are poorly maintained; CE is the active fork |
| Audio | audioplayers | **Keep** | Standard choice for short UI SFX |
| Animations | AnimationController | **Keep** (next phase) | Outline reveal on solve can use native controllers |
| Fonts | google_fonts | **Keep** | Orbitron + Plus Jakarta Sans per blueprint |

### Explicitly not in v1

- **Flame** — unnecessary for 2D vector gameplay
- **Backend / Firebase** — blueprint targets offline progress; add later if accounts or leaderboards are needed
- **Isar** — viable alternative to Hive CE; deferred to avoid two persistence layers

## Validated folder structure

Blueprint feature-first layout is **approved** with one addition:

- `lib/core/storage/` — Hive initialization and profile repository (keeps providers thin)

All other paths match the blueprint (`models/`, `providers/`, `views/`, `views/widgets/`).

## Coordinate system

Constellation star positions use **relative coordinates (0.0–1.0)** so layouts scale across iPhone and iPad — enforced in `StarPoint` and `LevelCatalog`.

## Scaffold status

Initial commit includes:

- Flutter project (`cosmosnap`, iOS + Android)
- Models, providers, screens, `StarCanvasPainter`
- Sample levels (Ursa Major, Leo)
- Hive profile persistence
- Placeholder asset directories for audio and constellation art

Next implementation steps: real SFX assets, constellation artwork, level select UI, solve animations, and expanded quiz content.
