import 'package:echo_app/game/level/level_debug_config.dart';
import 'package:echo_app/game/level/level_runtime.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

/// Debug-layer overlay for spawn points, collision, and camera bounds.
class LevelDebugOverlay extends PositionComponent {
  LevelDebugOverlay({
    required this.runtime,
    required this.config,
  }) : super(priority: 900);

  final LevelRuntime runtime;
  final LevelDebugConfig config;

  @override
  void render(Canvas canvas) {
    if (!config.enabled) {
      return;
    }

    final definition = runtime.definition;

    if (config.showCollisionShapes) {
      _drawCollisionShapes(canvas, definition);
    }

    if (config.showSpawnPoints) {
      _drawSpawnPoints(canvas, definition);
    }

    if (config.showCameraBounds) {
      _drawCameraBounds(canvas, definition.cameraBounds);
    }

    if (config.showTileGrid) {
      _drawTileGrid(canvas, definition);
    }
  }

  void _drawCollisionShapes(Canvas canvas, LevelDefinition definition) {
    final paint = Paint()
      ..color = const Color(0x66FF9800)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    for (final shape in definition.collisionShapes) {
      canvas.drawRect(
        Rect.fromLTWH(shape.x, shape.y, shape.width, shape.height),
        paint,
      );
    }
  }

  void _drawSpawnPoints(Canvas canvas, LevelDefinition definition) {
    for (final spawn in definition.spawnPoints) {
      final color = switch (spawn.kind) {
        SpawnPointKind.player => const Color(0xFF66BB6A),
        SpawnPointKind.checkpoint => const Color(0xFF42A5F5),
        SpawnPointKind.object => const Color(0xFFAB47BC),
      };

      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;

      canvas.drawRect(
        Rect.fromLTWH(spawn.x, spawn.y, spawn.width, spawn.height),
        paint,
      );

      final label = TextPainter(
        text: TextSpan(
          text: spawn.kind.name,
          style: TextStyle(color: color, fontSize: 10),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      label.paint(canvas, Offset(spawn.x, spawn.y - 12));
    }
  }

  void _drawCameraBounds(Canvas canvas, LevelBounds bounds) {
    final paint = Paint()
      ..color = const Color(0xAA29B6F6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(
      Rect.fromLTWH(bounds.x, bounds.y, bounds.width, bounds.height),
      paint,
    );
  }

  void _drawTileGrid(Canvas canvas, LevelDefinition definition) {
    final paint = Paint()
      ..color = const Color(0x33FFFFFF)
      ..strokeWidth = 0.5;

    for (var x = 0; x <= definition.mapWidthTiles; x++) {
      final px = x * definition.tileWidth.toDouble();
      canvas.drawLine(
        Offset(px, 0),
        Offset(px, definition.mapBounds.height),
        paint,
      );
    }

    for (var y = 0; y <= definition.mapHeightTiles; y++) {
      final py = y * definition.tileHeight.toDouble();
      canvas.drawLine(
        Offset(0, py),
        Offset(definition.mapBounds.width, py),
        paint,
      );
    }
  }
}
