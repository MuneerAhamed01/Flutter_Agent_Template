import 'package:echo_app/game/puzzle/puzzle_builder.dart';
import 'package:echo_app/game/world/echo_world.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/components.dart';

/// App-layer coordinator for puzzle runtime within a level.
class PuzzleManager {
  PuzzleManager({PuzzleBuilder? builder}) : _builder = builder ?? PuzzleBuilder();

  final PuzzleBuilder _builder;
  PuzzleBuildResult? _active;
  PuzzleRuntime? _runtime;

  PuzzleRuntime? get runtime => _active?.runtime ?? _runtime;
  List<Component> get markers => _active?.markers ?? const [];

  PuzzleBuildResult buildForLevel(
    LevelDefinition definition,
    EchoWorld world,
  ) {
    dispose();
    _runtime = PuzzleRuntime();
    _active = _builder.build(
      definition: definition,
      world: world,
      runtime: _runtime!,
    );
    return _active!;
  }

  void resetAll() => _active?.runtime.resetAll();

  void dispose() {
    _active?.runtime.dispose();
    _active = null;
    _runtime = null;
  }
}
