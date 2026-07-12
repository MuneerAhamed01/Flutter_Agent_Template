/// Kinematic snapshot of the player at a point in time.
///
/// Future mechanics query [isGrounded], [isJumping], and [isFalling] instead of
/// duplicating ground-detection logic.
class PlayerMotionState {
  const PlayerMotionState({
    this.velocityX = 0,
    this.velocityY = 0,
    this.isGrounded = false,
    this.wasGrounded = false,
    this.facingLeft = false,
  });

  final double velocityX;
  final double velocityY;
  final bool isGrounded;

  /// Grounded state from the previous integration step.
  final bool wasGrounded;

  /// Whether the character sprite should face left.
  final bool facingLeft;

  /// True when airborne with upward velocity.
  bool get isJumping => !isGrounded && velocityY < 0;

  /// True when airborne with downward or zero vertical velocity.
  bool get isFalling => !isGrounded && velocityY >= 0;

  /// True for the frame the character lands after being airborne.
  bool get justLanded => isGrounded && !wasGrounded;

  PlayerMotionState copyWith({
    double? velocityX,
    double? velocityY,
    bool? isGrounded,
    bool? wasGrounded,
    bool? facingLeft,
  }) {
    return PlayerMotionState(
      velocityX: velocityX ?? this.velocityX,
      velocityY: velocityY ?? this.velocityY,
      isGrounded: isGrounded ?? this.isGrounded,
      wasGrounded: wasGrounded ?? this.wasGrounded,
      facingLeft: facingLeft ?? this.facingLeft,
    );
  }
}
