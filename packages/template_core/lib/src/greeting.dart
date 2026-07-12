/// A simple domain value demonstrating the core package pattern.
class Greeting {
  const Greeting(this.message);

  final String message;

  /// Returns a greeting for the given [name].
  factory Greeting.forName(String name) {
    return Greeting('Hello, $name!');
  }
}
