import 'dart:math' as math;

import 'package:echo_core/src/player/player_collision_contact.dart';
import 'package:echo_core/src/player/player_input_snapshot.dart';
import 'package:echo_core/src/player/player_motion_state.dart';
import 'package:echo_core/src/player/player_movement_config.dart';

/// Pure, deterministic platformer movement integration.
///
/// Velocity integration runs in core; position resolution and hitbox overlap
/// handling remain in `echo_app` where Flame collision data is available.
abstract final class PlayerMovementSystem {
  /// Integrates horizontal forces, gravity, and jump for one timestep.
  ///
  /// Does not move the entity — returns an updated [PlayerMotionState] and
  /// the positional [delta] to apply in the app layer.
  static ({PlayerMotionState motion, double deltaX, double deltaY}) integrate({
    required PlayerMotionState motion,
    required PlayerInputSnapshot input,
    required PlayerMovementConfig config,
    required double dt,
  }) {
    var velocityX = motion.velocityX;
    var velocityY = motion.velocityY;
    var isGrounded = motion.isGrounded;

    final targetSpeed = input.runHeld ? config.runSpeed : config.walkSpeed;
    final targetVelocityX = input.horizontal.clamp(-1.0, 1.0) * targetSpeed;

    if (isGrounded) {
      if (input.horizontal.abs() > 0.01) {
        velocityX = _approach(
          velocityX,
          targetVelocityX,
          config.acceleration * dt,
        );
      } else {
        velocityX = _approach(velocityX, 0, config.deceleration * dt);
      }

      if (input.jumpPressed) {
        velocityY = config.jumpVelocity;
        isGrounded = false;
      } else if (velocityY.abs() < config.groundVelocityThreshold) {
        velocityY = 0;
      }
    } else {
      if (input.horizontal.abs() > 0.01) {
        velocityX = _approach(
          velocityX,
          targetVelocityX,
          config.acceleration * config.airControl * dt,
        );
      }

      velocityY = math.min(
        velocityY + config.gravity * dt,
        config.terminalVelocity,
      );
    }

    final facingLeft = _resolveFacing(
      horizontalInput: input.horizontal,
      velocityX: velocityX,
      previousFacingLeft: motion.facingLeft,
    );

    final nextMotion = PlayerMotionState(
      velocityX: velocityX,
      velocityY: velocityY,
      isGrounded: isGrounded,
      wasGrounded: motion.isGrounded,
      facingLeft: facingLeft,
    );

    return (
      motion: nextMotion,
      deltaX: velocityX * dt,
      deltaY: velocityY * dt,
    );
  }

  /// Applies collision contact results to velocity and grounded state.
  static PlayerMotionState applyCollisionResponse({
    required PlayerMotionState motion,
    required PlayerCollisionContact contact,
    required PlayerMovementConfig config,
  }) {
    var velocityX = motion.velocityX;
    var velocityY = motion.velocityY;
    var isGrounded = motion.isGrounded;

    if (contact.ground) {
      isGrounded = true;
      if (velocityY > 0) {
        velocityY = 0;
      }
    } else {
      isGrounded = false;
    }

    if (contact.ceiling && velocityY < 0) {
      velocityY = 0;
    }

    if (contact.leftWall && velocityX < 0) {
      velocityX = 0;
    }
    if (contact.rightWall && velocityX > 0) {
      velocityX = 0;
    }

    return motion.copyWith(
      velocityX: velocityX,
      velocityY: velocityY,
      isGrounded: isGrounded,
      wasGrounded: motion.isGrounded,
    );
  }

  /// Confirms or denies grounded state from a ground probe (raycast).
  static PlayerMotionState applyGroundProbe({
    required PlayerMotionState motion,
    required bool probeHit,
    required PlayerMovementConfig config,
  }) {
    if (!probeHit) {
      return motion.copyWith(isGrounded: false, wasGrounded: motion.isGrounded);
    }

    if (motion.velocityY > config.groundVelocityThreshold) {
      return motion;
    }

    return motion.copyWith(
      isGrounded: true,
      velocityY: 0,
      wasGrounded: motion.isGrounded,
    );
  }

  static double _approach(double current, double target, double maxDelta) {
    if ((target - current).abs() <= maxDelta) {
      return target;
    }
    return current + maxDelta * (target - current).sign;
  }

  static bool _resolveFacing({
    required double horizontalInput,
    required double velocityX,
    required bool previousFacingLeft,
  }) {
    if (horizontalInput < -0.01) {
      return true;
    }
    if (horizontalInput > 0.01) {
      return false;
    }
    if (velocityX < -1) {
      return true;
    }
    if (velocityX > 1) {
      return false;
    }
    return previousFacingLeft;
  }
}
