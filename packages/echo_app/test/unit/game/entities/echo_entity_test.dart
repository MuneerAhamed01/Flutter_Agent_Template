import 'package:echo_app/game/entities/camera_target.dart';
import 'package:echo_app/game/entities/echo_entity.dart';
import 'package:echo_app/game/entities/entity_role.dart';
import 'package:echo_app/game/entities/player/placeholder_player.dart';
import 'package:echo_app/game/input/input_router.dart';
import 'package:flame/cache.dart';
import 'package:flame/components.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EchoEntity', () {
    test('stores id and role', () {
      final entity = EchoEntity(
        id: 'test-entity',
        role: EntityRole.npc,
      );

      expect(entity.id, 'test-entity');
      expect(entity.role, EntityRole.npc);
    });
  });

  group('PlaceholderPlayer', () {
    test('is a player entity and camera target', () {
      final player = PlaceholderPlayer(
        position: Vector2.zero(),
        inputRouter: InputRouter(),
        images: Images(),
      );

      expect(player.id, 'player');
      expect(player.role, EntityRole.player);
      expect(player, isA<CameraTarget>());
      expect(player, isA<EchoEntity>());
    });
  });
}
