import 'dart:math' as math;

extension DateTimeFormatting on DateTime {
  String toDisplayDate() => '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
}

/// Great-circle distance between two coordinates, in meters (haversine formula).
extension GeoDistance on ({double latitude, double longitude}) {
  double distanceTo(({double latitude, double longitude}) other) {
    const earthRadiusMeters = 6371000.0;
    final dLat = _degToRad(other.latitude - latitude);
    final dLon = _degToRad(other.longitude - longitude);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_degToRad(latitude)) *
            math.cos(_degToRad(other.latitude)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadiusMeters * c;
  }

  double _degToRad(double deg) => deg * (math.pi / 180);
}
