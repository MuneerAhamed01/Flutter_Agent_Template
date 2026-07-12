# ADR 0005: Player Controller and Platformer Movement

**Status:** Accepted  
**Date:** 2026-07-12  
**Phase:** 2 — Foundation (Step 4)

## Context

Phase 2 Step 3 established world layers, entity composition, and a static placeholder player. Step 4 prep added input routing, basic movement, camera dead zones, sprite loading, and passive hitboxes.

Step 4 must deliver a reusable player controller foundation — state machine, configurable movement, gravity, jumping, ground detection, collision response, and animation-ready architecture — without puzzle mechanics or level loading.

Requirements:

- Deterministic platformer movement suitable for puzzle-platform gameplay
- No full physics engine
- Domain logic in `echo_core`; Flame integration in `echo_app`
- Input never read directly by player code
- Future puzzle mechanics must interact without modifying the controller

## Decision

1. **Split movement across core and app** — `PlayerMovementSystem` and `PlayerStateMachine` in `echo_core` integrate velocity and state transitions as pure functions. `PlayerCharacterController` in `echo_app` applies position deltas, resolves Flame hitbox collisions, and runs ground raycasts.

2. **Explicit state machine** — `PlayerState` enum (`idle`, `walking`, `running`, `jump`, `falling`, `landing`) with transitions driven by `PlayerMotionState` and `PlayerInputSnapshot`. Future states (climbing, pushing, swimming) extend the enum and add branches to `PlayerStateMachine`.

3. **Configurable tuning** — `PlayerMovementConfig` holds walk/run speed, gravity, jump velocity, acceleration, deceleration, air control, terminal velocity, and ground-probe distance. Prototype defaults via `PlayerMovementConfig.prototype()`.

4. **Input intent extension** — `InputIntent` gains `jumpPressed` (edge-triggered) and `runHeld`. `InputRouter` remains the sole entry point for keyboard and touch; gamepads integrate here later.

5. **Axis-separated AABB collision** — `PlayerCollisionResolver` resolves horizontal then vertical movement against `SolidEntityHitbox` geometry without a physics engine. Contact flags map to `PlayerCollisionContact` in core for velocity correction.

6. **Ground detection** — Combination of collision contact (ground flag on downward resolution) and `PlayerGroundSensor` downward raycast for reliable `isGrounded` queries.

7. **Animation foundation** — `PlayerAnimationComponent` maps `PlayerState` to `PlayerAnimationClip` names and applies sprite facing. No sprite sheets yet; clip names are stable for future art.

8. **Debug isolation** — `PlayerDebugOverlay` on the `debug` layer, controlled by `PlayerDebugConfig`. Disabled in tests via `PlayerDebugConfig.disabled`.

9. **Test geometry** — `EnvironmentPlatform` with `SolidEntityHitbox` spawned in `EchoWorld` until Tiled level loading in Step 5.

## Rationale

### Why pure movement in echo_core?

Velocity integration and state transitions are deterministic domain logic. Unit tests run without Flutter. Puzzle rules in future steps can reason about motion snapshots without importing Flame.

### Why axis-separated collision instead of a physics engine?

Puzzle-platformers need predictable, authorable movement. Custom AABB resolution against static geometry is sufficient for Step 4 and aligns with future tile-based colliders.

### Why raycast plus collision for ground?

Collision contact alone can miss grounded state at platform edges or after small penetration. A short downward raycast confirms floor contact without duplicating velocity logic.

### Why keep PlaceholderPlayer as the entity class?

The entity composes visual, hitbox, controller, and animation components. Renaming to `PlayerEntity` is deferred to avoid churn; public API (`controller`, `state`, `isGrounded`) is stable for puzzle systems.

## Consequences

**Positive**

- Reusable controller foundation for all future player mechanics
- Configurable tuning without code changes
- Clear integration surface for puzzle systems (`controller.motion`, `controller.currentState`)
- `melos run test` validates movement, state machine, input, and world spawn

**Negative**

- Hand-placed test platforms exist until Step 5 Tiled integration
- Landing state triggers briefly on first grounded frame after spawn
- No moving platforms or one-way tiles yet

## Alternatives Considered

1. **Flame Forge2D / full physics** — rejected; non-deterministic and heavy for puzzle-platform design
2. **All movement in echo_app** — rejected; violates package boundary and reduces testability
3. **Replace PlaceholderPlayer with new class** — rejected; unnecessary rename; composition already supports full controller
4. **Collision callbacks only (no resolver)** — rejected; order-dependent and harder to test deterministically

## Related

- [0004-world-layers-entity-architecture.md](0004-world-layers-entity-architecture.md)
- [../features/foundation/PHASE_2_STEP_4.md](../features/foundation/PHASE_2_STEP_4.md)
- [../state/CURRENT_STATE.md](../state/CURRENT_STATE.md)
