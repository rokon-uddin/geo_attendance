import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/office_location_repository.dart';

@injectable
class DeleteOfficeLocation implements UseCase<Unit, String> {
  final OfficeLocationRepository _repository;
  DeleteOfficeLocation(this._repository);

  @override
  Future<Either<Failure, Unit>> call(String params) {
    return _repository.deleteOfficeLocation(params);
  }
}
