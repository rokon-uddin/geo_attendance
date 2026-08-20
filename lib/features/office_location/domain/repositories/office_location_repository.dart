import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/office_location.dart';
import '../entities/office_location_with_department.dart';

abstract class OfficeLocationRepository {
  Future<Either<Failure, List<OfficeLocation>>> getOfficeLocations();
  Future<Either<Failure, List<OfficeLocationWithDepartment>>> getOfficeLocationsWithDepartment();
  Future<Either<Failure, List<OfficeLocation>>> getOfficeLocationsByDepartment(String departmentId);
  Future<Either<Failure, OfficeLocation>> createOfficeLocation(OfficeLocation officeLocation);
  Future<Either<Failure, OfficeLocation>> updateOfficeLocation(OfficeLocation officeLocation);
  Future<Either<Failure, Unit>> deleteOfficeLocation(String id);

  /// Returns the nearest active office location to [latitude]/[longitude] whose
  /// geofence radius contains the point, or null if none matches.
  Future<Either<Failure, OfficeLocation?>> findContainingLocation({
    required double latitude,
    required double longitude,
  });
}
