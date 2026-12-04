# Freedom Knight — Story Mode: Phase 1

**Status: visual design and standalone implementation foundation. Full gameplay integration is pending.**

## Objective and process

The first phase defines the narrative of the Kingdom of Harmony and divides the opening chapter into four stages. Each stage was planned with three visual mockups: narrative, gameplay and completion. The design establishes a medieval aesthetic with parchment and purple banners, mobile controls, health, objectives, stars and rewards. A final temporary screen indicates future expansion.

## Stage 1-1 — Reconocimiento

**Narrative:** El Inicio del Conflicto: the Kingdom of Harmony has lived in peace through music, but a mysterious dissonance threatens its balance. The knight and allies must discover its origin.

**Gameplay concept:** Open grassy area, three guards, mobile joystick, attack and guard controls, health hearts and objectives panel.

**Objectives:** Derrota a todos los guardias (3 targets); Avanza hacia el campamento.

**Completion concept:** three-star maximum, retry/continue, maximum planned reward of 50 coins and 1 gem.

Visual references prepared separately: `prototype/assets/stage-1-1-narrative.webp`, `prototype/assets/stage-1-1-gameplay.webp`, `prototype/assets/stage-1-1-results.webp`.

## Stage 1-2 — Camino al Campamento

**Narrative:** After repelling the first attack, the knight follows the intruders' trail to a forest camp to discover information about the dissonance.

**Gameplay concept:** Forest path, fences, five guards, a tent and a preview of the next stage.

**Objectives:** Derrota a todos los enemigos (5 targets); Llega al campamento.

**Completion concept:** three-star maximum, retry/continue, maximum planned reward of 75 coins and 2 gems.

Visual references prepared separately: `prototype/assets/stage-1-2-narrative.webp`, `prototype/assets/stage-1-2-gameplay.webp`, `prototype/assets/stage-1-2-results.webp`.

## Stage 1-3 — El Centro del Campamento

**Narrative:** The knight reaches the enemy camp, where a commander coordinates the troops. The knight must confront them and discover their plans.

**Gameplay concept:** Campfire, tents, watchtowers, guards and a stronger commander. Only the commander counts toward the combat objective.

**Objectives:** Derrota al comandante (1 target); Libera el camino hacia la salida.

**Completion concept:** three-star maximum, retry/continue, maximum planned reward of 100 coins and 3 gems.

Visual references prepared separately: `prototype/assets/stage-1-3-narrative.webp`, `prototype/assets/stage-1-3-gameplay.webp`, `prototype/assets/stage-1-3-results.webp`.

## Stage 1-4 — La Ruta de Escape

**Narrative:** After the commander falls, the knight uses the confusion to escape with the information discovered, while enemies regroup to stop the escape.

**Gameplay concept:** Forest at dusk, bridge, river, seven enemies including guards and magical enemies. The result design previews Ancient Ruins (Stage 1-5), not implemented in this phase.

**Objectives:** Derrota a todos los enemigos (7 targets); Llega al punto de huida.

**Completion concept:** three-star maximum, retry/continue, maximum planned reward of 150 coins and 5 gems.

Visual references prepared separately: `prototype/assets/stage-1-4-narrative.webp`, `prototype/assets/stage-1-4-gameplay.webp`, `prototype/assets/stage-1-4-results.webp`.

## Temporary ending

The chapter ends after Stage 1-4 with “¡Más etapas próximamente!”. The planned visual reference is `prototype/assets/coming-soon.webp`.

## Progression foundation

Narrative → simulated gameplay → results → next narrative → temporary ending.

- At least one of two objectives (50%) must be complete to advance.
- Proposed grading: one star for one completed objective; two if the destination is complete with partial combat progress; three for both objectives.
- Pause/resume and exit are available in the narrative, simulation and results; retry resets objective counters.
- Rewards are design targets only; no currency is granted, and progress is not persisted.

## Prototype

Open `prototype/project.godot` independently in Godot 4 and press F5. It provides controls for simulated combat and destination events. It does not modify the existing game. The 13 mockup files are prepared in the separate delivery package, but are not included in this commit; the prototype displays a text fallback if they are absent. Copy the supplied WebP assets into `prototype/assets/` to enable previews. Source has not been run in Godot in this environment.

## Next steps

Connect the existing story menu, real enemy defeat signals and destination areas; build actual maps, interactive mobile controls, health and game-over handling; add inventory, reward protection, saved progress and Android testing. No updated APK is included.
