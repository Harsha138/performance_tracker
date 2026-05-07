import 'package:performance_tracker/performance_tracker.dart';
import 'package:test/test.dart';

void main() {
  test('PerformanceEvent toString includes method path and duration', () {
    const PerformanceEvent event = PerformanceEvent(
      path: 'https://example.com/users',
      method: 'GET',
      duration: Duration(milliseconds: 123),
      isSuccess: true,
      statusCode: 200,
      error: null,
    );

    expect(event.toString(), contains('SUCCESS'));
    expect(event.toString(), contains('GET'));
    expect(event.toString(), contains('https://example.com/users'));
    expect(event.toString(), contains('123 ms'));
  });
}
