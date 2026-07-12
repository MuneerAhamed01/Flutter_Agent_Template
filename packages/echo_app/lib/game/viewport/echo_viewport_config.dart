/// Fixed virtual resolution for the ECHO game viewport.
///
/// The viewport letterboxes on devices with different aspect ratios so
/// gameplay coordinates remain consistent across phones, tablets, and desktop.
abstract final class EchoViewportConfig {
  /// Virtual width in game world units (pixels at zoom 1.0).
  static const double width = 1280;

  /// Virtual height in game world units (pixels at zoom 1.0).
  static const double height = 720;

  /// Width-to-height aspect ratio (16:9).
  static const double aspectRatio = width / height;
}
