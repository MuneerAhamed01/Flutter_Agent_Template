/// Generic puzzle event types — objects communicate through these, not references.
enum PuzzleEventType {
  activated,
  deactivated,
  opened,
  closed,
  triggered,
  completed,
  reset,
  stateChanged,
  puzzleCompleted,
}
