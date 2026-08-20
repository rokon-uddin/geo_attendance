// lib/features/attendance/data/datasources/geolocator_location_datasource.dart
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/location_access.dart';
import '../../domain/entities/location_fix.dart';

/// Maps raw geolocator permission + accuracy status into our domain
/// [LocationAccess] enum. Kept as a standalone pure function so it's testable
/// without touching the platform channel.
LocationAccess mapToLocationAccess({
  required bool serviceEnabled,
  required LocationPermission permission,
  required LocationAccuracyStatus accuracyStatus,
}) {
  if (!serviceEnabled) return LocationAccess.serviceDisabled;

  switch (permission) {
    case LocationPermission.denied:
      return LocationAccess.denied;
    case LocationPermission.deniedForever:
      return LocationAccess.deniedForever;
    case LocationPermission.whileInUse:
    case LocationPermission.always:
      return accuracyStatus == LocationAccuracyStatus.precise
          ? LocationAccess.preciseGranted
          : LocationAccess.impreciseOnly;
    case LocationPermission.unableToDetermine:
      return LocationAccess.denied;
  }
}

abstract class LocationDataSource {
  Future<LocationAccess> checkAccess();
  Future<LocationAccess> requestAccess();
  Stream<LocationFix> watchPosition();
  Future<void> openAppSettings();
}

@Injectable(as: LocationDataSource)
class GeolocatorLocationDataSource implements LocationDataSource {
  @override
  Future<LocationAccess> checkAccess() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    final permission = await Geolocator.checkPermission();
    final accuracyStatus = await _accuracyStatus(serviceEnabled, permission);
    return mapToLocationAccess(
      serviceEnabled: serviceEnabled,
      permission: permission,
      accuracyStatus: accuracyStatus,
    );
  }

  @override
  Future<LocationAccess> requestAccess() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return LocationAccess.serviceDisabled;

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    final accuracyStatus = await _accuracyStatus(serviceEnabled, permission);
    return mapToLocationAccess(
      serviceEnabled: serviceEnabled,
      permission: permission,
      accuracyStatus: accuracyStatus,
    );
  }

  /// `mapToLocationAccess` only ever inspects [accuracyStatus] when the service is
  /// enabled and permission is granted (whileInUse/always) — skip the platform
  /// channel round trip in every other case rather than querying accuracy the
  /// caller can't act on.
  Future<LocationAccuracyStatus> _accuracyStatus(bool serviceEnabled, LocationPermission permission) {
    final permissionGranted =
        permission == LocationPermission.whileInUse || permission == LocationPermission.always;
    if (!serviceEnabled || !permissionGranted) {
      return Future.value(LocationAccuracyStatus.reduced);
    }
    return Geolocator.getLocationAccuracy();
  }

  @override
  Stream<LocationFix> watchPosition() {
    // distanceFilter is meters-of-movement-per-emission, not GPS precision —
    // 5m keeps updates well ahead of the 50m attendance radius without
    // reacting to raw GPS jitter (~3-10m) while stationary.
    const settings = LocationSettings(accuracy: LocationAccuracy.best, distanceFilter: 5);
    return Geolocator.getPositionStream(locationSettings: settings).map(
      (position) => LocationFix(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracyMeters: position.accuracy,
        timestamp: position.timestamp,
      ),
    );
  }

  @override
  Future<void> openAppSettings() => Geolocator.openAppSettings();
}
