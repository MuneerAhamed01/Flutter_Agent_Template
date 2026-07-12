/// Failure reported when level loading or validation fails.
class LevelLoadException implements Exception {
  LevelLoadException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() {
    if (cause == null) {
      return 'LevelLoadException: $message';
    }
    return 'LevelLoadException: $message ($cause)';
  }
}
