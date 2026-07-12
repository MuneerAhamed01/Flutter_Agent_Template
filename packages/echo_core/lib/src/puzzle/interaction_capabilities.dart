/// Interaction capabilities declared via Tiled metadata — no concrete object types.
class InteractionCapabilities {
  const InteractionCapabilities({
    required this.supportsActivate,
    required this.supportsEnter,
    required this.supportsExit,
  });

  final bool supportsActivate;
  final bool supportsEnter;
  final bool supportsExit;

  /// Parses capabilities from Tiled custom properties.
  ///
  /// Properties: `interaction_activate`, `interaction_zone` (or legacy `interaction_enter`).
  factory InteractionCapabilities.fromProperties(Map<String, String> properties) {
    bool parseBool(String key, {bool defaultValue = false}) {
      final raw = properties[key]?.toLowerCase();
      if (raw == null) {
        return defaultValue;
      }
      return raw == 'true' || raw == '1' || raw == 'yes';
    }

    final zone = parseBool('interaction_zone') ||
        parseBool('interaction_enter') ||
        parseBool('interaction_exit');

    return InteractionCapabilities(
      supportsActivate: parseBool('interaction_activate'),
      supportsEnter: zone || parseBool('interaction_enter'),
      supportsExit: zone || parseBool('interaction_exit'),
    );
  }

  static const none = InteractionCapabilities(
    supportsActivate: false,
    supportsEnter: false,
    supportsExit: false,
  );
}
