import 'package:echo_app/game/echo_game.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the singleton [EchoGame] instance for the app lifetime.
final echoGameProvider = Provider<EchoGame>((ref) => EchoGame());
