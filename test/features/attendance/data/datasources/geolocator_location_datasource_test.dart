import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geo_attendance/features/attendance/data/datasources/geolocator_location_datasource.dart';
import 'package:geo_attendance/features/attendance/domain/entities/location_access.dart';

void main() {
  test('maps service disabled to serviceDisabled regardless of permission', () {
    final result = mapToLocationAccess(
      serviceEnabled: false,
      permission: LocationPermission.always,
      accuracyStatus: LocationAccuracyStatus.precise,
    );
    expect(result, LocationAccess.serviceDisabled);
  });

  test('maps denied permission to denied', () {
    final result = mapToLocationAccess(
      serviceEnabled: true,
      permission: LocationPermission.denied,
      accuracyStatus: LocationAccuracyStatus.precise,
    );
    expect(result, LocationAccess.denied);
  });

  test('maps deniedForever permission to deniedForever', () {
    final result = mapToLocationAccess(
      serviceEnabled: true,
      permission: LocationPermission.deniedForever,
      accuracyStatus: LocationAccuracyStatus.precise,
    );
    expect(result, LocationAccess.deniedForever);
  });

  test('maps granted permission with precise accuracy to preciseGranted', () {
    final result = mapToLocationAccess(
      serviceEnabled: true,
      permission: LocationPermission.whileInUse,
      accuracyStatus: LocationAccuracyStatus.precise,
    );
    expect(result, LocationAccess.preciseGranted);
  });

  test('maps granted permission with reduced accuracy to impreciseOnly', () {
    final result = mapToLocationAccess(
      serviceEnabled: true,
      permission: LocationPermission.always,
      accuracyStatus: LocationAccuracyStatus.reduced,
    );
    expect(result, LocationAccess.impreciseOnly);
  });
}
