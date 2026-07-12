import 'package:echo_app/game/echo_game.dart';
import 'package:echo_app/game/entities/components/entity_hitbox.dart';
import 'package:echo_app/game/input/input_router.dart';
import 'package:echo_app/game/player/player_collision_resolver.dart';
import 'package:echo_app/game/player/player_ground_sensor.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/components.dart';

/// Reusable platformer character controller for the player entity.
///
/// Reads normalized input, integrates movement via [PlayerMovementSystem],
/// resolves collisions against solid geometry, and drives the state machine.
/// Puzzle mechanics interact through the public motion/state API — they never
/// modify controller internals.
class PlayerCharacterController extends Component
    with HasGameReference<EchoGame> {
  PlayerCharacterController({
    required this.inputRouter,
    PlayerMovementConfig? config,
  }) : config = config ?? PlayerMovementConfig.prototype();

  final InputRouter inputRouter;
  final PlayerMovementConfig config;

  final PlayerStateMachine _stateMachine = PlayerStateMachine();
  PlayerMotionState _motion = const PlayerMotionState();

  /// Current high-level player state for animation and gameplay systems.
  PlayerState get currentState => _stateMachine.current;

  /// Kinematic snapshot — query [PlayerMotionState.isGrounded] etc. from here.
  PlayerMotionState get motion => _motion;

  EntityHitbox? _hitbox;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _hitbox = parent?.children.query<EntityHitbox>().firstOrNull;
  }

  @override
  void update(double dt) {
    super.update(dt);

    final entity = parent;
    final hitbox = _hitbox;
    if (entity is! PositionComponent || hitbox == null) {
      return;
    }

    final input = inputRouter.toPlayerInput();
    final integration = PlayerMovementSystem.integrate(
      motion: _motion,
      input: input,
      config: config,
      dt: dt,
    );

    var motion = integration.motion;
    final delta = Vector2(integration.deltaX, integration.deltaY);

    final solids = PlayerCollisionResolver.collectSolids(
      game.collisionDetection.items,
      self: hitbox,
    );

    final resolved = PlayerCollisionResolver.resolve(
      playerHitbox: hitbox,
      delta: delta,
      solids: solids,
    );

    entity.position += resolved.delta;

    motion = PlayerMovementSystem.applyCollisionResponse(
      motion: motion,
      contact: resolved.contact,
      config: config,
    );

    final groundHit = PlayerGroundSensor.probe(
      game: game,
      playerHitbox: hitbox,
      config: config,
    );
    motion = PlayerMovementSystem.applyGroundProbe(
      motion: motion,
      probeHit: groundHit,
      config: config,
    );

    _motion = motion;
    _stateMachine.update(
      motion: motion,
      input: input,
      config: config,
      dt: dt,
    );
  }

  /// Resets motion and state — useful for respawn hooks in future steps.
  void resetMotion() {
    _motion = const PlayerMotionState();
    _stateMachine.reset();
  }
}
