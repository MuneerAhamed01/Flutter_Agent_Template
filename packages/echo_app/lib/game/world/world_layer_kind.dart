/// Named render layers inside [EchoWorld].
///
/// Each kind maps to a dedicated [WorldLayer] child. Gameplay systems add
/// components to a layer instead of attaching directly to the world root.
enum WorldLayerKind {
  /// Parallax backgrounds and sky elements.
  background(0),

  /// Static scenery, terrain meshes, and non-interactive decor.
  environment(10),

  /// Puzzle triggers, doors, switches, and other interactables.
  interactive(20),

  /// Player, NPCs, creatures, and moving platforms.
  entities(30),

  /// Particles, lighting overlays, and transient VFX.
  effects(40),

  /// Foreground occluders (vines, pillars in front of the player).
  foreground(50),

  /// Debug overlays (hitboxes, labels) — highest render priority.
  debug(100);

  const WorldLayerKind(this.renderPriority);

  /// Flame component priority — higher values draw on top.
  final int renderPriority;
}
