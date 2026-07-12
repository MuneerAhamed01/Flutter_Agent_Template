import 'package:flutter/material.dart';
import 'package:template_app/features/home/presentation/screens/home_screen.dart';

void main() {
  runApp(const TemplateApp());
}

/// Root application widget.
class TemplateApp extends StatelessWidget {
  const TemplateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Template App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
