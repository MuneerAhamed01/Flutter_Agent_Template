/// Optional debug visualization for puzzle authoring.
class PuzzleDebugConfig {
  const PuzzleDebugConfig({
    required this.enabled,
    required this.showInteractionZones,
    required this.showTriggerLinks,
    required this.showPuzzleState,
    required this.showEventFlow,
  });

  final bool enabled;
  final bool showInteractionZones;
  final bool showTriggerLinks;
  final bool showPuzzleState;
  final bool showEventFlow;

  factory PuzzleDebugConfig.prototype() {
    return const PuzzleDebugConfig(
      enabled: true,
      showInteractionZones: true,
      showTriggerLinks: true,
      showPuzzleState: true,
      showEventFlow: true,
    );
  }

  static const disabled = PuzzleDebugConfig(
    enabled: false,
    showInteractionZones: false,
    showTriggerLinks: false,
    showPuzzleState: false,
    showEventFlow: false,
  );
}
