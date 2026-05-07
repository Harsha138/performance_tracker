import 'package:dio/dio.dart';

/// Immutable payload shared with your callback for each completed API call.
class PerformanceEvent {
  /// Creates a tracked API performance event.
  ///
  /// [path] should typically be a full URL from `requestOptions.uri.toString()`.
  /// [method] is the HTTP method such as `GET`, `POST`, etc.
  /// [duration] is the total time between request start and completion/error.
  /// [isSuccess] is `true` for responses and `false` for Dio errors.
  /// [statusCode] can be `null` when no server status is available.
  /// [error] is only present for failed API calls.
  const PerformanceEvent({
    required this.path,
    required this.method,
    required this.duration,
    required this.isSuccess,
    required this.statusCode,
    required this.error,
  });

  final String path;
  final String method;
  final Duration duration;
  final bool isSuccess;
  final int? statusCode;
  final DioException? error;

  @override
  String toString() {
    // Compact single-line log format for easy filtering in console logs.
    final String statusText = statusCode == null ? '-' : statusCode.toString();
    final String state = isSuccess ? 'SUCCESS' : 'ERROR';
    return '$state $method $path [$statusText] ${duration.inMilliseconds} ms';
  }
}
