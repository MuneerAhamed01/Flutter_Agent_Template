/// Outcome of the game bootstrap pipeline.
sealed class BootstrapResult {
  const BootstrapResult();

  bool get isSuccess => this is BootstrapSuccess;

  factory BootstrapResult.success() = BootstrapSuccess;

  factory BootstrapResult.failure({
    required String taskName,
    required Object error,
    StackTrace? stackTrace,
  }) = BootstrapFailure;
}

final class BootstrapSuccess extends BootstrapResult {
  const BootstrapSuccess();
}

final class BootstrapFailure extends BootstrapResult {
  const BootstrapFailure({
    required this.taskName,
    required this.error,
    this.stackTrace,
  });

  final String taskName;
  final Object error;
  final StackTrace? stackTrace;
}
