import 'package:flutter/material.dart';
import 'package:template_core/template_core.dart';

/// Home screen demonstrating core package integration.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final greeting = Greeting.forName('Template');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Center(
        child: Text(
          greeting.message,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
    );
  }
}
