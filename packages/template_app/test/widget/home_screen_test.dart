import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:template_app/features/home/presentation/screens/home_screen.dart';

void main() {
  testWidgets('HomeScreen shows greeting from core package', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomeScreen()),
    );

    expect(find.text('Hello, Template!'), findsOneWidget);
  });
}
