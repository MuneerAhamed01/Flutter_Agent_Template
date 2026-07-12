import 'package:echo_app/game/bootstrap/bootstrap_context.dart';

/// A single step in the game bootstrap pipeline.
abstract class BootstrapTask {
  /// Human-readable task name for logging and error reporting.
  String get name;

  /// Executes this bootstrap step.
  Future<void> run(BootstrapContext context);
}
