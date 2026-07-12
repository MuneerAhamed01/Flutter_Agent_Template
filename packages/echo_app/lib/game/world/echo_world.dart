import 'package:echo_app/game/bootstrap/bootstrap_context.dart';
import 'package:echo_app/game/entities/player/placeholder_player.dart';
import 'package:echo_app/game/world/world_layer.dart';
import 'package:echo_app/game/world/world_layer_kind.dart';
import 'package:flame/components.dart';

/// Root runtime container for the ECHO game world.
///
/// Owns the layered hierarchy and entity references. Gameplay systems add
/// objects via [addToLayer] rather than attaching directly to the world root.
///
/// Level content is populated by [LevelManager] — this class only owns layers.
class EchoWorld extends World {
  final Map<WorldLayerKind, WorldLayer> _layers = {};
  PlaceholderPlayer? _player;
  bool _layersReady = false;

  /// Whether [ensureLayers] has completed.
  bool get isRuntimeReady => _layersReady;

  /// The player entity, if spawned by the active level.
  PlaceholderPlayer? get player => _player;

  /// Returns the layer container for [kind].
  WorldLayer layer(WorldLayerKind kind) => _layers[kind]!;

  /// All registered layers in declaration order.
  Iterable<WorldLayer> get layers => _layers.values;

  /// Adds [component] to the layer identified by [kind].
  void addToLayer(WorldLayerKind kind, Component component) {
    layer(kind).add(component);
  }

  /// Creates the layered hierarchy if not already present.
  ///
  /// Called from bootstrap before [LevelManager] builds level content.
  Future<void> ensureLayers() async {
    if (_layersReady) {
      return;
    }
    await _createLayers();
    _layersReady = true;
  }

  /// @deprecated Use [ensureLayers] — kept for test compatibility.
  Future<void> buildRuntime(BootstrapContext context) => ensureLayers();

  /// Registers the active player reference.
  void setPlayer(PlaceholderPlayer player) => _player = player;

  /// Clears the player reference without removing components.
  void clearPlayer() => _player = null;

  /// Removes all components from the debug layer.
  void clearDebugLayer() {
    final debugLayer = _layers[WorldLayerKind.debug];
    if (debugLayer != null) {
      debugLayer.removeAll(debugLayer.children);
    }
  }

  Future<void> _createLayers() async {
    for (final kind in WorldLayerKind.values) {
      final layer = WorldLayer(kind);
      _layers[kind] = layer;
      await add(layer);
    }
  }
}
