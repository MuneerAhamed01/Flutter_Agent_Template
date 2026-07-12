/// Collision behaviour for level geometry.
///
/// Step 5 implements [solid] only. Future kinds are parsed from Tiled object
/// types but not yet simulated.
enum LevelCollisionKind {
  solid,
  oneWay,
  hazard,
  moving,
}
