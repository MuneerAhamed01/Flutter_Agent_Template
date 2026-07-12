import 'package:echo_app/game/game_providers.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Flutter shell that hosts the Flame [GameWidget].
class EchoApplication extends ConsumerWidget {
  const EchoApplication({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final game = ref.watch(echoGameProvider);

    return MaterialApp(
      title: 'ECHO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        useMaterial3: true,
      ),
      home: Scaffold(
        backgroundColor: Colors.black,
        body: GameWidget(game: game),
      ),
    );
  }
}
