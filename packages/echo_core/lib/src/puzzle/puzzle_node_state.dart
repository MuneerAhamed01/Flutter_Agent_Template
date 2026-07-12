/// Runtime state of an individual puzzle node.
enum PuzzleNodeState {
  locked,
  active,
  disabled,
  solved,
  failed,
  resetting,
}

/// Parses Tiled `initial_state` property values.
PuzzleNodeState puzzleNodeStateFromProperty(String? raw) {
  return switch (raw?.toLowerCase()) {
    'active' => PuzzleNodeState.active,
    'disabled' => PuzzleNodeState.disabled,
    'solved' => PuzzleNodeState.solved,
    'failed' => PuzzleNodeState.failed,
    'resetting' => PuzzleNodeState.resetting,
    _ => PuzzleNodeState.locked,
  };
}
