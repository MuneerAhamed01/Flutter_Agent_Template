/// Tunable movement parameters for the player character controller.
///
/// All gameplay tuning values live here — no magic numbers in components.
class PlayerMovementConfig {
  const PlayerMovementConfig({
    required this.walkSpeed,
    required this.runSpeed,
    required this.gravity,
    required this.jumpVelocity,
    required this.acceleration,
    required this.deceleration,
    required this.airControl,
    required this.terminalVelocity,
    required this.groundCheckDistance,
    required this.landingStateDuration,
    required this.groundVelocityThreshold,
  });

  /// World units per second while walking.
  final double walkSpeed;

  /// World units per second while running.
  final double runSpeed;

  /// Downward acceleration (positive in y-down coordinates).
  final double gravity;

  /// Initial upward velocity on jump (negative in y-down coordinates).
  final double jumpVelocity;

  /// Ground acceleration toward target horizontal speed.
  final double acceleration;

  /// Ground deceleration when input is released.
  final double deceleration;

  /// Multiplier applied to [acceleration] while airborne (0..1).
  final double airControl;

  /// Maximum downward speed.
  final double terminalVelocity;

  /// Raycast distance below the feet for ground probing.
  final double groundCheckDistance;

  /// Duration of the [PlayerState.landing] state after touching ground.
  final double landingStateDuration;

  /// Vertical speed below which the character is considered grounded.
  final double groundVelocityThreshold;

  /// Default prototype tuning for development and tests.
  factory PlayerMovementConfig.prototype() {
    return const PlayerMovementConfig(
      walkSpeed: 240,
      runSpeed: 380,
      gravity: 1200,
      jumpVelocity: -420,
      acceleration: 2000,
      deceleration: 2600,
      airControl: 0.65,
      terminalVelocity: 900,
      groundCheckDistance: 6,
      landingStateDuration: 0.12,
      groundVelocityThreshold: 40,
    );
  }
}
