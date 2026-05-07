import 'package:dio/dio.dart';
import 'package:performance_tracker/performance_tracker.dart';

Future<void> main() async {
  // Create Dio client as usual in your app.
  final Dio dio = Dio();

  // Optional: global callback for analytics or custom logging.
  PerformanceTrackerConfig.onTrack = (PerformanceEvent event) {
    // ignore: avoid_print
    print(
      '🚀 Tracked ${event.method} ${event.path} in '
      '${event.duration.inMilliseconds} ms',
    );
  };

  // Add interceptor without changing existing API flow.
  dio.interceptors.add(
    PerformanceInterceptor(
      printLogs: true,
      onlyLogSlowerThan: const Duration(milliseconds: 100),
    ),
  );

  // Sample call.
  await dio.get<dynamic>('https://jsonplaceholder.typicode.com/todos/1');
}
