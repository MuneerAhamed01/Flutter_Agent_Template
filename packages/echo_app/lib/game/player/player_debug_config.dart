/// Optional debug visualization toggles for player and camera development.
class PlayerDebugConfig {
  const PlayerDebugConfig({
    required this.enabled,
    required this.showHitbox,
    required this.showGroundProbe,
    required this.showStateLabel,
    required this.showVelocity,
    required this.showCameraDeadZone,
  });

  final bool enabled;
  final bool showHitbox;
  final bool showGroundProbe;
  final bool showStateLabel;
  final bool showVelocity;
  final bool showCameraDeadZone;

  /// Development defaults — disable entirely in production builds.
  factory PlayerDebugConfig.prototype() {
    return const PlayerDebugConfig(
      enabled: true,
      showHitbox: true,
      showGroundProbe: true,
      showStateLabel: true,
      showVelocity: true,
      showCameraDeadZone: true,
    );
  }

  /// All overlays off — used in tests and release builds.
  static const disabled = PlayerDebugConfig(
    enabled: false,
    showHitbox: false,
    showGroundProbe: false,
    showStateLabel: false,
    showVelocity: false,
    showCameraDeadZone: false,
  );
}
