import 'package:echo_core/echo_core.dart';
import 'package:test/test.dart';

const _sampleTmx = '''
<?xml version="1.0" encoding="UTF-8"?>
<map version="1.10" orientation="orthogonal" width="10" height="6" tilewidth="32" tileheight="32">
 <properties>
  <property name="level_id" type="string" value="test_level"/>
  <property name="camera_width" type="float" value="320"/>
  <property name="camera_height" type="float" value="192"/>
 </properties>
 <layer id="1" name="environment" width="10" height="6">
  <data encoding="csv">0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0</data>
 </layer>
 <objectgroup id="2" name="collision">
  <object id="1" type="solid" x="0" y="160" width="320" height="32"/>
 </objectgroup>
 <objectgroup id="3" name="spawns">
  <object id="2" name="player" type="player" x="48" y="128" width="32" height="32"/>
 </objectgroup>
</map>
''';

void main() {
  group('TmxLevelParser', () {
    test('parses map bounds and camera properties', () {
      final definition = TmxLevelParser.parse(
        _sampleTmx,
        fallbackId: 'fallback',
      );

      expect(definition.id.value, 'test_level');
      expect(definition.mapBounds.width, 320);
      expect(definition.mapBounds.height, 192);
      expect(definition.cameraBounds.width, 320);
      expect(definition.cameraBounds.height, 192);
    });

    test('extracts collision shapes from collision object group', () {
      final definition = TmxLevelParser.parse(
        _sampleTmx,
        fallbackId: 'fallback',
      );

      expect(definition.collisionShapes, hasLength(1));
      expect(definition.collisionShapes.first.kind, LevelCollisionKind.solid);
      expect(definition.collisionShapes.first.width, 320);
    });

    test('extracts player spawn from spawns object group', () {
      final definition = TmxLevelParser.parse(
        _sampleTmx,
        fallbackId: 'fallback',
      );

      final spawn = definition.playerSpawn;
      expect(spawn, isNotNull);
      expect(spawn!.kind, SpawnPointKind.player);
      expect(spawn.feetPosition.x, 64);
      expect(spawn.feetPosition.y, 160);
    });

    test('records environment tile layer name', () {
      final definition = TmxLevelParser.parse(
        _sampleTmx,
        fallbackId: 'fallback',
      );

      expect(definition.tileLayerNames, contains('environment'));
    });
  });

  group('LevelDefinitionValidator', () {
    test('throws when player spawn is missing', () {
      const badTmx = '''
<map version="1.10" orientation="orthogonal" width="4" height="4" tilewidth="32" tileheight="32">
 <objectgroup id="1" name="spawns"/>
 <objectgroup id="2" name="collision"/>
</map>
''';

      final definition = TmxLevelParser.parse(badTmx, fallbackId: 'bad');
      expect(
        () => LevelDefinitionValidator.validate(definition),
        throwsA(isA<LevelLoadException>()),
      );
    });
  });
}
