# Phase 2, Step 3 — Complete Reference

> **Purpose:** Single source of truth for everything delivered in Step 3, what was explicitly excluded, and what Step 4 prep added afterward. Read this before starting Step 4 to avoid scope confusion.

---

## Step 3 Objective (Original)

Transform the empty `EchoWorld` into a **structured runtime hierarchy** for future gameplay — **without implementing gameplay** (no movement, input, physics, collision, puzzles).

Step 3 delivered **architecture only**: layers, entity foundation, static placeholder player, basic camera follow hook, bootstrap-driven world init.

---

## What Step 3 Delivered

### 1. Layered `EchoWorld`

`EchoWorld` is the root runtime container. All objects are added to a **layer**, never directly to the world root.

| Layer | `WorldLayerKind` | Priority | Future contents |
|-------|------------------|----------|-----------------|
| Background | `background` | 0 | Parallax, sky |
| Environment | `environment` | 10 | Terrain, static decor |
| Interactive | `interactive` | 20 | Switches, doors, triggers |
| Entities | `entities` | 30 | Player, NPCs, platforms |
| Effects | `effects` | 40 | Particles, VFX |
| Foreground | `foreground` | 50 | Occluders in front of player |
| Debug | `debug` | 100 | Hitbox overlays, labels |

**API:**
- `world.addToLayer(kind, component)` — add to the correct layer
- `world.layer(kind)` — get layer container
- `world.buildRuntime(context)` — called by bootstrap (not constructor)

### 2. Entity Foundation

| File | Responsibility |
|------|----------------|
| `entities/echo_entity.dart` | Thin `PositionComponent` base (`id`, `EntityRole`) |
| `entities/entity_role.dart` | Enum: player, npc, platform, creature, interactive |
| `entities/camera_target.dart` | Mixin — marks followable entities |
| `entities/components/entity_visual.dart` | Abstract visual (composition) |
| `entities/components/rectangle_entity_visual.dart` | Geometric placeholder renderer |
| `entities/components/sprite_entity_visual.dart` | Sprite renderer (asset pipeline ready) |
| `entities/player/placeholder_player.dart` | First runtime entity |

**Design rules:**
- No deep inheritance — behaviour via child components
- Visuals swappable without changing entity class
- Domain logic stays in `echo_core` (none added yet)

### 3. Placeholder Player (Step 3 version)

Originally **static only**:
- Spawned at viewport center (640, 360)
- Cyan rectangle via `RectangleEntityVisual`
- No movement, input, physics, or hitbox

### 4. Camera Integration (Step 3 version)

Originally **basic follow only**:
- `EchoCameraController.followTarget()` called after world init
- Used Flame `FollowBehavior` (instant lock-on)
- No dead zones, smoothing, or world bounds

### 5. World Initialization Flow

```
EchoGame.onLoad()
  → super.onLoad()           # Flame loads world + camera shell
  → GameBootstrap.run()
      1. InitializeAssetsTask    # asset categories
      2. ConfigureCameraTask     # viewfinder defaults
      3. InitializeWorldTask
           → EchoWorldInitializer.initialize()
               → EchoWorld.buildRuntime()   # layers + player
               → EchoCameraController.followTarget(player)
```

**Key rule:** Constructors do not build the world. Bootstrap owns startup order.

### 6. Asset Paths (`echo_core`)

| Constant | Value |
|----------|-------|
| `AssetPaths.playerPlaceholder` | `player/placeholder.png` |
| `AssetPaths.image(relative)` | Resolves under `assets/images/` |

Step 3 registered the path constant only — no image file was required yet.

### 7. Documentation & ADR

| Doc | Content |
|-----|---------|
| `docs/decisions/0004-world-layers-entity-architecture.md` | Layer + entity ADR |
| `docs/features/foundation/PHASE_2_STEP_3.md` | Step 3 implementation guide |
| `docs/state/CURRENT_STATE.md` | Living project state |

---

## Step 3 File Inventory

### Created in Step 3

```
packages/echo_app/lib/game/
├── world/
│   ├── echo_world.dart
│   ├── echo_world_initializer.dart
│   ├── world_layer.dart
│   └── world_layer_kind.dart
├── entities/
│   ├── echo_entity.dart
│   ├── entity_role.dart
│   ├── camera_target.dart
│   ├── components/
│   │   ├── entity_visual.dart
│   │   ├── rectangle_entity_visual.dart
│   │   └── sprite_entity_visual.dart
│   └── player/
│       └── placeholder_player.dart
└── camera/
    └── echo_camera_controller.dart

packages/echo_core/lib/src/assets/asset_paths.dart  (extended)
```

### Modified in Step 3

```
packages/echo_app/lib/game/bootstrap/tasks/initialize_world_task.dart
packages/echo_app/test/unit/game/world/echo_world_test.dart
packages/echo_core/test/unit/asset_paths_test.dart
```

---

## What Step 3 Explicitly Did NOT Include

