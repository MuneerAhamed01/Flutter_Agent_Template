import 'package:flame/components.dart';
import 'package:flame/effects.dart';

/// Scrolls the [owner] only when [target] leaves a dead-zone rectangle.
///
/// Replaces Flame's built-in [FollowBehavior] for platformer-style cameras
/// where the viewfinder stays still until the player nears the screen edge.
class DeadZoneFollowBehavior extends Component {
  DeadZoneFollowBehavior({
    required this.target,
    this.owner,
    required Vector2 deadZoneSize,
    this.maxSpeed = double.infinity,
  }) : _deadZoneHalfSize = deadZoneSize / 2,
       assert(maxSpeed > 0, 'maxSpeed must be positive: $maxSpeed');

  final ReadOnlyPositionProvider target;
  PositionProvider? owner;
  final double maxSpeed;

  final Vector2 _deadZoneHalfSize;

  final _scroll = Vector2.zero();
  final _desired = Vector2.zero();

  @override
  void onMount() {
    if (owner != null) {
      return;
    }
    assert(
      parent is PositionProvider,
      'DeadZoneFollowBehavior requires a PositionProvider parent',
    );
    owner = parent! as PositionProvider;
  }

  @override
  void update(double dt) {
    final viewfinder = owner!;
    final targetPos = target.position;
    final ownerPos = viewfinder.position;

    _desired.x = ownerPos.x;
    _desired.y = ownerPos.y;

    final offsetX = targetPos.x - ownerPos.x;
    if (offsetX > _deadZoneHalfSize.x) {
      _desired.x = targetPos.x - _deadZoneHalfSize.x;
    } else if (offsetX < -_deadZoneHalfSize.x) {
      _desired.x = targetPos.x + _deadZoneHalfSize.x;
    }

    final offsetY = targetPos.y - ownerPos.y;
    if (offsetY > _deadZoneHalfSize.y) {
      _desired.y = targetPos.y - _deadZoneHalfSize.y;
    } else if (offsetY < -_deadZoneHalfSize.y) {
      _desired.y = targetPos.y + _deadZoneHalfSize.y;
    }

    _scroll.setValues(_desired.x - ownerPos.x, _desired.y - ownerPos.y);

    final distance = _scroll.length;
    final maxDelta = maxSpeed * dt;
    if (distance > maxDelta && distance > 0) {
      _scroll.scale(maxDelta / distance);
    }

    if (_scroll.x != 0 || _scroll.y != 0) {
      viewfinder.position = ownerPos + _scroll;
    }
  }
}
