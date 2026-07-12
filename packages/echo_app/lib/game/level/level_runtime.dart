import 'package:echo_app/game/puzzle/components/puzzle_node_debug_marker.dart';
import 'package:echo_app/game/puzzle/interaction_system.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/components.dart';

/// Tracks components spawned by [LevelBuilder] for lifecycle disposal.
class LevelRuntime {
  LevelRuntime({
    required this.definition,
    required this.assetPath,
    required this.spawnedComponents,
    this.tiledComponent,
    this.puzzleRuntime,
    this.puzzleMarkers = const [],
    this.interactionSystem,
  });

  final LevelDefinition definition;
  final String assetPath;
  final List<Component> spawnedComponents;
  final Component? tiledComponent;
  final PuzzleRuntime? puzzleRuntime;
  final List<PuzzleNodeDebugMarker> puzzleMarkers;
  final InteractionSystem? interactionSystem;

  bool _isActive = false;

  bool get isActive => _isActive;

  void markActive() => _isActive = true;

  void markInactive() => _isActive = false;

  /// Resets all puzzles without rebuilding the level.
  void resetPuzzles() => puzzleRuntime?.resetAll();
}
