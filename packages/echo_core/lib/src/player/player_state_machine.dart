import 'package:echo_core/src/player/player_input_snapshot.dart';
import 'package:echo_core/src/player/player_motion_state.dart';
import 'package:echo_core/src/player/player_movement_config.dart';
import 'package:echo_core/src/player/player_state.dart';

/// Explicit, maintainable player state transitions.
///
/// Consumes motion and input snapshots each frame. Future states (climbing,
/// pushing, swimming, etc.) extend [PlayerState] and add transition branches
/// here without rewriting the character controller.
class PlayerStateMachine {
  PlayerStateMachine({PlayerState initial = PlayerState.idle})
    : current = initial;

  PlayerState current;
  double _landingTimer = 0;

  /// Advances the state machine and returns the new [current] state.
  PlayerState update({
    required PlayerMotionState motion,
    required PlayerInputSnapshot input,
    required PlayerMovementConfig config,
    required double dt,
  }) {
    if (motion.isGrounded) {
      if (motion.justLanded) {
        _landingTimer = config.landingStateDuration;
      }

      if (_landingTimer > 0) {
        _landingTimer -= dt;
        current = PlayerState.landing;
        return current;
      }

      if (input.horizontal.abs() > 0.01) {
        current = input.runHeld ? PlayerState.running : PlayerState.walking;
      } else {
        current = PlayerState.idle;
      }
      return current;
    }

    current = motion.isJumping ? PlayerState.jump : PlayerState.falling;
    return current;
  }

  /// Resets the machine to [PlayerState.idle].
  void reset() {
    current = PlayerState.idle;
    _landingTimer = 0;
  }
}
