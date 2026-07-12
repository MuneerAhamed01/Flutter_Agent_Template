import 'package:echo_app/game/bootstrap/bootstrap_context.dart';
import 'package:echo_app/game/bootstrap/bootstrap_result.dart';
import 'package:echo_app/game/bootstrap/bootstrap_task.dart';
import 'package:echo_app/game/bootstrap/tasks/configure_camera_task.dart';
import 'package:echo_app/game/bootstrap/tasks/initialize_assets_task.dart';
import 'package:echo_app/game/bootstrap/tasks/initialize_world_task.dart';

/// Coordinates the ordered startup tasks that prepare the game engine.
class GameBootstrap {
  GameBootstrap({List<BootstrapTask>? tasks})
    : _tasks = tasks ?? defaultTasks;

  final List<BootstrapTask> _tasks;

  /// Default bootstrap task sequence.
  static final List<BootstrapTask> defaultTasks = [
    InitializeAssetsTask(),
    ConfigureCameraTask(),
    InitializeWorldTask(),
  ];

  /// Creates a bootstrap instance with the default task pipeline.
  factory GameBootstrap.defaultBootstrap() => GameBootstrap();

  /// Runs all tasks in order.
  ///
  /// Stops on the first failure and returns a [BootstrapFailure] with the
  /// failing task name and error.
  Future<BootstrapResult> run(BootstrapContext context) async {
    for (final task in _tasks) {
      try {
        await task.run(context);
      } on Object catch (error, stackTrace) {
        return BootstrapResult.failure(
          taskName: task.name,
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return BootstrapResult.success();
  }
}
