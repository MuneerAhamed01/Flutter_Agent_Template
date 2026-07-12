# Phase 2, Step 4 — Player Controller & Gameplay Foundation

> **Status:** Complete  
> **Reference:** [ADR 0005](../../decisions/0005-player-controller-platformer-movement.md)

## Objective

Transform the placeholder player into a reusable gameplay character foundation — state machine, configurable movement, gravity, jumping, ground detection, collision response, animation-ready architecture, and debug tools — without puzzle mechanics.

---

## Architecture Overview

```
InputRouter (keyboard, touch)
    ↓ InputIntent → PlayerInputSnapshot
PlaceholderPlayer
    ├── SpriteEntityVisual / RectangleEntityVisual
    ├── EntityHitbox
    ├── PlayerCharacterController  ← echo_app integration
    │       ↕ PlayerMovementSystem, PlayerStateMachine (echo_core)
    │       ↕ PlayerCollisionResolver, PlayerGroundSensor
    └── PlayerAnimationComponent → PlayerAnimationClip names
EchoWorld
    ├── environment: EnvironmentPlatform + SolidEntityHitbox
    ├── entities: PlaceholderPlayer
    └── debug: PlayerDebugOverlay (optional)
```

---

## echo_core (Pure Dart)

| File | Responsibility |
|------|----------------|
| `player_state.dart` | `PlayerState` enum |
| `player_input_snapshot.dart` | Normalized input for movement |
| `player_motion_state.dart` | Velocity, grounded, facing |
| `player_movement_config.dart` | Tunable movement parameters |
| `player_collision_contact.dart` | Ground/wall/ceiling flags |
| `player_state_machine.dart` | Explicit state transitions |
| `player_movement_system.dart` | Velocity integration + collision response |
| `player_animation_clip.dart` | Clip name constants for future sprites |

---

## echo_app (Flame Integration)

| File | Responsibility |
|------|----------------|
| `player/player_character_controller.dart` | Main controller component |
| `player/player_collision_resolver.dart` | Axis-separated AABB resolution |
| `player/player_ground_sensor.dart` | Downward raycast ground probe |
| `player/player_animation_component.dart` | State → clip mapping, facing |
| `player/player_debug_overlay.dart` | Hitbox, velocity, state overlays |
| `player/player_debug_config.dart` | Debug toggle configuration |
| `entities/environment_platform.dart` | Test static geometry |
| `entities/components/solid_entity_hitbox.dart` | Solid collider marker |

---

## State Machine

| State | Entry condition |
|-------|-----------------|
| `idle` | Grounded, no horizontal input, not in landing |
| `walking` | Grounded, horizontal input, run not held |
| `running` | Grounded, horizontal input, run held |
| `jump` | Airborne, upward velocity |
| `falling` | Airborne, downward/zero vertical velocity |
| `landing` | First grounded frame after air (`justLanded`) |

Future states (climbing, pushing, swimming, dead) add enum values and branches in `PlayerStateMachine.update()`.

---

## Movement Model

1. Read `PlayerInputSnapshot` from `InputRouter`
2. `PlayerMovementSystem.integrate()` — acceleration, jump, gravity, terminal velocity
3. `PlayerCollisionResolver.resolve()` — axis-separated movement against solids
4. `PlayerMovementSystem.applyCollisionResponse()` — zero blocked velocities
5. `PlayerGroundSensor.probe()` — confirm grounded via raycast
6. `PlayerStateMachine.update()` — derive animation/gameplay state

---

## Input

| Action | Keys |
|--------|------|
| Move left | A, Left |
| Move right | D, Right |
| Jump | Space, W, Up (edge-triggered) |
| Run | Shift |
| Move (touch) | Horizontal drag |

---

## Collision Strategy

- Player: `EntityHitbox` (passive, non-solid)
- Environment: `SolidEntityHitbox` on `EnvironmentPlatform`
- Resolution: horizontal pass, then vertical pass
- Contact flags drive velocity correction and grounded state

---

## Puzzle Integration Surface

Puzzle mechanics **must not** modify `PlayerCharacterController` internals.

Query via `PlaceholderPlayer`:

```dart
player.controller?.currentState   // PlayerState
player.controller?.motion         // PlayerMotionState
player.isGrounded                 // bool
player.state                      // PlayerState shorthand
```

Future interactors listen for proximity or collision with `interactive` layer objects without changing player code.

---

## Debug

`PlayerDebugConfig.prototype()` enables overlays on the debug layer:

- Hitbox outline
- Ground probe ray
- Velocity vector
- State label + velocity text
- Camera dead zone rectangle

Tests use `PlayerDebugConfig.disabled`.

---

## Removed

| File | Reason |
|------|--------|
| `player_movement_component.dart` | Replaced by `PlayerCharacterController` |

---

## Verification

```bash
melos bootstrap
melos run analyze
melos run test
cd packages/echo_app && fvm flutter run
```

**Expected:** Player spawns on ground; WASD/arrows move; Space jumps; Shift runs; camera dead-zone follows; debug overlays visible in dev.

---

## Step 5 Recommendations

1. Replace `EnvironmentPlatform` hand-placement with Tiled collision layers
2. Map Tiled objects to `SolidEntityHitbox` in `environment` layer
3. Expand world bounds beyond single viewport for room transitions
4. Wire sprite-sheet animations to `PlayerAnimationClip` names
5. Add coyote time and jump buffer if level design requires it
