import 'performance_event.dart';

/// Callback signature used by the tracker to expose API timing events.
typedef PerformanceTrackCallback = void Function(PerformanceEvent event);

/// Global config for the tracker.
///
/// Keep this lightweight and side-effect free:
/// - disabled => no logging/callback
/// - enabled => only observes duration
class PerformanceTrackerConfig {
  const PerformanceTrackerConfig._();

  /// Global on/off switch.
  ///
  /// Set to `false` to disable all tracking quickly without removing interceptor.
  static bool enabled = true;

  /// Optional callback called after each tracked request.
  ///
  /// This is useful for forwarding latency data to analytics, logging systems,
  /// or custom dashboards.
  static PerformanceTrackCallback? onTrack;
}
