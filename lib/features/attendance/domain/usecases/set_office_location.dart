import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/utils/clock.dart';
import '../entities/location_fix.dart';
import '../entities/office_location.dart';
import '../repositories/office_location_repository.dart';

@injectable
class SetOfficeLocation implements UseCase<OfficeLocation, LocationFix> {
  final OfficeLocationRepository _repository;
  final Clock _clock;

  SetOfficeLocation(this._repository, this._clock);

  @override
  Future<Either<Failure, OfficeLocation>> call(LocationFix params) {
    final office = OfficeLocation(
      latitude: params.latitude,
      longitude: params.longitude,
      setAt: _clock.now(),
    );
    return _repository.saveOfficeLocation(office);
  }
}
