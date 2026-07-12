/// Stable identifier for a level definition.
class LevelId {
  const LevelId(this.value);

  final String value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is LevelId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}
