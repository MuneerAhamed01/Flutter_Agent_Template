import 'package:echo_app/game/world/world_layer_kind.dart';
import 'package:flame/components.dart';

/// A named container inside [EchoWorld] that groups runtime objects by role.
///
/// Layers use explicit [priority] so draw order stays stable regardless of
/// insertion order.
class WorldLayer extends Component {
  WorldLayer(this.kind) : super(priority: kind.renderPriority);

  final WorldLayerKind kind;
}
