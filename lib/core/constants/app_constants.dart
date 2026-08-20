class AppConstants {
  AppConstants._();

  static const String appName = 'Geo Attendance';

  /// Default geofence radius (meters) suggested when creating an office location.
  static const double defaultGeofenceRadiusMeters = 100;

  /// Minimum horizontal accuracy (meters) a location fix must have to be
  /// trusted for an attendance trigger.
  static const double requiredLocationAccuracyMeters = 20;
}
