import 'package:template_core/template_core.dart';
import 'package:test/test.dart';

void main() {
  group('Greeting', () {
    test('forName returns personalized message', () {
      final greeting = Greeting.forName('World');

      expect(greeting.message, 'Hello, World!');
    });
  });
}
