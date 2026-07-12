import 'package:echo_core/src/puzzle/puzzle_event.dart';
import 'package:echo_core/src/puzzle/puzzle_event_type.dart';

/// Synchronous publish/subscribe bus for puzzle events.
///
/// Deterministic and testable without rendering. Subscribers react to events
/// without knowing the publisher.
class PuzzleEventBus {
  final _handlers =
      <PuzzleEventType, List<void Function(PuzzleEvent)>>{};
  final _globalHandlers = <void Function(PuzzleEvent)>[];
  final List<PuzzleEvent> _history = [];

  /// Published events in order — useful for debug and tests.
  List<PuzzleEvent> get history => List.unmodifiable(_history);

  /// Subscribes [handler] to [type].
  void subscribe(PuzzleEventType type, void Function(PuzzleEvent) handler) {
    _handlers.putIfAbsent(type, () => []).add(handler);
  }

  /// Subscribes [handler] to all event types.
  void subscribeAll(void Function(PuzzleEvent) handler) {
    _globalHandlers.add(handler);
  }

  /// Publishes [event] to all matching subscribers.
  void publish(PuzzleEvent event) {
    _history.add(event);
    for (final handler in _handlers[event.type] ?? const []) {
      handler(event);
    }
    for (final handler in _globalHandlers) {
      handler(event);
    }
  }

  void clearHistory() => _history.clear();

  void reset() {
    _handlers.clear();
    _globalHandlers.clear();
    _history.clear();
  }
}
