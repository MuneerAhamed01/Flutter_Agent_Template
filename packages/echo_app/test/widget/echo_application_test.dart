import 'package:echo_app/app/echo_application.dart';
import 'package:echo_app/game/echo_game.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('EchoApplication displays a Flame GameWidget on black scaffold', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(child: EchoApplication()),
    );
    await tester.pump();

    expect(find.byType(GameWidget<EchoGame>), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);

    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    expect(scaffold.backgroundColor, Colors.black);
  });
}
