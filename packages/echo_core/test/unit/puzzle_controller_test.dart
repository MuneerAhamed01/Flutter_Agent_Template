import 'package:echo_core/echo_core.dart';
import 'package:test/test.dart';

PuzzleNodeDefinition _sourceNode({List<int> targets = const []}) {
  return PuzzleNodeDefinition(
    id: 1,
    objectType: 'puzzle_node',
    x: 0,
    y: 0,
    width: 24,
    height: 32,
    puzzleId: PuzzleId.main,
    triggerId: 't1',
    targetIds: targets,
    capabilities: const InteractionCapabilities(
      supportsActivate: true,
      supportsEnter: false,
      supportsExit: false,
    ),
  );
}

PuzzleNodeDefinition _targetNode() {
  return const PuzzleNodeDefinition(
    id: 2,
    objectType: 'puzzle_node',
    x: 100,
    y: 0,
    width: 48,
    height: 96,
    puzzleId: PuzzleId.main,
  );
}

void main() {
  group('PuzzleGraph', () {
    test('builds edges from target metadata', () {
      final graph = PuzzleGraph.fromNodes([
        _sourceNode(targets: [2]),
        _targetNode(),
      ]);

      expect(graph.edges, hasLength(1));
      expect(graph.targetsFor(1, PuzzleEventType.activated), [2]);
    });

    test('traverses incoming and outgoing edges', () {
      final graph = PuzzleGraph.fromNodes([
        _sourceNode(targets: [2]),
        _targetNode(),
      ]);

      expect(graph.outgoingEdgesFor(1), hasLength(1));
      expect(graph.incomingEdgesFor(2), hasLength(1));
    });
  });

  group('PuzzleDefinitionFactory', () {
    test('groups nodes by puzzle id', () {
      final definitions = PuzzleDefinitionFactory.fromNodes([
        _sourceNode(),
        const PuzzleNodeDefinition(
          id: 3,
          objectType: 'puzzle_node',
          x: 0,
          y: 0,
          width: 16,
          height: 16,
          puzzleId: PuzzleId('other'),
        ),
      ]);

      expect(definitions, hasLength(2));
    });

    test('generates graph propagation rules', () {
      final rules = PuzzleDefinitionFactory.fromNodes([
        _sourceNode(targets: [2]),
        _targetNode(),
      ]).first.rules;

      expect(rules, isNotEmpty);
      expect(
        rules.any((rule) => rule.action.kind == PuzzleActionKind.emitEvent),
        isTrue,
      );
    });
  });

  group('PuzzleController', () {
    test('activation propagates triggered event to graph target', () {
      final definition = PuzzleDefinitionFactory.fromNodes([
        _sourceNode(targets: [2]),
        _targetNode(),
      ]).first;

      final controller = PuzzleController(definition: definition)..initialize();
      controller.start();

      controller.handleInteraction(
        const InteractionRequest(
          kind: InteractionKind.activate,
          actorId: 'player',
          targetNodeId: 1,
        ),
      );

      expect(
        controller.eventBus.history.any(
          (event) =>
              event.type == PuzzleEventType.triggered &&
              event.targetNodeId == 2,
        ),
        isTrue,
      );
    });

    test('reset restores initial node states', () {
      final definition = PuzzleDefinitionFactory.fromNodes([
        _sourceNode(targets: [2]),
        _targetNode(),
      ]).first;

      final controller = PuzzleController(definition: definition)..initialize();
      controller.start();
      controller.handleInteraction(
        const InteractionRequest(
          kind: InteractionKind.activate,
          actorId: 'player',
          targetNodeId: 1,
        ),
      );

      controller.reset();
      expect(controller.stateOf(2), PuzzleNodeState.locked);
      expect(controller.phase, PuzzlePhase.waiting);
    });
  });

  group('PuzzleRuntime', () {
    test('registers nodes and dispatches interactions', () {
      final runtime = PuzzleRuntime();
      runtime.registerNodes([
        _sourceNode(targets: [2]),
        _targetNode(),
      ]);
      runtime.registry.startAll();

      runtime.handleInteraction(
        const InteractionRequest(
          kind: InteractionKind.activate,
          actorId: 'player',
          targetNodeId: 1,
        ),
      );

      final controller = runtime.registry.controllerFor(PuzzleId.main.value)!;
      expect(
        controller.eventBus.history.any(
          (event) => event.type == PuzzleEventType.activated,
        ),
        isTrue,
      );
    });

    test('dispose cleans up controllers', () {
      final runtime = PuzzleRuntime();
      runtime.registerNodes([_sourceNode()]);
      runtime.dispose();
      expect(runtime.registry.controllers, isEmpty);
    });
  });

  group('PuzzleEventBus', () {
    test('delivers published events to subscribers', () {
      final bus = PuzzleEventBus();
      final received = <PuzzleEvent>[];
      bus.subscribe(PuzzleEventType.activated, received.add);

      bus.publish(
        const PuzzleEvent(type: PuzzleEventType.activated, sourceNodeId: 1),
      );

      expect(received, hasLength(1));
    });
  });

  group('TmxLevelParser puzzle nodes', () {
    test('parses interactive object metadata', () {
      const tmx = '''
<?xml version="1.0" encoding="UTF-8"?>
<map version="1.10" orientation="orthogonal" width="10" height="10" tilewidth="32" tileheight="32">
 <properties>
  <property name="level_id" value="test"/>
  <property name="camera_width" value="320"/>
  <property name="camera_height" value="320"/>
 </properties>
 <objectgroup name="spawns">
  <object id="1" name="player" type="player" x="0" y="0" width="32" height="48"/>
 </objectgroup>
 <objectgroup name="interactive">
  <object id="10" name="n1" type="puzzle_node" x="64" y="64" width="32" height="32">
   <properties>
    <property name="puzzle_id" value="p1"/>
    <property name="trigger_id" value="t1"/>
    <property name="target_id" value="11"/>
    <property name="interaction_activate" value="true"/>
   </properties>
  </object>
 </objectgroup>
</map>
''';

      final definition = TmxLevelParser.parse(tmx, fallbackId: 'test');
      expect(definition.puzzleNodes, hasLength(1));
      final node = definition.puzzleNodes.first;
      expect(node.puzzleId.value, 'p1');
      expect(node.triggerId, 't1');
      expect(node.targetIds, [11]);
      expect(node.capabilities.supportsActivate, isTrue);
    });
  });
}
