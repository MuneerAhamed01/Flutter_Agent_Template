/// Normalized player input consumed by the movement system.
///
/// Produced from [InputIntent] in `echo_app` — the core layer never reads
/// raw keyboard, touch, or gamepad events.
class PlayerInputSnapshot {
  const PlayerInputSnapshot({
    this.horizontal = 0,
    this.jumpPressed = false,
    this.runHeld = false,
  });

  /// Horizontal axis in the range -1..1.
  final double horizontal;

  /// Edge-triggered jump request for the current frame.
  final bool jumpPressed;

  /// Whether the run modifier is held.
  final bool runHeld;

  static const zero = PlayerInputSnapshot();

  PlayerInputSnapshot copyWith({
    double? horizontal,
    bool? jumpPressed,
    bool? runHeld,
  }) {
    return PlayerInputSnapshot(
      horizontal: horizontal ?? this.horizontal,
      jumpPressed: jumpPressed ?? this.jumpPressed,
      runHeld: runHeld ?? this.runHeld,
    );
  }
}
