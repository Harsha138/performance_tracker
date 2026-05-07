import 'package:dio/dio.dart';

import 'performance_event.dart';
import 'performance_tracker_config.dart';

/// Dio interceptor that measures API response time in a non-intrusive way.
///
/// This interceptor only observes request lifecycle timings.
/// It does not mutate requests/responses/errors and does not block flow.
class PerformanceInterceptor extends Interceptor {
  /// Creates a performance interceptor.
  ///
  /// [printLogs] prints tracked event details to console.
  /// [onlyLogSlowerThan] filters logs/callbacks to only slow APIs.
  PerformanceInterceptor({
    this.printLogs = true,
    this.onlyLogSlowerThan,
  });

  // Internal key used to store request start timestamp in request.extra.
  static const String _startTimeKey = '__performance_tracker_start_time__';

  /// When `true`, prints each tracked event to console.
  final bool printLogs;

  /// Optional threshold to track only requests slower than this duration.
  final Duration? onlyLogSlowerThan;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (!PerformanceTrackerConfig.enabled) {
      handler.next(options);
      return;
    }

    // Save start time using microseconds for better precision.
    options.extra[_startTimeKey] = DateTime.now().microsecondsSinceEpoch;
    handler.next(options);
  }

  @override
  void onResponse(
      Response<dynamic> response, ResponseInterceptorHandler handler) {
    _track(
      requestOptions: response.requestOptions,
      statusCode: response.statusCode,
      isSuccess: true,
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _track(
      requestOptions: err.requestOptions,
      statusCode: err.response?.statusCode,
      isSuccess: false,
      error: err,
    );
    handler.next(err);
  }

  void _track({
    required RequestOptions requestOptions,
    required int? statusCode,
    required bool isSuccess,
    DioException? error,
  }) {
    if (!PerformanceTrackerConfig.enabled) {
      return;
    }

    // Skip tracking if request did not pass through onRequest properly.
    final dynamic rawStartMicros = requestOptions.extra[_startTimeKey];
    if (rawStartMicros is! int) {
      return;
    }

    final Duration duration = Duration(
      microseconds: DateTime.now().microsecondsSinceEpoch - rawStartMicros,
    );

    if (onlyLogSlowerThan != null && duration < onlyLogSlowerThan!) {
      return;
    }

    final PerformanceEvent event = PerformanceEvent(
      path: requestOptions.uri.toString(),
      method: requestOptions.method,
      duration: duration,
      isSuccess: isSuccess,
      statusCode: statusCode,
      error: error,
    );

    if (printLogs) {
      // ignore: avoid_print
      print('🚀 [PerformanceTracker] $event');
    }

    // Expose tracked event to integrator's callback, if provided.
    PerformanceTrackerConfig.onTrack?.call(event);
  }
}
