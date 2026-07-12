import 'package:echo_app/game/entities/components/entity_visual.dart';
import 'package:echo_app/game/entities/components/sprite_entity_visual.dart';
import 'package:echo_app/game/player/player_character_controller.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

/// Maps [PlayerState] to animation clips and placeholder visual feedback.
///
/// Does not load sprite sheets yet — exposes clip names and applies facing
/// direction so real animations can replace placeholders in a later step.
class PlayerAnimationComponent extends Component {
  PlayerAnimationComponent({required this.controller});

  final PlayerCharacterController controller;

  String _currentClip = PlayerAnimationClip.idle;

  /// Active animation clip name for tooling and future sprite-sheet wiring.
  String get currentClip => _currentClip;

  @override
  void update(double dt) {
    super.update(dt);
    final clip = _clipForState(controller.currentState);
    if (clip == _currentClip) {
      _applyFacing();
      return;
    }
    _currentClip = clip;
    _applyClip(clip);
    _applyFacing();
  }

  String _clipForState(PlayerState state) {
    return switch (state) {
      PlayerState.idle => PlayerAnimationClip.idle,
      PlayerState.walking => PlayerAnimationClip.walk,
      PlayerState.running => PlayerAnimationClip.run,
      PlayerState.jump => PlayerAnimationClip.jump,
      PlayerState.falling => PlayerAnimationClip.fall,
      PlayerState.landing => PlayerAnimationClip.land,
    };
  }

  void _applyClip(String clip) {
    final visual = parent?.children.query<EntityVisual>().firstOrNull;
    if (visual is SpriteEntityVisual) {
      visual.animationClip = clip;
    }
  }

  void _applyFacing() {
    final visual = parent?.children.query<EntityVisual>().firstOrNull;
    if (visual is SpriteEntityVisual) {
      visual.facingLeft = controller.motion.facingLeft;
    }
  }
}

/// Per-state tint for placeholder rendering before sprite sheets exist.
Color placeholderTintForClip(String clip) {
  return switch (clip) {
    PlayerAnimationClip.idle => const Color(0xFF4FC3F7),
    PlayerAnimationClip.walk => const Color(0xFF4DD0E1),
    PlayerAnimationClip.run => const Color(0xFF26C6DA),
    PlayerAnimationClip.jump => const Color(0xFF81D4FA),
    PlayerAnimationClip.fall => const Color(0xFF29B6F6),
    PlayerAnimationClip.land => const Color(0xFF00ACC1),
    _ => const Color(0xFF4FC3F7),
  };
}
