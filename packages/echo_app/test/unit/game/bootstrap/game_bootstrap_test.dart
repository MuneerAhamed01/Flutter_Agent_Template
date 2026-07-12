import 'package:echo_app/game/bootstrap/bootstrap_context.dart';
import 'package:echo_app/game/bootstrap/bootstrap_result.dart';
import 'package:echo_app/game/bootstrap/bootstrap_task.dart';
import 'package:echo_app/game/bootstrap/game_bootstrap.dart';
import 'package:echo_app/game/echo_game.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('GameBootstrap', () {
    late EchoGame game;

    setUp(() {
      game = EchoGame();
    });

    test('runs tasks in order', () async {
      final order = <String>[];

      final bootstrap = GameBootstrap(
        tasks: [
          _RecordingTask('first', order),
          _RecordingTask('second', order),
          _RecordingTask('third', order),
        ],
      );

      final result = await bootstrap.run(BootstrapContext(game: game));

      expect(result, isA<BootstrapSuccess>());
      expect(order, ['first', 'second', 'third']);
    });

    test('stops on first failure and reports task name', () async {
      final order = <String>[];

      final bootstrap = GameBootstrap(
        tasks: [
          _RecordingTask('first', order),
          _FailingTask('failing'),
          _RecordingTask('third', order),
        ],
      );

      final result = await bootstrap.run(BootstrapContext(game: game));

      expect(result, isA<BootstrapFailure>());
      final failure = result as BootstrapFailure;
      expect(failure.taskName, 'failing');
      expect(failure.error, isA<Exception>());
      expect(order, ['first']);
    });

    test('default tasks include assets, camera, and world steps', () {
      expect(
        GameBootstrap.defaultTasks.map((t) => t.name),
        ['initialize_assets', 'configure_camera', 'initialize_world'],
      );
    });
  });
}

class _RecordingTask extends BootstrapTask {
  _RecordingTask(this.taskName, this.order);

  final String taskName;
  final List<String> order;

  @override
  String get name => taskName;

  @override
  Future<void> run(BootstrapContext context) async {
    order.add(taskName);
  }
}

class _FailingTask extends BootstrapTask {
  _FailingTask(this.taskName);

  final String taskName;

  @override
  String get name => taskName;

  @override
  Future<void> run(BootstrapContext context) async {
    throw Exception('bootstrap failed');
  }
}
