/// Stable identifier for a puzzle instance within a level.
class PuzzleId {
  const PuzzleId(this.value);

  final String value;

  static const main = PuzzleId('main');

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is PuzzleId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}
