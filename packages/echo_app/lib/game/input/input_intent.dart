import 'package:echo_core/echo_core.dart';
import 'package:flame/components.dart';

/// Normalized player input emitted by [InputRouter].
///
/// Values are in the range -1..1 per axis. Consumers (e.g. movement components)
/// apply speed — the router never mutates entity positions directly.
class InputIntent {
  const InputIntent({
    this.horizontal = 0,
    this.vertical = 0,
    this.jumpPressed = false,
    this.runHeld = false,
    this.interactPressed = false,
  });

  final double horizontal;
  final double vertical;

  /// Edge-triggered jump for the current frame.
  final bool jumpPressed;

  /// Whether the run modifier is held.
  final bool runHeld;

  /// Edge-triggered interact for the current frame.
  final bool interactPressed;

  static const zero = InputIntent();

  Vector2 get asVector => Vector2(horizontal, vertical);

  bool get hasMovement => horizontal != 0 || vertical != 0;

  /// Converts to a core-layer snapshot for the movement system.
  PlayerInputSnapshot toPlayerSnapshot() {
    return PlayerInputSnapshot(
      horizontal: horizontal,
      jumpPressed: jumpPressed,
      runHeld: runHeld,
    );
  }

  InputIntent copyWith({
    double? horizontal,
    double? vertical,
    bool? jumpPressed,
    bool? runHeld,
    bool? interactPressed,
  }) {
    return InputIntent(
      horizontal: horizontal ?? this.horizontal,
      vertical: vertical ?? this.vertical,
      jumpPressed: jumpPressed ?? this.jumpPressed,
      runHeld: runHeld ?? this.runHeld,
      interactPressed: interactPressed ?? this.interactPressed,
    );
  }
}
