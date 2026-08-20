import 'package:flutter/foundation.dart';

class AppConstants {
  AppConstants._();

  static const String appName = 'Geo Attendance';

  /// Flip to true locally to disable the attendance time-window check and
  /// widen the radius to [debugAttendanceRadiusMeters], for testing without
  /// needing to physically be at the office during the real window. Gated by
  /// [kDebugMode] as well, so it has no effect if accidentally left on in a
  /// release/profile build.
  static const bool debugBypassAttendanceRules = false;

  static bool get _debugRulesBypassed => debugBypassAttendanceRules && kDebugMode;

  /// Maximum distance (meters) from the office within which attendance may be marked.
  static double get attendanceRadiusMeters => _debugRulesBypassed ? debugAttendanceRadiusMeters : 50;

  /// Widened radius used only while [debugBypassAttendanceRules] is active.
  static const double debugAttendanceRadiusMeters = 200;

  /// Hardcoded authorization password for editing the office location.
  /// Real authentication is out of scope for this assessment.
  static const String officeEditPassword = 'admin123';

  static const int attendanceWindowStartHour = 9;
  static const int attendanceWindowStartMinute = 0;
  static const int attendanceWindowEndHour = 10;
  static const int attendanceWindowEndMinute = 30;
}
