import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/office_location.dart';
import '../repositories/office_location_repository.dart';

@injectable
class GetOfficeLocation implements UseCase<OfficeLocation?, NoParams> {
  final OfficeLocationRepository _repository;
  GetOfficeLocation(this._repository);

  @override
  Future<Either<Failure, OfficeLocation?>> call(NoParams params) => _repository.getOfficeLocation();
}
