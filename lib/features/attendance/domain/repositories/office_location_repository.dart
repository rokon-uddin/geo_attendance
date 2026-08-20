import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/office_location.dart';

abstract class OfficeLocationRepository {
  Future<Either<Failure, OfficeLocation?>> getOfficeLocation();
  Future<Either<Failure, OfficeLocation>> saveOfficeLocation(OfficeLocation location);
}
