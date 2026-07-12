import 'package:echo_core/echo_core.dart';
import 'package:test/test.dart';

void main() {
  group('AssetPaths', () {
    test('roots are unique directory prefixes', () {
      expect(AssetPaths.roots, hasLength(3));
      expect(AssetPaths.roots.toSet(), hasLength(3));

      for (final path in AssetPaths.roots) {
        expect(path, startsWith('assets/'));
        expect(path, endsWith('/'));
      }
    });

    test('image helper resolves paths under images root', () {
      expect(
        AssetPaths.image(AssetPaths.playerPlaceholder),
        '${AssetPaths.images}${AssetPaths.playerPlaceholder}',
      );
    });
  });
}
