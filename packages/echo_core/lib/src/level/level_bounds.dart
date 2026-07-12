/// Axis-aligned bounds in world pixel coordinates.
class LevelBounds {
  const LevelBounds({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  final double x;
  final double y;
  final double width;
  final double height;

  double get right => x + width;
  double get bottom => y + height;

  /// Center point of the bounds.
  ({double x, double y}) get center => (x: x + width / 2, y: y + height / 2);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LevelBounds &&
          other.x == x &&
          other.y == y &&
          other.width == width &&
          other.height == height;

  @override
  int get hashCode => Object.hash(x, y, width, height);
}
