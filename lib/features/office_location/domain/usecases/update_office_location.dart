import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/office_location.dart';
import '../repositories/office_location_repository.dart';

@injectable
class UpdateOfficeLocation implements UseCase<OfficeLocation, OfficeLocation> {
  final OfficeLocationRepository _repository;
  UpdateOfficeLocation(this._repository);

  @override
  Future<Either<Failure, OfficeLocation>> call(OfficeLocation params) {
    return _repository.updateOfficeLocation(params);
  }
}
