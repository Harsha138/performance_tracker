# performance_tracker

Lightweight, non-intrusive Dio interceptor package to track API response time.

This package only observes timing data and does not modify:
- request body
- headers
- responses
- exceptions

## Why this package

- Plug-and-play for existing Dio setup.
- Safe by default: no flow changes.
- Works across a wide stable Dart/Flutter range.

## Install

If published on pub.dev:

```yaml
dependencies:
  performance_tracker: ^0.1.0
```

For local development, add to your app `pubspec.yaml`:

```yaml
dependencies:
  performance_tracker:
    path: ../performance_tracker
```

Or replace with your hosted git/pub source later.

## Basic usage

```dart
import 'package:dio/dio.dart';
import 'package:performance_tracker/performance_tracker.dart';

final Dio dio = Dio();
dio.interceptors.add(PerformanceInterceptor());
```

## Example app snippet

See runnable example in `example/main.dart`.

## Advanced usage

```dart
import 'package:dio/dio.dart';
import 'package:performance_tracker/performance_tracker.dart';

void setupTracker(Dio dio) {
  PerformanceTrackerConfig.enabled = true;

  PerformanceTrackerConfig.onTrack = (PerformanceEvent event) {
    // send to logger, analytics, crash tool, etc.
    // Example: event.duration.inMilliseconds
  };

  dio.interceptors.add(
    PerformanceInterceptor(
      printLogs: true,
      onlyLogSlowerThan: const Duration(milliseconds: 250),
    ),
  );
}
```

## Output example

```text
🚀 [PerformanceTracker] SUCCESS GET https://api.example.com/users [200] 142 ms
🚀 [PerformanceTracker] ERROR POST https://api.example.com/login [500] 902 ms
```

## Compatibility

- Dart SDK: `>=3.0.0 <4.0.0`
- Compatible with Flutter apps that use Dio.

## Publish checklist

Before publishing, update these fields in `pubspec.yaml`:
- `homepage`
- `repository`
- `issue_tracker`
- `documentation`

Then run:

```bash
dart format .
dart analyze
dart test
dart pub publish --dry-run
dart pub publish
```

## Notes

- This package is intentionally non-intrusive: observe only, never mutate.
- You can use `event.duration.inSeconds` if you want "seconds" output.
- `dart pub publish` is permanent for each published version, so validate first.
