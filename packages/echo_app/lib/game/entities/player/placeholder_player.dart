import 'package:echo_app/game/entities/camera_target.dart';
import 'package:echo_app/game/entities/components/entity_hitbox.dart';
import 'package:echo_app/game/entities/components/rectangle_entity_visual.dart';
import 'package:echo_app/game/entities/components/sprite_entity_visual.dart';
import 'package:echo_app/game/entities/echo_entity.dart';
import 'package:echo_app/game/entities/entity_role.dart';
import 'package:echo_app/game/input/input_router.dart';
import 'package:echo_app/game/player/player_animation_component.dart';
import 'package:echo_app/game/player/player_character_controller.dart';
import 'package:echo_app/game/player/player_debug_config.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/cache.dart';
import 'package:flutter/painting.dart';

/// Player entity built on the reusable character controller foundation.
///
/// Composed from visual, hitbox, controller, and animation components.
/// Puzzle mechanics query [controller] state without modifying it.
class PlaceholderPlayer extends EchoEntity with CameraTarget, CollisionCallbacks {
  PlaceholderPlayer({
    required super.position,
    required this.inputRouter,
    required this.images,
    PlayerMovementConfig? movementConfig,
    PlayerDebugConfig? debugConfig,
  }) : movementConfig = movementConfig ?? PlayerMovementConfig.prototype(),
       debugConfig = debugConfig ?? PlayerDebugConfig.disabled,
       super(
         id: 'player',
         role: EntityRole.player,
         anchor: Anchor.center,
       );

  final InputRouter inputRouter;
  final Images images;
  final PlayerMovementConfig movementConfig;
  final PlayerDebugConfig debugConfig;

  PlayerCharacterController? _controller;

  /// Character controller — public API for gameplay and puzzle systems.
  PlayerCharacterController? get controller => _controller;

  /// Current animation/gameplay state.
  PlayerState get state => _controller?.currentState ?? PlayerState.idle;

  /// Whether the player is on the ground.
  bool get isGrounded => _controller?.motion.isGrounded ?? false;

  static const double visualWidth = 32;
  static const double visualHeight = 48;

  /// Fallback tint when the sprite asset is unavailable.
  static const Color fallbackColor = Color(0xFF4FC3F7);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    size = Vector2(visualWidth, visualHeight);
    await _addVisual();
    add(EntityHitbox(size: size, anchor: Anchor.center));

    _controller = PlayerCharacterController(
      inputRouter: inputRouter,
      config: movementConfig,
    );
    add(_controller!);
    add(PlayerAnimationComponent(controller: _controller!));
  }

  Future<void> _addVisual() async {
    const cacheKey = AssetPaths.playerPlaceholder;
    if (images.containsKey(cacheKey)) {
      final sprite = Sprite(images.fromCache(cacheKey));
      add(
        SpriteEntityVisual(
          sprite: sprite,
          size: size,
          anchor: Anchor.center,
        ),
      );
      return;
    }

    add(
      RectangleEntityVisual(
        size: size,
        color: fallbackColor,
        anchor: Anchor.center,
      ),
    );
  }
}
