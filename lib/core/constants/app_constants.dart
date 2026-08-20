class AppConstants {
  AppConstants._();

  static const String appName = 'Geo Attendance';

  /// Maximum distance (meters) from the office within which attendance may be marked.
  static const double attendanceRadiusMeters = 50;

  /// Hardcoded authorization password for editing the office location.
  /// Real authentication is out of scope for this assessment.
  static const String officeEditPassword = 'admin123';

  static const int attendanceWindowStartHour = 9;
  static const int attendanceWindowStartMinute = 0;
  static const int attendanceWindowEndHour = 10;
  static const int attendanceWindowEndMinute = 30;
}
