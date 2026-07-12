import 'package:echo_app/game/assets/asset_load_category.dart';
import 'package:echo_core/echo_core.dart';

/// Stub loader for audio assets.
///
/// Validates the canonical audio root from [AssetPaths]. Actual playback via
/// Flame Audio will be wired in a later phase.
class AudioAssetLoader implements AssetLoadCategory {
  @override
  String get name => 'audio';

  /// Asset root for audio files, sourced from [AssetPaths].
  static String get root => AssetPaths.audio;

  @override
  Future<void> load() async {
    // Infrastructure only — no audio files or playback yet.
  }
}
