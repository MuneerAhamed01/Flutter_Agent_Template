import 'package:echo_app/game/assets/asset_load_category.dart';
import 'package:echo_app/game/assets/echo_asset_loader.dart';
import 'package:echo_app/game/assets/loaders/audio_asset_loader.dart';
import 'package:echo_app/game/assets/loaders/image_asset_loader.dart';
import 'package:echo_app/game/assets/loaders/level_asset_loader.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/cache.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('EchoAssetLoader', () {
    test('default categories use AssetPaths roots', () {
      expect(ImageAssetLoader.root, AssetPaths.images);
      expect(AudioAssetLoader.root, AssetPaths.audio);
      expect(LevelAssetLoader.root, AssetPaths.levels);
    });

    test('loadAll completes with default stub categories', () async {
      final loader = EchoAssetLoader(Images());
      await expectLater(loader.loadAll(), completes);
    });

    test('loadAll wraps category failures with AssetLoadException', () async {
      final loader = EchoAssetLoader(
        Images(),
        categories: [_FailingCategory()],
      );

      expect(
        () => loader.loadAll(),
        throwsA(
          isA<AssetLoadException>().having(
            (e) => e.category,
            'category',
            'failing',
          ),
        ),
      );
    });

    test('register adds custom categories', () async {
      final loader = EchoAssetLoader(Images(), categories: []);
      var loaded = false;
      loader.register(_RecordingCategory(() => loaded = true));
      await loader.loadAll();
      expect(loaded, isTrue);
    });
  });
}

class _FailingCategory extends AssetLoadCategory {
  @override
  String get name => 'failing';

  @override
  Future<void> load() async {
    throw StateError('load failed');
  }
}

class _RecordingCategory extends AssetLoadCategory {
  _RecordingCategory(this.onLoad);

  final void Function() onLoad;

  @override
  String get name => 'recording';

  @override
  Future<void> load() async {
    onLoad();
  }
}
