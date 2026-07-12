/// Optional debug visualization for level authoring validation.
class LevelDebugConfig {
  const LevelDebugConfig({
    required this.enabled,
    required this.showSpawnPoints,
    required this.showCollisionShapes,
    required this.showCameraBounds,
    required this.showTileGrid,
  });

  final bool enabled;
  final bool showSpawnPoints;
  final bool showCollisionShapes;
  final bool showCameraBounds;
  final bool showTileGrid;

  factory LevelDebugConfig.prototype() {
    return const LevelDebugConfig(
      enabled: true,
      showSpawnPoints: true,
      showCollisionShapes: true,
      showCameraBounds: true,
      showTileGrid: false,
    );
  }

  static const disabled = LevelDebugConfig(
    enabled: false,
    showSpawnPoints: false,
    showCollisionShapes: false,
    showCameraBounds: false,
    showTileGrid: false,
  );
}
