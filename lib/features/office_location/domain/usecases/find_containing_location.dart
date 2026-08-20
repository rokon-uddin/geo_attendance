import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/office_location.dart';
import '../repositories/office_location_repository.dart';

class GeoPoint {
  final double latitude;
  final double longitude;
  const GeoPoint({required this.latitude, required this.longitude});
}

/// Resolves which office location's geofence, if any, currently contains the
/// device's position — the core check behind an attendance trigger.
@injectable
class FindContainingLocation implements UseCase<OfficeLocation?, GeoPoint> {
  final OfficeLocationRepository _repository;
  FindContainingLocation(this._repository);

  @override
  Future<Either<Failure, OfficeLocation?>> call(GeoPoint params) {
    return _repository.findContainingLocation(
      latitude: params.latitude,
      longitude: params.longitude,
    );
  }
}
