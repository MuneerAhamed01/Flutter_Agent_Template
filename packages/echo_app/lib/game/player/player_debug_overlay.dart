import 'package:echo_app/game/camera/echo_camera_follow_config.dart';
import 'package:echo_app/game/entities/components/entity_hitbox.dart';
import 'package:echo_app/game/entities/player/placeholder_player.dart';
import 'package:echo_app/game/player/player_character_controller.dart';
import 'package:echo_app/game/player/player_debug_config.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

/// Debug-layer overlay for player controller development.
///
/// Isolated from gameplay — set [config.enabled] to false to disable entirely.
class PlayerDebugOverlay extends PositionComponent {
  PlayerDebugOverlay({
    required this.player,
    required this.config,
    this.cameraFollowConfig = const EchoCameraFollowConfig(),
  }) : super(priority: 1000);

  final PlaceholderPlayer player;
  final PlayerDebugConfig config;
  final EchoCameraFollowConfig cameraFollowConfig;

  PlayerCharacterController? get _controller => player.controller;

  @override
  void render(Canvas canvas) {
    if (!config.enabled) {
      return;
    }

    final controller = _controller;
    if (controller == null) {
      return;
    }

    final hitbox = player.children.query<EntityHitbox>().firstOrNull;
    if (hitbox == null) {
      return;
    }

    if (config.showHitbox) {
      _drawHitbox(canvas, hitbox);
    }

    if (config.showGroundProbe) {
      _drawGroundProbe(canvas, hitbox, controller.config);
    }

    if (config.showVelocity) {
      _drawVelocity(canvas, controller.motion);
    }

    if (config.showStateLabel) {
      _drawStateLabel(canvas, controller.currentState, controller.motion);
    }

    if (config.showCameraDeadZone) {
      _drawDeadZone(canvas);
    }
  }

  void _drawHitbox(Canvas canvas, EntityHitbox hitbox) {
    final aabb = hitbox.aabb;
    final paint = Paint()
      ..color = const Color(0x88FFEB3B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawRect(
      Rect.fromLTRB(aabb.min.x, aabb.min.y, aabb.max.x, aabb.max.y),
      paint,
    );
  }

  void _drawGroundProbe(
    Canvas canvas,
    EntityHitbox hitbox,
    PlayerMovementConfig config,
  ) {
    final aabb = hitbox.aabb;
    final start = Offset(aabb.center.x, aabb.max.y - 0.5);
    final end = Offset(
      aabb.center.x,
      aabb.max.y - 0.5 + config.groundCheckDistance,
    );
    final paint = Paint()
      ..color = const Color(0xFF66BB6A)
      ..strokeWidth = 2;
    canvas.drawLine(start, end, paint);
  }

  void _drawVelocity(Canvas canvas, PlayerMotionState motion) {
    final origin = Offset(player.position.x, player.position.y - 40);
    final end = Offset(
      origin.dx + motion.velocityX * 0.1,
      origin.dy + motion.velocityY * 0.1,
    );
    final paint = Paint()
      ..color = const Color(0xFFEF5350)
      ..strokeWidth = 2;
    canvas.drawLine(origin, end, paint);
  }

  void _drawStateLabel(
    Canvas canvas,
    PlayerState state,
    PlayerMotionState motion,
  ) {
    final text = TextPainter(
      text: TextSpan(
        text:
            '${state.name}  v=(${motion.velocityX.toStringAsFixed(0)}, '
            '${motion.velocityY.toStringAsFixed(0)})  '
            'g=${motion.isGrounded}',
        style: const TextStyle(
          color: Color(0xFFFFFFFF),
          fontSize: 12,
          fontFamily: 'monospace',
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    text.paint(
      canvas,
      Offset(player.position.x - 60, player.position.y - 64),
    );
  }

  void _drawDeadZone(Canvas canvas) {
    final camera = player.findGame()?.camera;
    if (camera == null) {
      return;
    }

    final center = camera.viewfinder.position;
    final halfW = cameraFollowConfig.deadZoneWidth / 2;
    final halfH = cameraFollowConfig.deadZoneHeight / 2;
    final paint = Paint()
      ..color = const Color(0x4481D4FA)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawRect(
      Rect.fromLTRB(
        center.x - halfW,
        center.y - halfH,
        center.x + halfW,
        center.y + halfH,
      ),
      paint,
    );
  }
}
