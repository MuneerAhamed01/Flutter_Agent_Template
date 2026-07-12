import 'package:flame/components.dart';

/// Marks a [PositionComponent] that the game camera may follow.
///
/// Applied via mixin so any entity (player, cinematic focus, debug target)
/// can become a follow target without sharing a base class.
mixin CameraTarget on PositionComponent {}
