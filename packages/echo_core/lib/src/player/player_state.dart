/// High-level animation and gameplay states for the player character.
///
/// New mechanics (climbing, pushing, swimming, etc.) extend this enum without
/// changing the controller architecture.
enum PlayerState {
  idle,
  walking,
  running,
  jump,
  falling,
  landing,
}
