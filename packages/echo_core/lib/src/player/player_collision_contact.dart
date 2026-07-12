/// Collision contact flags produced by the collision resolver.
///
/// Pure data — no Flame types. The app layer maps hitbox overlaps to this
/// structure and passes it back to the movement system.
class PlayerCollisionContact {
  const PlayerCollisionContact({
    this.ground = false,
    this.ceiling = false,
    this.leftWall = false,
    this.rightWall = false,
  });

  final bool ground;
  final bool ceiling;
  final bool leftWall;
  final bool rightWall;

  static const empty = PlayerCollisionContact();

  bool get hasHorizontalBlock => leftWall || rightWall;

  PlayerCollisionContact merge(PlayerCollisionContact other) {
    return PlayerCollisionContact(
      ground: ground || other.ground,
      ceiling: ceiling || other.ceiling,
      leftWall: leftWall || other.leftWall,
      rightWall: rightWall || other.rightWall,
    );
  }
}
