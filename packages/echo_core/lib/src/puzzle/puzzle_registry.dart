import 'package:echo_core/src/puzzle/puzzle_controller.dart';
import 'package:echo_core/src/puzzle/puzzle_definition_factory.dart';
import 'package:echo_core/src/puzzle/puzzle_node_definition.dart';
import 'package:echo_core/src/puzzle/puzzle_phase.dart';

/// Registry of puzzle controllers active in a level.
class PuzzleRegistry {
  final Map<String, PuzzleController> _controllers = {};

  Iterable<PuzzleController> get controllers => _controllers.values;

  PuzzleController? controllerFor(String puzzleId) => _controllers[puzzleId];

  void register(PuzzleController controller) {
    _controllers[controller.definition.id.value] = controller;
    controller.initialize();
  }

  void registerAll(Iterable<PuzzleDefinition> definitions) {
    for (final definition in definitions) {
      register(PuzzleController(definition: definition));
    }
  }

  void registerFromNodes(List<PuzzleNodeDefinition> nodes) {
    registerAll(PuzzleDefinitionFactory.fromNodes(nodes));
  }

  void startAll() {
    for (final controller in _controllers.values) {
      controller.start();
    }
  }

  void resetAll() {
    for (final controller in _controllers.values) {
      controller.reset();
    }
  }

  void disposeAll() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    _controllers.clear();
  }

  bool get allSolved => _controllers.values.every(
    (c) => c.phase == PuzzlePhase.solved,
  );
}
