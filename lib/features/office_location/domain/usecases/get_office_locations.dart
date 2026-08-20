import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/office_location_with_department.dart';
import '../repositories/office_location_repository.dart';

@injectable
class GetOfficeLocations implements UseCase<List<OfficeLocationWithDepartment>, NoParams> {
  final OfficeLocationRepository _repository;
  GetOfficeLocations(this._repository);

  @override
  Future<Either<Failure, List<OfficeLocationWithDepartment>>> call(NoParams params) {
    return _repository.getOfficeLocationsWithDepartment();
  }
}
