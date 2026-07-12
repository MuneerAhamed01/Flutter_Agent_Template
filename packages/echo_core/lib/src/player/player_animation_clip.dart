/// Animation clip identifiers for future sprite-sheet integration.
///
/// The animation component maps [PlayerState] to these clip names. Replacing
/// placeholder art only requires wiring a sprite animation to each clip.
abstract final class PlayerAnimationClip {
  static const idle = 'idle';
  static const walk = 'walk';
  static const run = 'run';
  static const jump = 'jump';
  static const fall = 'fall';
  static const land = 'land';
}
