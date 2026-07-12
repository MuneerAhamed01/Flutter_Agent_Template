import 'package:echo_app/game/puzzle/components/puzzle_node_debug_marker.dart';
import 'package:echo_app/game/puzzle/puzzle_debug_config.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

/// Debug overlay for puzzle nodes, graph connections, and event flow.
class PuzzleDebugOverlay extends PositionComponent {
  PuzzleDebugOverlay({
    required this.runtime,
    required this.markers,
    required this.config,
  }) : super(priority: 950);

  final PuzzleRuntime runtime;
  final List<PuzzleNodeDebugMarker> markers;
  final PuzzleDebugConfig config;

  @override
  void render(Canvas canvas) {
    if (!config.enabled) {
      return;
    }

    if (config.showInteractionZones) {
      _drawInteractionZones(canvas);
    }

    if (config.showTriggerLinks) {
      _drawTriggerLinks(canvas);
    }

    if (config.showPuzzleState) {
      _drawPuzzleState(canvas);
    }

    if (config.showEventFlow) {
      _drawEventFlow(canvas);
    }
  }

  void _drawInteractionZones(Canvas canvas) {
    final paint = Paint()
      ..color = const Color(0x66FFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (final marker in markers) {
      canvas.drawCircle(
        Offset(marker.position.x, marker.position.y),
        marker.interactionRadius,
        paint,
      );
    }
  }

  void _drawTriggerLinks(Canvas canvas) {
    final paint = Paint()
      ..color = const Color(0xAAFFEB3B)
      ..strokeWidth = 1.5;

    for (final controller in runtime.registry.controllers) {
      final links = PuzzleDefinitionFactory.linksFor(controller.definition);
      for (final link in links) {
        final source = _markerFor(link.sourceNodeId);
        if (source == null) {
          continue;
        }
        for (final targetId in link.targetNodeIds) {
          final target = _markerFor(targetId);
          if (target == null) {
            continue;
          }
          canvas.drawLine(
            Offset(source.position.x, source.position.y),
            Offset(target.position.x, target.position.y),
            paint,
          );
        }
      }
    }
  }

  void _drawPuzzleState(Canvas canvas) {
    for (final controller in runtime.registry.controllers) {
      for (final node in controller.definition.nodes) {
        final marker = _markerFor(node.id);
        if (marker == null) {
          continue;
        }
        final state = controller.stateOf(node.id);
        final text = TextPainter(
          text: TextSpan(
            text: '#${node.id} ${node.objectType}\n${state.name}',
            style: const TextStyle(color: Color(0xFFFFFFFF), fontSize: 9),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        text.paint(
          canvas,
          Offset(marker.position.x - 20, marker.position.y - 36),
        );
      }
    }
  }

  void _drawEventFlow(Canvas canvas) {
    final paint = Paint()
      ..color = const Color(0xFFEF5350)
      ..strokeWidth = 1;

    for (final controller in runtime.registry.controllers) {
      for (final event in controller.eventBus.history) {
        final source = _markerFor(event.sourceNodeId);
        final target = event.targetNodeId != null
            ? _markerFor(event.targetNodeId!)
            : null;
        if (source == null) {
          continue;
        }
        final end = target != null
            ? Offset(target.position.x, target.position.y)
            : Offset(source.position.x, source.position.y - 24);
        canvas.drawLine(
          Offset(source.position.x, source.position.y),
          end,
          paint,
        );
      }
    }
  }

  PuzzleNodeDebugMarker? _markerFor(int nodeId) {
    for (final marker in markers) {
      if (marker.definition.id == nodeId) {
        return marker;
      }
    }
    return null;
  }
}
