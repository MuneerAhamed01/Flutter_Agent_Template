import 'package:echo_app/game/bootstrap/bootstrap_context.dart';
import 'package:echo_app/game/level/level_builder.dart';
import 'package:echo_app/game/level/level_lifecycle_phase.dart';
import 'package:echo_app/game/level/level_loader.dart';
import 'package:echo_app/game/level/level_runtime.dart';
import 'package:echo_app/game/world/echo_world.dart';
import 'package:echo_core/echo_core.dart';

/// Manages load → build → enter → exit → dispose → reload for one level.
class LevelSession {
  LevelSession({
    LevelLoader? loader,
    LevelBuilder? builder,
  }) : _loader = loader ?? LevelLoader(),
       _builder = builder ?? LevelBuilder();

  final LevelLoader _loader;
  final LevelBuilder _builder;

  LevelLifecyclePhase _phase = LevelLifecyclePhase.unloaded;
  LevelLoadResult? _loadResult;
  LevelRuntime? _runtime;

  LevelLifecyclePhase get phase => _phase;
  LevelDefinition? get definition => _loadResult?.definition;
  LevelRuntime? get runtime => _runtime;

  /// Reads and validates the level file.
  Future<LevelLoadResult> load(String assetPath) async {
    await _ensureDisposedOrUnloaded();
    final result = await _loader.load(assetPath);
    _loadResult = result;
    _phase = LevelLifecyclePhase.loaded;
    return result;
  }

  /// Populates [world] with runtime components from the loaded level.
  Future<LevelRuntime> build({
    required EchoWorld world,
    required BootstrapContext context,
  }) async {
    final loadResult = _loadResult;
    if (loadResult == null) {
      throw LevelLoadException('Cannot build level before load().');
    }

    _runtime = await _builder.build(
      loadResult: loadResult,
      world: world,
      context: context,
    );
    _phase = LevelLifecyclePhase.built;
    return _runtime!;
  }

  /// Activates the built level for gameplay.
  Future<void> enter() async {
    if (_runtime == null) {
      throw LevelLoadException('Cannot enter level before build().');
    }
    _runtime!.markActive();
    _phase = LevelLifecyclePhase.active;
  }

  /// Marks the level as exiting without removing components yet.
  Future<void> exit() async {
    if (_phase == LevelLifecyclePhase.unloaded ||
        _phase == LevelLifecyclePhase.disposed) {
      return;
    }
    _runtime?.markInactive();
    _phase = LevelLifecyclePhase.exiting;
  }

  /// Removes spawned components and resets session state.
  Future<void> dispose({required EchoWorld world}) async {
    final runtime = _runtime;
    if (runtime != null) {
      for (final component in runtime.spawnedComponents) {
        component.removeFromParent();
      }
    }

    world.clearPlayer();
    runtime?.puzzleRuntime?.dispose();
    runtime?.interactionSystem?.removeFromParent();
    _loadResult = null;
    _runtime = null;
    _phase = LevelLifecyclePhase.disposed;
  }

  /// Reloads the same asset path after disposal.
  Future<LevelRuntime> reload({
    required EchoWorld world,
    required BootstrapContext context,
    required String assetPath,
  }) async {
    await dispose(world: world);
    _phase = LevelLifecyclePhase.unloaded;
    await load(assetPath);
    final built = await build(world: world, context: context);
    await enter();
    return built;
  }

  Future<void> _ensureDisposedOrUnloaded() async {
    if (_phase == LevelLifecyclePhase.disposed) {
      _phase = LevelLifecyclePhase.unloaded;
      return;
    }
    if (_phase != LevelLifecyclePhase.unloaded) {
      throw LevelLoadException(
        'LevelSession must be disposed before loading a new level '
        '(current phase: $_phase).',
      );
    }
  }
}
