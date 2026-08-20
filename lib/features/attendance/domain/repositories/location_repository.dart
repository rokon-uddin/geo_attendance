import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/location_access.dart';
import '../entities/location_fix.dart';

abstract class LocationRepository {
  Future<Either<Failure, LocationAccess>> checkAccess();
  Future<Either<Failure, LocationAccess>> requestAccess();
  Stream<Either<Failure, LocationFix>> watchPosition();
  Future<void> openAppSettings();
}
