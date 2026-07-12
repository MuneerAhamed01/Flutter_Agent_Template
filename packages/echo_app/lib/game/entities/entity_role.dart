/// Runtime classification for [EchoEntity] instances.
///
/// Used for layer routing, tooling, and future gameplay systems. This is
/// presentation-layer taxonomy — domain rules remain in [echo_core].
enum EntityRole {
  player,
  npc,
  platform,
  creature,
  interactive,
}
