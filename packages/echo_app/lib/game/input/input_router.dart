import 'package:echo_app/game/echo_game.dart';
import 'package:echo_app/game/input/input_intent.dart';
import 'package:echo_core/echo_core.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/services.dart';

/// Collects keyboard and touch input and exposes normalized [intent].
///
/// Gameplay components read [intent] each frame — they never handle raw events.
/// Additional devices (gamepad, virtual joystick) integrate here without
/// changing player controller code.
class InputRouter extends Component
    with HasGameReference<EchoGame>, KeyboardHandler, DragCallbacks {
  InputIntent _intent = InputIntent.zero;

  /// Current movement intent for this frame.
  InputIntent get intent => _intent;

  final Set<LogicalKeyboardKey> _keysPressed = {};
  bool _previousJumpDown = false;
  bool _previousInteractDown = false;

  /// Converts the current intent to a core [PlayerInputSnapshot].
  PlayerInputSnapshot toPlayerInput() => _intent.toPlayerSnapshot();

  @override
  void update(double dt) {
    super.update(dt);
    _updateIntentFromKeyboard();
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    _keysPressed
      ..clear()
      ..addAll(keysPressed);
    _updateIntentFromKeyboard();
    return false;
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    final delta = event.localDelta;
    if (delta.x.abs() > delta.y.abs()) {
      _intent = _intent.copyWith(horizontal: delta.x.sign.toDouble());
    }
  }

  @override
  void onDragEnd(DragEndEvent event) {
    super.onDragEnd(event);
    _intent = InputIntent(
      jumpPressed: _intent.jumpPressed,
      runHeld: _intent.runHeld,
      interactPressed: _intent.interactPressed,
    );
    _updateIntentFromKeyboard();
  }

  @override
  void onDragCancel(DragCancelEvent event) {
    super.onDragCancel(event);
    _intent = InputIntent(
      jumpPressed: _intent.jumpPressed,
      runHeld: _intent.runHeld,
      interactPressed: _intent.interactPressed,
    );
    _updateIntentFromKeyboard();
  }

  void _updateIntentFromKeyboard() {
    var horizontal = 0.0;

    if (_isPressed(LogicalKeyboardKey.arrowLeft) ||
        _isPressed(LogicalKeyboardKey.keyA)) {
      horizontal -= 1;
    }
    if (_isPressed(LogicalKeyboardKey.arrowRight) ||
        _isPressed(LogicalKeyboardKey.keyD)) {
      horizontal += 1;
    }

    final jumpDown =
        _isPressed(LogicalKeyboardKey.space) ||
        _isPressed(LogicalKeyboardKey.keyW) ||
        _isPressed(LogicalKeyboardKey.arrowUp);
    final jumpPressed = jumpDown && !_previousJumpDown;
    _previousJumpDown = jumpDown;

    final runHeld =
        _isPressed(LogicalKeyboardKey.shiftLeft) ||
        _isPressed(LogicalKeyboardKey.shiftRight);

    final interactDown =
        _isPressed(LogicalKeyboardKey.keyE) ||
        _isPressed(LogicalKeyboardKey.keyF);
    final interactPressed = interactDown && !_previousInteractDown;
    _previousInteractDown = interactDown;

    _intent = InputIntent(
      horizontal: horizontal,
      jumpPressed: jumpPressed,
      runHeld: runHeld,
      interactPressed: interactPressed,
    );
  }

  bool _isPressed(LogicalKeyboardKey key) => _keysPressed.contains(key);
}