| Excluded | Belongs to |
|----------|------------|
| Player movement | Step 4 |
| Keyboard / touch input | Step 4 |
| Physics engine | Later phase |
| Collision detection / response | Step 4+ |
| Puzzle mechanics | Later phase |
| Tile maps / level loading | Later phase |
| Audio playback | Later phase |
| UI overlays / menus | Later phase |
| Save system | Later phase |
| Camera dead zones / smoothing | Step 4 prep |
| Sprite asset file | Step 4 prep |

---

## Runtime Hierarchy (After Step 3)

```
EchoWorld
├── WorldLayer (background)
├── WorldLayer (environment)
├── WorldLayer (interactive)
├── WorldLayer (entities)
│   └── PlaceholderPlayer          [static in pure Step 3]
│       └── RectangleEntityVisual    [cyan 32×48 rect]
├── WorldLayer (effects)
├── WorldLayer (foreground)
└── WorldLayer (debug)
```

---

## Step 4 Prep (Added After Step 3)

The recommendations from the Step 3 final report were implemented as **Step 4 foundation** — this is **not** part of the original Step 3 scope, but builds directly on it.

### What was added

| System | Files | Purpose |
|--------|-------|---------|
| **Input** | `input/input_intent.dart`, `input/input_router.dart` | Emits normalized intent; never mutates entities |
| **Movement** | `entities/components/player_movement_component.dart` | Applies intent to player position (no physics) |
| **Camera dead zones** | `camera/echo_camera_follow_config.dart`, `camera/behaviors/dead_zone_follow_behavior.dart` | Platformer-style scroll + bounds |
| **Sprite asset** | `assets/images/player/placeholder.png` | Loaded via `ImageAssetLoader` |
| **Hitbox prep** | `entities/components/entity_hitbox.dart` | Passive `RectangleHitbox` on player |
| **Collision detection** | `EchoGame` + `HasCollisionDetection` | Enables future collision systems |

### Hierarchy after Step 4 prep

```
EchoGame
├── InputRouter                      [keyboard + drag → InputIntent]
├── CameraComponent
│   └── Viewfinder
│       └── DeadZoneFollowBehavior   [replaces instant FollowBehavior]
└── EchoWorld
    └── WorldLayer (entities)
        └── PlaceholderPlayer
            ├── SpriteEntityVisual   [or RectangleEntityVisual fallback]
            ├── EntityHitbox
            └── PlayerMovementComponent
```

### Bootstrap change

`InitializeAssetsTask` now registers `AssetPaths.playerPlaceholder` before `loadAll()`.

### Camera change

`EchoCameraController.followTarget()` now uses:
- `DeadZoneFollowBehavior` (160×90 dead zone, 480 px/s max speed)
- `EchoCameraFollowConfig.prototype()` world bounds (1280×720)
- Snap to target on start

---

## Layer Discipline (Rules for All Future Work)

| Object type | Layer |
|-------------|-------|
| Player, NPCs, creatures, moving platforms | `entities` |
| Switches, doors, puzzle triggers | `interactive` |
| Terrain, static scenery | `environment` |
| Particles, screen effects | `effects` |
| Vines, foreground pillars | `foreground` |
| Parallax, sky | `background` |
| Debug hitbox overlays | `debug` |

**Never** add gameplay objects directly to `EchoWorld` root.

---

## How to Add New Entities (Step 4+)

1. Create class extending `EchoEntity` (or compose on `PositionComponent`)
2. Set `id` and `EntityRole`
3. In `onLoad`, add child components:
   - `EntityVisual` (sprite or rectangle)
   - `EntityHitbox` (if collidable)
   - Behaviour components (movement, AI, etc.)
4. Spawn via `world.addToLayer(correctKind, entity)`
5. If camera should follow, apply `CameraTarget` mixin

---

## Verification Commands

```bash
melos bootstrap
melos run analyze
melos run test
cd packages/echo_app && fvm flutter run
```

**Expected on launch:**
- Cyan player sprite (or rectangle fallback) at screen center
- Arrow keys / WASD move the player
- Drag on screen moves player horizontally or vertically
- Camera stays still until player nears dead-zone edge

---

## Step 3 vs Step 4 Boundary

| Topic | Step 3 (done) | Step 4 prep (done) | Step 4 (next) |
|-------|---------------|--------------------|---------------|
| World layers | ✅ | — | — |
| Entity base | ✅ | — | — |
| Static player | ✅ | — | — |
| Input routing | — | ✅ basic | polish, gamepad |
| Movement | — | ✅ direct | acceleration, gravity |
| Camera follow | ✅ instant | ✅ dead zone | cinematic, rooms |
| Sprite loading | path only | ✅ file + load | animation |
| Hitbox | — | ✅ passive | collision response |
| Physics | — | — | gravity, platforms |

---

## Related Docs

- [PHASE_2_STEP_3.md](PHASE_2_STEP_3.md) — original step guide
- [PHASE_2_STEP_2.md](PHASE_2_STEP_2.md) — bootstrap foundation
- [../../decisions/0004-world-layers-entity-architecture.md](../../decisions/0004-world-layers-entity-architecture.md)
- [../../state/CURRENT_STATE.md](../../state/CURRENT_STATE.md)
