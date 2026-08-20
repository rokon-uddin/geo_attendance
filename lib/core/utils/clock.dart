import 'package:injectable/injectable.dart';

/// Testable indirection over [DateTime.now] — inject a fake subclass in tests
/// to control "now" for time-window and already-marked-today checks.
@lazySingleton
class Clock {
  DateTime now() => DateTime.now();
}
